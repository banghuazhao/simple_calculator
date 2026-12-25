import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/basic_arithmetic.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/history_expression.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/clipboard_helper.dart';
import 'package:simple_calculator/util/copy_icon.dart';
import 'package:simple_calculator/util/history_storage.dart';
import 'package:simple_calculator/util/input_feedback.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/page_widgets.dart';
import 'package:simple_calculator/util/theme_model.dart';

enum _HistoryEntryAction { edit, pin, name, delete }

class HistorySheet extends StatefulWidget {
  const HistorySheet({super.key, this.embedded = false});

  final bool embedded;

  @override
  State<HistorySheet> createState() => _HistorySheetState();
}

class _HistorySheetState extends State<HistorySheet> {
  // Match the whole numeric token so malformed grouping stays literal.
  static final _searchNumber = RegExp(r'[\d.,]+(?:e[+-]?[\d.,]*)?');

  final TextEditingController _search = TextEditingController();
  StreamSubscription<void>? _historySub;
  String _query = '';
  bool _pinnedOnly = false;
  int _deletionRevision = 0;

  /// Every calculation at the last build, to notice when one is added.
  Set<int>? _known;
  int? _arriving;

  /// The calculation that was just deleted, and where, while its row closes.
  (int, HistoryEntry)? _leaving;

  @override
  void initState() {
    super.initState();
    if (widget.embedded) {
      _historySub = Processor.historyChanges.listen((_) {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _deletionRevision++;
    unawaited(_historySub?.cancel());
    _search.dispose();
    super.dispose();
  }

  String _equation(HistoryEntry entry) =>
      InputSettings.instance.localizeExpression(entry.equation);

  String _copyText(HistoryEntry entry) =>
      '${_equation(entry)} '
      '${InputSettings.instance.localizeNumber(entry.result)}';

  String _searchable(String text) => text
      .toLowerCase()
      .replaceAll(RegExp(r'\s+'), '')
      .replaceAll('×', '*')
      .replaceAll('÷', '/')
      .replaceAll('−', '-');

  Future<void> _edit(BuildContext sheetContext, HistoryEntry entry) async {
    final applied = await AppMotion.showDialog<bool>(
      context: sheetContext,
      builder: (_) => _HistoryEditor(expression: entry.expression),
    );
    if (applied != true || !mounted || !sheetContext.mounted) return;
    _deletionRevision++;
    if (widget.embedded) {
      setState(() {});
    } else {
      Navigator.of(sheetContext).pop();
    }
  }

  void _pin(BuildContext context, HistoryEntry entry) {
    if (!entry.isPinned && !Processor.canPinHistoryEntry) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(S.of(context).historyPinLimit)));
      return;
    }
    if (Processor.setHistoryPinned(entry.id, !entry.isPinned)) {
      setState(() {});
    }
  }

  Future<void> _name(BuildContext context, HistoryEntry entry) async {
    final name = await AppMotion.showDialog<String>(
      context: context,
      builder: (_) => _HistoryNameDialog(name: entry.name),
    );
    if (!mounted || name == null) return;
    if (Processor.renameHistoryEntry(entry.id, name)) setState(() {});
  }

  Future<void> _clearHistory(BuildContext sheetContext) async {
    final strings = S.of(sheetContext);
    final model = Provider.of<ThemeModel>(sheetContext, listen: false);
    final ink = model.readableTextColor;
    final confirmed = await AppMotion.showDialog<bool>(
      context: sheetContext,
      builder: (dialogContext) => AlertDialog(
        scrollable: true,
        backgroundColor: model.backgroundColor,
        title: Text(strings.clearHistoryTitle, style: TextStyle(color: ink)),
        content: Text(
          strings.clearHistoryMessage,
          style: TextStyle(color: ink),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(strings.cancel, style: TextStyle(color: ink)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(strings.clear, style: TextStyle(color: ink)),
          ),
        ],
      ),
    );
    if (!mounted || !sheetContext.mounted || confirmed != true) return;
    _deletionRevision++;
    final messenger = ScaffoldMessenger.of(sheetContext);
    messenger.clearSnackBars();
    messenger.removeCurrentSnackBar();
    Processor.clearHistory();
    _search.clear();
    setState(() {
      _query = '';
      _pinnedOnly = false;
      _leaving = null;
    });
    unawaited(InputFeedback.mediumImpact());
  }

