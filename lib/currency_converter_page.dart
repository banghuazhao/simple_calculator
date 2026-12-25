import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/tool_keypad.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/clipboard_helper.dart';
import 'package:simple_calculator/util/copy_icon.dart';
import 'package:simple_calculator/util/currency_converter.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/page_heroes.dart';
import 'package:simple_calculator/util/page_widgets.dart';
import 'package:simple_calculator/util/theme_model.dart';

String _formatMoney(double value) =>
    InputSettings.instance.formatDisplayNumber(value.toStringAsFixed(2));

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  static const icon = Icons.currency_exchange;

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  final _amount = TextEditingController(text: '100');
  final _customRate = TextEditingController();
  late String _from;
  late String _to;
  bool _refreshing = false;
  double _swapTurns = 0.0;

  /// What the rate field shows until the user types a rate.
  String _shownRate = '';

  CurrencyConverterStore get _store => CurrencyConverterStore.instance;

  @override
  void initState() {
    super.initState();
    _store.ensureLoaded();
    _from = _store.lastFrom;
    _to = _store.lastTo;
    _syncRateController();
    if (_store.needsRefresh) unawaited(_refreshRates(automatic: true));
  }

  @override
  void dispose() {
    _amount.dispose();
    _customRate.dispose();
    super.dispose();
  }

  void _syncRateController() {
    final rate = _store.rateBetween(_from, _to);
    _shownRate = InputSettings.instance.localizeNumber(
      Processor.formatResult(double.parse(rate.toStringAsPrecision(6))),
    );
    _customRate.value = TextEditingValue(
      text: _shownRate,
      selection: TextSelection.collapsed(offset: _shownRate.length),
    );
  }

  void _setFrom(String code) {
    setState(() {
      _from = code;
      _store.setPair(_from, _to);
      _syncRateController();
    });
  }

  void _setTo(String code) {
    setState(() {
      _to = code;
      _store.setPair(_from, _to);
      _syncRateController();
    });
  }

  void _swap(double? result) {
    setState(() {
      _swapTurns += 0.5;
      final previous = _from;
      _from = _to;
      _to = previous;
      _store.setPair(_from, _to);
      if (result != null && result.isFinite) {
        final text = InputSettings.instance.localizeNumber(
          Processor.formatResult(result),
        );
        _amount.value = TextEditingValue(
          text: text,
          selection: TextSelection.collapsed(offset: text.length),
        );
      }
      _syncRateController();
    });
  }

  /// An [automatic] refresh stays in the background: it reports nothing and
  /// leaves a rate that is being typed alone.
  Future<void> _refreshRates({bool automatic = false}) async {
    if (_refreshing) return;
    setState(() => _refreshing = true);
    final ok = await _store.refreshOnline();
    if (!mounted) return;
    setState(() {
      _refreshing = false;
      if (!automatic || _customRate.text == _shownRate) _syncRateController();
    });
    if (automatic) return;
    final strings = S.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok ? strings.currencyRefreshSuccess : strings.currencyRefreshFailed,
          ),
        ),
      );
  }

  Widget _currencyDropdown(
    String label,
    String value,
    ValueChanged<String> onChanged,
  ) {
    return PickerField<String>(
      label: label,
      value: value,
      values: [for (final c in CurrencyConverterStore.currencies) c.code],
      textOf: (code) {
        final c = CurrencyConverterStore.infoFor(code);
        return '${c.code} (${c.symbol}) — ${c.name}';
      },
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = context.watch<ThemeModel>();
    final theme = Theme.of(context);
    final foreground = model.readableTextColor;
    final displayValue = Processor.currentNumericValue;

    return ListenableBuilder(
      listenable: _store,
      builder: (context, _) {
        final amount = Processor.parseNumericInput(_amount.text.trim());
        final rate = _store.rateBetween(_from, _to);
        final isCustom = _store.hasCustomRate(_from, _to);
        final result = amount == null ? null : _store.convert(amount, _from, _to);
        final validResult = result != null && result.isFinite;
        final toInfo = CurrencyConverterStore.infoFor(_to);
        final resultText = validResult
            ? '${toInfo.symbol}${_formatMoney(result)} $_to'
            : null;
        final rateText = InputSettings.instance.formatDisplayNumber(
          Processor.formatResult(double.parse(rate.toStringAsPrecision(6))),
        );
        final rateDate = DateFormat.yMMMd(
          Localizations.localeOf(context).toString(),
        ).format(_store.rateDate(_from, _to));
        final statusText = _from == _to
            ? null
            : isCustom
            ? strings.currencyCustomRateActive
            : _store.usesBuiltInRate(_from, _to)
            ? strings.currencyOfflineRates(rateDate)
            : strings.currencyUpdatedAt(rateDate);

        return Theme(
          data: theme.copyWith(
            colorScheme: theme.colorScheme.copyWith(
              primary: foreground,
              onPrimary: model.backgroundColor,
              secondaryContainer: foreground,
              onSecondaryContainer: model.backgroundColor,
              surface: model.panelColor,
              onSurface: model.panelTextColor,
              onSurfaceVariant: foreground,
            ),
          ),
          child: Scaffold(
            backgroundColor: model.backgroundColor,
            appBar: AppBar(
              backgroundColor: model.backgroundColor,
              foregroundColor: foreground,
              leading: const ToolBackButton(),
              title: PageTitle(
                strings.currencyConverter,
                icon: CurrencyConverterPage.icon,
              ),
              actions: [
                IconButton(
                  key: const ValueKey('currency-pin-button'),
                  tooltip: _store.isPairPinned(_from, _to)
                      ? strings.currencyUnpinPair
                      : strings.currencyPinPair,
                  onPressed: _from == _to
                      ? null
                      : () => _store.togglePinPair(_from, _to),
                  icon: AnimatedIconSwap(
                    child: Icon(
                      _store.isPairPinned(_from, _to)
                          ? Icons.push_pin
                          : Icons.push_pin_outlined,
                      key: ValueKey(_store.isPairPinned(_from, _to)),
                    ),
                  ),
                ),
                IconButton(
                  key: const ValueKey('currency-refresh-button'),
                  tooltip: strings.currencyRefreshRates,
                  onPressed: _refreshing ? null : _refreshRates,
                  icon: AnimatedIconSwap(
                    rotate: false,
                    child: _refreshing
                        ? SizedBox(
                            key: const ValueKey('currency-refresh-loading'),
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: foreground,
                            ),
                          )
                        : const Icon(
                            Icons.refresh,
                            key: ValueKey('currency-refresh-idle'),
                          ),
                  ),
                ),
              ],
            ),
            body: SafeArea(
              top: false,
              bottom: false,
              child: ToolKeypadHost(
                results: [ToolResult('$_from → $_to', resultText)],
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: pagePadding(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ToolNumberField(
                          key: const ValueKey('currency-amount-field'),
                          controller: _amount,
                          signed: true,
                          maxLength: 32,
                          onChanged: (_) => setState(() {}),
                          error: amount == null
                              ? strings.formulaInvalidInput
                              : null,
                          decoration: InputDecoration(
                            labelText: strings.converterAmount,
                          ),
                        ),
                        if (displayValue != null && displayValue != 0) ...[
                          const SizedBox(height: 8),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: ActionChip(
                              avatar: Icon(
                                Icons.calculate_outlined,
                                size: 16,
                                color: model.panelTextColor,
                              ),
                              label: Text(
                                strings.useCurrentDisplay(
                                  InputSettings.instance.formatDisplayNumber(
                                    Processor.formatResult(displayValue),
                                  ),
                                ),
                              ),
                              onPressed: () {
                                final text = InputSettings.instance
                                    .localizeNumber(
                                      Processor.formatResult(displayValue),
                                    );
                                setState(() {
                                  _amount.value = TextEditingValue(
                                    text: text,
                                    selection: TextSelection.collapsed(
                                      offset: text.length,
                                    ),
                                  );
                                });
                              },
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final fromField = _currencyDropdown(
                              strings.converterFrom,
                              _from,
                              _setFrom,
                            );
                            final toField = _currencyDropdown(
                              strings.converterTo,
                              _to,
                              _setTo,
                            );
                            final wide = constraints.maxWidth >= 460;
                            final swap = IconButton(
                              tooltip: strings.converterSwap,
                              color: foreground,
                              onPressed: () => _swap(result),
                              icon: AnimatedRotation(
                                turns: _swapTurns,
                                duration: AppMotion.duration(
                                  context,
                                  AppMotion.medium,
                                ),
                                curve: AppMotion.emphasized,
                                child: Icon(
                                  wide ? Icons.swap_horiz : Icons.swap_vert,
                                ),
                              ),
                            );
                            // Each field keeps its choice and trades places.
                            final swapped = (_swapTurns * 2).round().isOdd;
                            if (wide) {
                              return Row(
                                children: [
                                  Expanded(
                                    key: ValueKey(swapped),
                                    child: SlideToPlace(
                                      trigger: _swapTurns,
                                      child: fromField,
                                    ),
                                  ),
                                  swap,
                                  Expanded(
                                    key: ValueKey(!swapped),
                                    child: SlideToPlace(
                                      trigger: _swapTurns,
                                      child: toField,
                                    ),
                                  ),
                                ],
                              );
                            }
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SlideToPlace(
                                  key: ValueKey(swapped),
                                  trigger: _swapTurns,
                                  child: fromField,
                                ),
                                Align(child: swap),
                                SlideToPlace(
                                  key: ValueKey(!swapped),
                                  trigger: _swapTurns,
                                  child: toField,
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        AnimatedContainer(
                          duration: AppMotion.duration(
                            context,
                            AppMotion.theme,
                          ),
                          curve: AppMotion.curve,
                          decoration: BoxDecoration(
                            color: model.panelColor,
                            border: Border.all(color: model.panelBorderColor),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Semantics(
                              liveRegion: true,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              strings.scientificResult,
                                              style: TextStyle(
                                                color: model.panelTextColor,
                                              ),
                                            ),
                                            Builder(
                                              builder: (context) {
                                                final resultLabel =
                                                    resultText ??
                                                    strings.formulaNoResult;
                                                final style = theme
                                                    .textTheme
                                                    .headlineSmall!
                                                    .copyWith(
                                                      color:
                                                          model.panelTextColor,
                                                      fontFeatures: const [
                                                        FontFeature.tabularFigures(),
                                                      ],
                                                    );
                                                return NumberHero.result(
                                                  text: resultLabel,
                                                  style: style,
                                                  child: AnimatedValueSwitcher(
                                                    valueKey: resultLabel,
                                                    child: SelectableText(
                                                      resultLabel,
                                                      key: const ValueKey(
                                                        'currency-result-text',
                                                      ),
                                                      style: style,
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      AnimatedIconSwap(
                                        rotate: false,
                                        child: validResult
                                            ? IconButton(
                                                key: const ValueKey(
                                                  'currency-copy-visible',
                                                ),
                                                tooltip: strings.copyResult,
                                                color: model.panelTextColor,
                                                icon: CopyIcon(
                                                  ClipboardHelper.numberText(
                                                    result.toStringAsFixed(2),
                                                  ),
                                                ),
                                                onPressed: () =>
                                                    ClipboardHelper.copyNumber(
                                                      context,
                                                      result.toStringAsFixed(2),
                                                    ),
                                              )
                                            : const SizedBox.shrink(
                                                key: ValueKey(
                                                  'currency-copy-hidden',
                                                ),
                                              ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    [
                                      '1 $_from = $rateText $_to',
                                      ?statusText,
                                    ].join(' · '),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: model.panelTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: ToolNumberField(
                                key: const ValueKey('currency-custom-rate'),
                                controller: _customRate,
                                onChanged: (text) {
                                  final parsed = Processor.parseNumericInput(
                                    text,
                                  );
                                  if (parsed != null && parsed > 0) {
                                    _store.setCustomRate(_from, _to, parsed);
                                  }
                                },
                                decoration: InputDecoration(
                                  labelText:
                                      '${strings.currencyCustomRate} (1 $_from → $_to)',
                                ),
                              ),
                            ),
                            AnimatedReveal(
                              visible: isCustom,
                              alignment: Alignment.centerRight,
                              slideOffset: const Offset(0.3, 0),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: IconButton(
                                key: const ValueKey('currency-reset-rate'),
                                tooltip: strings.currencyResetRate,
                                color: foreground,
                                icon: const Icon(Icons.restore),
                                onPressed: () {
                                  _store.clearCustomRate(_from, _to);
                                  _syncRateController();
                                },
                              ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            minimumSize: const Size(0, 48),
                          ),
                          onPressed: validResult
                              ? () => useInCalculator(context, result)
                              : null,
                          icon: const Icon(Icons.calculate_outlined),
                          label: Text(strings.reuseResult),
                        ),
                        AnimatedReveal(
                          visible: _store.pinnedPairs.isNotEmpty,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: 16),
                              Text(
                                strings.converterPinnedPairs,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: foreground,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              ChipGroup(
                                key: const ValueKey('currency-pinned-pairs'),
                                children: [
                                  for (final pair in _store.pinnedPairs)
                                    ActionChip(
                                      avatar: Icon(
                                        Icons.push_pin_outlined,
                                        size: 14,
                                        color: model.panelTextColor,
                                      ),
                                      label: Text('${pair.$1} → ${pair.$2}'),
                                      onPressed: () {
                                        setState(() {
                                          _from = pair.$1;
                                          _to = pair.$2;
                                          _store.setPair(_from, _to);
                                          _syncRateController();
                                        });
                                      },
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        AnimatedReveal(
                          visible: validResult,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: Material(
                              key: const ValueKey('currency-popular-breakdown'),
                              animationDuration: AppMotion.duration(
                                context,
                                AppMotion.theme,
                              ),
                              color: model.panelColor,
                              clipBehavior: Clip.antiAlias,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                                side: BorderSide(color: model.panelBorderColor),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Semantics(
                                      header: true,
                                      child: Text(
                                        strings.currencyPopularConversions,
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                              color: model.panelTextColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    for (final code in const [
                                      'USD',
                                      'EUR',
                                      'GBP',
                                      'JPY',
                                      'CNY',
                                      'AUD',
                                      'NZD',
                                      'CAD',
                                    ])
                                      if (code != _from && code != _to)
                                        Builder(
                                          builder: (context) {
                                            final converted = _store.convert(
                                              amount!,
                                              _from,
                                              code,
                                            );
                                            if (!converted.isFinite) {
                                              return const SizedBox.shrink();
                                            }
                                            final info =
                                                CurrencyConverterStore.infoFor(
                                                  code,
                                                );
                                            return InkWell(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              onTap: () =>
                                                  ClipboardHelper.copyNumber(
                                                    context,
                                                    converted.toStringAsFixed(
                                                      2,
                                                    ),
                                                  ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 6,
                                                      horizontal: 4,
                                                    ),
                                                child: Wrap(
                                                  alignment:
                                                      WrapAlignment.spaceBetween,
                                                  spacing: 12,
                                                  children: [
                                                    Text(
                                                      '${info.code} · ${info.name}',
                                                      style: TextStyle(
                                                        color: model
                                                            .panelTextColor,
                                                      ),
                                                    ),
                                                    Text(
                                                      '${info.symbol}${_formatMoney(converted)}',
                                                      style: TextStyle(
                                                        color: model
                                                            .panelTextColor,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontFeatures: const [
                                                          FontFeature.tabularFigures(),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