  /// Deletes the [entry] and closes its row at [index].
  void _delete(
    BuildContext sheetContext,
    HistoryEntry entry, {
    required int index,
  }) {
    final deletion = Processor.removeHistoryEntry(entry.id);
    if (deletion == null) return;
    final revision = ++_deletionRevision;
    setState(() {
      _leaving = AppMotion.reduceMotion(sheetContext) ? null : (index, entry);
    });
    unawaited(InputFeedback.lightImpact());
    final strings = S.of(sheetContext);
    final messenger = ScaffoldMessenger.of(sheetContext);
    messenger.clearSnackBars();
    messenger.removeCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(strings.historyDeleted),
        action: SnackBarAction(
          label: strings.undo,
          onPressed: () {
            if (!mounted || revision != _deletionRevision) return;
            _deletionRevision++;
            if (Processor.restoreHistoryEntry(deletion)) {
              setState(() => _leaving = null);
              unawaited(InputFeedback.lightImpact());
            }
          },
        ),
      ),
    );
  }

  String? _dateBucket(HistoryEntry entry, S strings, DateTime todayStart) {
    if (entry.isPinned) return null;
    final ms = entry.timestampMs;
    if (ms == null) return null;
    final date = DateTime.fromMillisecondsSinceEpoch(ms);
    final entryDay = DateTime(date.year, date.month, date.day);
    final diffDays = todayStart.difference(entryDay).inDays;
    if (diffDays <= 0) return strings.historyToday;
    if (diffDays == 1) return strings.historyYesterday;
    return strings.historyEarlier;
  }

  double? _sumResults(List<HistoryEntry> entries) {
    if (entries.length < 2) return null;
    var total = 0.0;
    for (final entry in entries) {
      final value = double.tryParse(entry.preciseResult);
      if (value == null || !value.isFinite) return null;
      total = BasicArithmetic.evaluate(total, '+', value);
      if (!total.isFinite) return null;
    }
    return total;
  }

  Widget _entry(
    BuildContext context,
    HistoryEntry entry,
    ThemeModel model, {
    required int index,
    required String? heading,
    required bool showHeading,
    required bool isHeadingOfRow,
    required bool isNew,
  }) {
    final strings = S.of(context);
    final textColor = model.readableTextColor;
    final name = entry.name;
    final formattedResult = InputSettings.instance.formatDisplayNumber(
      entry.result,
    );
    final row = Dismissible(
      key: ValueKey(entry.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        color: Colors.red,
        child: Icon(
          Icons.delete_outline,
          semanticLabel: strings.deleteCalculation,
          color: Colors.white,
        ),
      ),
      // The row closes its gap itself, without the pause this one makes first.
      resizeDuration: null,
      onDismissed: (_) => _delete(context, entry, index: index),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              button: true,
              hint: strings.reuseResult,
              child: InkWell(
                onTap: () {
                  _deletionRevision++;
                  Processor.setFromHistory(
                    entry.result,
                    preciseResult: entry.preciseResult,
                    asOperandIfPending: true,
                  );
                  if (!widget.embedded) Navigator.pop(context);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AnimatedReveal(
                        visible: entry.isPinned || name != null,
                        alignment: Alignment.centerRight,
                        duration: AppMotion.fast,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              if (entry.isPinned)
                                Icon(
                                  Icons.push_pin,
                                  size: 16,
                                  color: textColor,
                                  semanticLabel: strings.historyPinned,
                                ),
                              if (name != null) ...[
                                if (entry.isPinned) const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.end,
                                    style: TextStyle(
                                      color: textColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      Text(
                        InputSettings.instance.formatDisplayExpression(
                          entry.equation,
                        ),
                        style: TextStyle(
                          color: model.secondaryTextColor,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.right,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        formattedResult,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 26,
                          fontWeight: FontWeight.w300,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: strings.copyCalculation,
            onPressed: () => ClipboardHelper.copy(
              context,
              _copyText(entry),
              source: entry.id,
            ),
            icon: CopyIcon(entry.id, color: textColor),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: MergeSemantics(
              child: Semantics(
                value: _equation(entry),
                child: PopupMenuButton<_HistoryEntryAction>(
                  tooltip: strings.historyEntryActions,
                  iconColor: textColor,
                  requestFocus: true,
                  onSelected: (action) {
                    if (!mounted || !context.mounted) return;
                    switch (action) {
                      case _HistoryEntryAction.edit:
                        unawaited(_edit(context, entry));
                      case _HistoryEntryAction.pin:
                        _pin(context, entry);
                      case _HistoryEntryAction.name:
                        unawaited(_name(context, entry));
                      case _HistoryEntryAction.delete:
                        _delete(context, entry, index: index);
                    }
                  },
                  itemBuilder: (_) => [
                    for (final (action, label) in [
                      (
                        _HistoryEntryAction.edit,
                        strings.historyEditCalculation,
                      ),
                      (
                        _HistoryEntryAction.pin,
                        entry.isPinned
                            ? strings.historyUnpinCalculation
                            : strings.historyPinCalculation,
                      ),
                      (
                        _HistoryEntryAction.name,
                        name == null
                            ? strings.historyNameCalculation
                            : strings.historyRenameCalculation,
                      ),
                      (_HistoryEntryAction.delete, strings.deleteCalculation),
                    ])
                      PopupMenuItem(
                        value: action,
                        child: Text(label, style: TextStyle(color: textColor)),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
    final day = heading == null
        ? null
        : AnimatedReveal(
            visible: showHeading,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 2),
              child: Semantics(
                header: true,
                child: Text(
                  heading,
                  style: TextStyle(
                    color: model.mutedTextColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
    return _HistoryRow(
      key: _itemKey(entry),
      heading: day,
      isHeadingOfRow: isHeadingOfRow,
      isNew: isNew,
      onGone: entry.id == _leaving?.$2.id
          ? () => setState(() => _leaving = null)
          : null,
      child: row,
    );
  }

  static LocalKey _itemKey(HistoryEntry entry) => ValueKey(('item', entry.id));

  void _noticeArrival(List<HistoryEntry> entries) {
    final known = _known;
    final all = _known = {for (final entry in entries) entry.id};
    if (known == null) return;
    final added = all.difference(known);
    // A restored backup adds many at once.
    if (added.length != 1) return;
    _arriving = added.single;
    // Rows that are built later only scroll into view.
    WidgetsBinding.instance.addPostFrameCallback((_) => _arriving = null);
  }

  Widget _contents(BuildContext context, ThemeModel model) {
    final strings = S.of(context);
    final entries = Processor.historyLog;
    final hasPinned = entries.any((entry) => entry.isPinned);
    _noticeArrival(entries);
    final query = _searchable(_query);
    final numericQuery = query.replaceAllMapped(_searchNumber, (match) {
      final number = match[0]!;
      return Processor.normalizeNumericInput(number) ??
          InputSettings.instance.canonicalExpression(number);
    });
    final filtered = entries.where((entry) {
      if (_pinnedOnly && !entry.isPinned) return false;
      if (query.isEmpty) return true;
      return _searchable(
            '${entry.equation} ${entry.result}',
          ).contains(numericQuery) ||
          _searchable(entry.name ?? '').contains(query);
    }).toList();
    final visibleSum = _sumResults(filtered);
    final visibleAvg = visibleSum == null || filtered.isEmpty
        ? null
        : BasicArithmetic.evaluate(visibleSum, '÷', filtered.length.toDouble());
    final formattedSum = visibleSum == null
        ? null
        : InputSettings.instance.formatDisplayNumber(
            Processor.formatResult(visibleSum),
          );
    final formattedAvg = visibleAvg == null || !visibleAvg.isFinite
        ? null
        : InputSettings.instance.formatDisplayNumber(
            Processor.formatResult(visibleAvg),
          );
    final rows = [...filtered];
    if (_leaving case (final index, final entry)) {
      rows.insert(min(index, rows.length), entry);
    }
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final textColor = model.readableTextColor;
    final filterActive = query.isNotEmpty || _pinnedOnly;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return CustomScrollView(
      scrollCacheExtent: const ScrollCacheExtent.pixels(1200),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            // The sheet's drag handle brings its own space above the title.
            padding: EdgeInsets.fromLTRB(20, widget.embedded ? 8 : 0, 20, 8),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final title = Text(
                  strings.history,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                );
                final actions = <Widget>[
                  IconButton(
                    key: const ValueKey('history-copy-bulk'),
                    tooltip: !filterActive
                        ? strings.copyAllHistory
                        : strings.copyMatchingHistory,
                    onPressed: filtered.isEmpty
                        ? null
                        : () => ClipboardHelper.copy(
                            context,
                            filtered.map(_copyText).join('\n'),
                            source: #historyText,
                          ),
                    color: textColor,
                    disabledColor: textColor.withValues(alpha: 0.35),
                    icon: const CopyIcon(
                      #historyText,
                      icon: Icons.copy_all_outlined,
                    ),
                  ),
                  IconButton(
                    key: const ValueKey('history-copy-tsv'),
                    tooltip: strings.historyCopyAsTsv,
                    onPressed: filtered.isEmpty
                        ? null
                        : () => ClipboardHelper.copy(
                            context,
                            filtered
                                .map((entry) {
                                  final expression =
                                      HistoryExpression.fromEquation(
                                        _equation(entry),
                                      );
                                  final result = InputSettings.instance
                                      .localizeNumber(entry.result);
                                  return '$expression\t$result';
                                })
                                .join('\n'),
                            source: #historyTable,
                          ),
                    color: textColor,
                    disabledColor: textColor.withValues(alpha: 0.35),
                    icon: const CopyIcon(
                      #historyTable,
                      icon: Icons.table_chart_outlined,
                    ),
                  ),
                  if (entries.isNotEmpty)
                    TextButton(
                      onPressed: () => _clearHistory(context),
                      child: Text(
                        query.isEmpty ? strings.clear : strings.clearAllHistory,
                        style: TextStyle(color: textColor, fontSize: 15),
                      ),
                    ),
                ];
                if (MediaQuery.textScalerOf(context).scale(15) > 24 ||
                    (constraints.maxWidth < 320 && query.isNotEmpty)) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      title,
                      Align(
                        alignment: Alignment.centerRight,
                        child: Wrap(
                          alignment: WrapAlignment.end,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: actions,
                        ),
                      ),
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: title),
                    ...actions,
                  ],
                );
              },
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  key: const ValueKey('history-search'),
                  controller: _search,
                  style: TextStyle(color: textColor),
                  textInputAction: TextInputAction.search,
                  inputFormatters: [LengthLimitingTextInputFormatter(256)],
                  onChanged: (value) => setState(() => _query = value),
                  onSubmitted: (_) => FocusScope.of(context).unfocus(),
                  decoration: InputDecoration(
                    labelText: strings.searchHistory,
                    labelStyle: TextStyle(color: textColor),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    prefixIcon: Icon(Icons.search, color: textColor),
                    suffixIcon: AnimatedIconSwap(
                      child: _query.isEmpty
                          ? const SizedBox.shrink(
                              key: ValueKey('history-search-empty'),
                            )
                          : IconButton(
                              key: const ValueKey('history-search-clear'),
                              tooltip: strings.clearSearch,
                              onPressed: () {
                                _search.clear();
                                setState(() => _query = '');
                              },
                              icon: Icon(Icons.close, color: textColor),
                            ),
                    ),
                  ),
                ),
                AnimatedReveal(
                  visible: hasPinned || _pinnedOnly,
                  alignment: AlignmentDirectional.centerStart,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: SmoothChip(
                        selected: _pinnedOnly,
                        child: FilterChip(
                          key: const ValueKey('history-pinned-filter'),
                          avatar: const Icon(Icons.push_pin_outlined, size: 16),
                          label: Text(strings.historyPinnedOnly),
                          selected: _pinnedOnly,
                          onSelected: (selected) =>
                              setState(() => _pinnedOnly = selected),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Divider(height: 1, color: model.dividerColor),
        ),
        if (rows.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 24, 24, 24 + bottomInset),
                child: StaggeredEntrance(
                  child: AnimatedValueSwitcher(
                    valueKey: filterActive ? 'no-matches' : 'empty',
                    alignment: Alignment.center,
                    duration: AppMotion.medium,
                    slideOffset: const Offset(0, 0.08),
                    scale: true,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (MediaQuery.textScalerOf(context).scale(14) <=
                            28) ...[
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: model.panelColor,
                              shape: BoxShape.circle,
                              border: Border.all(color: model.panelBorderColor),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Icon(
                                !filterActive
                                    ? Icons.history_rounded
                                    : Icons.search_off_rounded,
                                size: 28,
                                color: model.mutedTextColor,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        Text(
                          !filterActive
                              ? strings.noCalculationsYet
                              : strings.noHistoryMatches,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (!filterActive &&
                            MediaQuery.textScalerOf(context).scale(14) <=
                                28) ...[
                          const SizedBox(height: 6),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 280),
                            child: Text(
                              strings.historyEmptyHint,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: model.mutedTextColor,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ] else if (filterActive) ...[
                          const SizedBox(height: 10),
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: textColor,
                              side: BorderSide(color: model.panelBorderColor),
                            ),
                            onPressed: () {
                              _search.clear();
                              setState(() {
                                _query = '';
                                _pinnedOnly = false;
                              });
                            },
                            icon: const Icon(
                              Icons.filter_alt_off_outlined,
                              size: 18,
                            ),
                            label: Text(strings.clearSearch),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        else ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            sliver: SliverList.separated(
              itemCount: rows.length,
              findItemIndexCallback: (key) {
                final index = rows.indexWhere(
                  (entry) => _itemKey(entry) == key,
                );
                return index < 0 ? null : index;
              },
              itemBuilder: (_, index) {
                final entry = rows[index];
                String? dayAt(int index) => index < 0 || index >= rows.length
                    ? null
                    : _dateBucket(rows[index], strings, todayStart);
                final day = dayAt(index);
                final isNew = entry.id == _arriving;
                return _entry(
                  context,
                  entry,
                  model,
                  index: index,
                  heading: day == dayAt(index - 1) ? null : day,
                  // A single calculation needs no heading.
                  showHeading: filtered.length >= 2,
                  isHeadingOfRow:
                      day != dayAt(index + 1) || isNew && filtered.length == 2,
                  isNew: isNew,
                );
              },
              separatorBuilder: (_, _) => Divider(
                height: 1,
                indent: 20,
                endIndent: 20,
                color: model.dividerColor,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: AnimatedReveal(
              visible: visibleSum != null && formattedSum != null,
              child: visibleSum == null || formattedSum == null
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                      child: AnimatedContainer(
                        key: const ValueKey('history-visible-sum'),
                        duration: AppMotion.duration(context, AppMotion.theme),
                        curve: AppMotion.curve,
                        decoration: BoxDecoration(
                          color: model.panelColor,
                          border: Border.all(color: model.panelBorderColor),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          child: Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8,
                            runSpacing: 2,
                            children: [
                              Wrap(
                                spacing: 10,
                                runSpacing: 2,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  AnimatedValueSwitcher(
                                    valueKey:
                                        '${filtered.length}:$formattedSum',
                                    child: Text(
                                      strings.historyVisibleSum(
                                        filtered.length,
                                        formattedSum,
                                      ),
                                      style: TextStyle(
                                        color: model.panelTextColor,
                                        fontWeight: FontWeight.w600,
                                        fontFeatures: const [
                                          FontFeature.tabularFigures(),
                                        ],
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (formattedAvg != null)
                                    AnimatedValueSwitcher(
                                      valueKey: formattedAvg,
                                      child: Text(
                                        strings.historyAverage(formattedAvg),
                                        key: const ValueKey(
                                          'history-visible-avg',
                                        ),
                                        style: TextStyle(
                                          color: model.mutedTextColor,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          fontFeatures: const [
                                            FontFeature.tabularFigures(),
                                          ],
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                ],
                              ),
                              Wrap(
                                spacing: 2,
                                runSpacing: 2,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  if (visibleAvg != null && visibleAvg.isFinite)
                                    TextButton(
                                      key: const ValueKey('history-use-avg'),
                                      onPressed: () {
                                        Processor.useResult(visibleAvg);
                                        if (!widget.embedded) {
                                          Navigator.pop(context);
                                        }
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: model.panelTextColor,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      child: Text(strings.historyUseAverage),
                                    ),
                                  TextButton(
                                    onPressed: () {
                                      Processor.useResult(visibleSum);
                                      if (!widget.embedded) {
                                        Navigator.pop(context);
                                      }
                                    },
                                    style: TextButton.styleFrom(
                                      foregroundColor: model.panelTextColor,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    child: Text(strings.historyUseSum),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: bottomInset)),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ThemeModel>(context);
    if (widget.embedded) {
      return ListenableBuilder(
        listenable: InputSettings.instance,
        builder: (context, _) => ScaffoldMessenger(
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: model.backgroundColor,
            body: SafeArea(
              top: false,
              bottom: false,
              child: Builder(
                builder: (context) => _contents(context, model),
              ),
            ),
          ),
        ),
      );
    }
    final media = MediaQuery.of(context);
    // With the keyboard open the sheet is full height. Keep its handle below the
    // status bar, whose height the sheet's route has removed from media.
    final statusBar = MediaQueryData.fromView(View.of(context)).padding.top;
    return ListenableBuilder(
      listenable: InputSettings.instance,
      builder: (context, _) => LayoutBuilder(
        builder: (context, constraints) {
          final available = max(
            0.0,
            min(constraints.maxHeight, media.size.height) -
                statusBar -
                media.viewInsets.bottom,
          );
          final height = min(
            available,
            media.viewInsets.bottom > 0 ? available : media.size.height * 0.65,
          );
          return Padding(
            padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
            child: SizedBox(
              height: height,
              child: ScaffoldMessenger(
                child: Scaffold(
                  resizeToAvoidBottomInset: false,
                  backgroundColor: model.backgroundColor,
                  body: SafeArea(
                    top: false,
                    bottom: false,
                    child: Builder(
                      builder: (context) => _contents(context, model),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Makes room for a new calculation instead of pushing the others down at once,
/// and closes the gap of a deleted one.
class _HistoryRow extends StatefulWidget {
  const _HistoryRow({
    super.key,
    required this.heading,
    required this.isHeadingOfRow,
    required this.isNew,
    required this.onGone,
    required this.child,
  });

  final Widget? heading;

  /// Whether the [heading] comes and goes with this row.
  final bool isHeadingOfRow;
  final bool isNew;

  /// Set once the calculation is deleted, to be called when the gap is closed.
  final VoidCallback? onGone;
  final Widget child;

  @override
  State<_HistoryRow> createState() => _HistoryRowState();
}

class _HistoryRowState extends State<_HistoryRow>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: AppMotion.medium,
    value: widget.isNew || widget.onGone != null ? 0 : 1,
  );
  late final _size = CurvedAnimation(
    parent: _controller,
    curve: AppMotion.emphasized,
    reverseCurve: AppMotion.exitCurve,
  );

  /// How often the calculation was restored before its row was gone. What had
  /// been swiped aside has to be there again.
  int _returns = 0;

  @override
  void initState() {
    super.initState();
    if (widget.onGone == null) return;
    // It was scrolled out of the list before the gap was closed.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onGone?.call();
    });
  }

  @override
  void didUpdateWidget(_HistoryRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if ((oldWidget.onGone == null) == (widget.onGone == null)) return;
    if (widget.onGone == null) {
      _returns++;
      unawaited(_controller.forward());
    } else {
      unawaited(
        _controller.reverse().whenComplete(() {
          if (mounted) widget.onGone?.call();
        }),
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.value > 0 || widget.onGone != null) return;
    if (AppMotion.reduceMotion(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _size.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (widget.heading case final heading?)
        SizeTransition(
          key: const ValueKey('heading'),
          sizeFactor: widget.isHeadingOfRow ? _size : kAlwaysCompleteAnimation,
          alignment: Alignment.bottomCenter,
          child: FadeTransition(
            opacity: widget.isHeadingOfRow
                ? _controller
                : kAlwaysCompleteAnimation,
            child: SizedBox(width: double.infinity, child: heading),
          ),
        ),
      SizeTransition(
        key: const ValueKey('row'),
        sizeFactor: _size,
        alignment: Alignment.bottomCenter,
        child: FadeTransition(
          opacity: _controller,
          child: IgnorePointer(
            ignoring: widget.onGone != null,
            child: KeyedSubtree(
              key: ValueKey(('return', _returns)),
              child: widget.child,
            ),
          ),
        ),
      ),
    ],
  );
}

class _HistoryNameDialog extends StatefulWidget {
  const _HistoryNameDialog({required this.name});

  final String? name;

  @override
  State<_HistoryNameDialog> createState() => _HistoryNameDialogState();
}

class _HistoryNameDialogState extends State<_HistoryNameDialog> {
  final _form = GlobalKey<FormState>();
  late String _name = widget.name ?? '';

  void _save() {
    if (ModalRoute.of(context)?.isCurrent != true) return;
    if (_form.currentState?.validate() == true) {
      Navigator.of(context).pop(HistoryStorage.normalizeName(_name));
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = context.watch<ThemeModel>();
    final textStyle = TextStyle(color: model.readableTextColor);
    return AlertDialog(
      scrollable: true,
      backgroundColor: model.backgroundColor,
      title: Text(
        widget.name == null
            ? strings.historyNameCalculation
            : strings.historyRenameCalculation,
        style: textStyle,
      ),
      content: Form(
        key: _form,
        child: TextFormField(
          key: const ValueKey('history-calculation-name'),
          initialValue: _name,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          style: textStyle,
          onChanged: (value) => _name = value,
          onFieldSubmitted: (_) => _save(),
          validator: (value) =>
              HistoryStorage.normalizeName(value ?? '').length >
                  HistoryStorage.maxNameLength
              ? strings.historyNameTooLong
              : null,
          decoration: InputDecoration(
            labelText: strings.historyCalculationName,
            labelStyle: textStyle,
            errorStyle: textStyle,
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel, style: textStyle),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: model.readableTextColor,
            foregroundColor: model.backgroundColor,
          ),
          onPressed: _save,
          child: Text(strings.formulaSave),
        ),
      ],
    );
  }
}

class _HistoryEditor extends StatefulWidget {
  const _HistoryEditor({required this.expression});

  final String expression;

  @override
  State<_HistoryEditor> createState() => _HistoryEditorState();
}

class _HistoryEditorState extends State<_HistoryEditor> {
  late final _expression = TextEditingController(
    text: InputSettings.instance.localizeExpression(widget.expression),
  );
  bool _hasError = false;

  @override
  void dispose() {
    _expression.dispose();
    super.dispose();
  }

  void _calculate() {
    if (ModalRoute.of(context)?.isCurrent != true) return;
    if (Processor.rerunHistory(
      Processor.normalizeTypedExpression(_expression.text),
    )) {
      Navigator.of(context).pop(true);
    } else if (!_hasError) {
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = context.watch<ThemeModel>();
    final textStyle = TextStyle(color: model.readableTextColor);
    return AlertDialog(
      scrollable: true,
      backgroundColor: model.backgroundColor,
      title: Text(strings.historyEditCalculation, style: textStyle),
      content: TextField(
        key: const ValueKey('history-editor-expression'),
        controller: _expression,
        autofocus: true,
        minLines: 1,
        maxLines: 4,
        autocorrect: false,
        enableSuggestions: false,
        smartDashesType: SmartDashesType.disabled,
        textInputAction: TextInputAction.done,
        style: textStyle,
        inputFormatters: [
          LengthLimitingTextInputFormatter(HistoryExpression.maxLength),
        ],
        onChanged: (_) {
          if (_hasError) setState(() => _hasError = false);
        },
        onSubmitted: (_) => _calculate(),
        decoration: InputDecoration(
          labelText: strings.scientificExpression,
          labelStyle: textStyle,
          helperText: strings.historyExpressionHelp,
          helperStyle: textStyle,
          helperMaxLines: 3,
          errorText: _hasError ? strings.historyInvalidExpression : null,
          errorStyle: textStyle,
          errorMaxLines: 3,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel, style: textStyle),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: model.readableTextColor,
            foregroundColor: model.backgroundColor,
          ),
          onPressed: _calculate,
          child: Text(strings.scientificEvaluate),
        ),
      ],
    );
  }
}
