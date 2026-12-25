import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/theme_model.dart';

/// A key result that stays in view while a tool's numbers are edited.
class ToolResult {
  const ToolResult(this.label, this.value, {this.isBest = false});

  final String label;

  /// Null while the input is incomplete.
  final String? value;

  /// Marks the winner when results are compared.
  final bool isBest;
}

/// Lays out a tool's scrollable page. While one of its [ToolNumberField]s is
/// being edited on a phone or tablet, the app's own keypad opens with the key
/// results right above it, where the system keyboard used to cover them.
class ToolKeypadHost extends StatefulWidget {
  const ToolKeypadHost({
    super.key,
    required this.results,
    required this.child,
    this.editingText = false,
  });

  final List<ToolResult> results;
  final Widget child;

  /// Shows only the results, above the system keyboard, while free text that
  /// needs that keyboard is being edited.
  final bool editingText;

  @override
  State<ToolKeypadHost> createState() => _ToolKeypadHostState();
}

class _ToolKeypadHostState extends State<ToolKeypadHost> {
  static const _shortWindow = 420.0;
  static const _sideWidth = 300.0;

  /// Below this, the results would leave no room for the text being edited.
  static const _minHeightForResults = 160.0;

  /// In the order they appear on the page.
  var _fields = <_ToolNumberFieldState>[];
  _ToolNumberFieldState? _active;
  bool _updateScheduled = false;

  /// Desktop keyboards never cover the page.
  static bool get isTouchPlatform =>
      defaultTargetPlatform == TargetPlatform.iOS ||
      defaultTargetPlatform == TargetPlatform.android;

  void _register(_ToolNumberFieldState field) {
    _fields.add(field);
    _updateLater();
  }

  void _unregister(_ToolNumberFieldState field) {
    _fields.remove(field);
    if (_active == field) _active = null;
    _updateLater();
  }

  /// Pages add and remove fields while they are being built, and not always at
  /// the end, so look up the order once the page is complete.
  void _updateLater() {
    if (_updateScheduled) return;
    _updateScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateScheduled = false;
      if (!mounted) return;
      final fields = <_ToolNumberFieldState>[];
      void visit(Element element) {
        if (element case StatefulElement(:final _ToolNumberFieldState state)) {
          fields.add(state);
        } else {
          element.visitChildren(visit);
        }
      }

      context.visitChildElements(visit);
      setState(() => _fields = fields);
    });
  }

  void _focusChanged(_ToolNumberFieldState field, {required bool focused}) {
    if (!isTouchPlatform || (_active == field) == focused) return;
    setState(() => _active = focused ? field : null);
    if (focused) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _reveal(AppMotion.fast),
      );
    }
  }

  void _reveal(Duration duration) {
    final field = _active;
    if (field == null || !mounted || !field.mounted) return;
    final box = field.context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    box.showOnScreen(
      rect: (Offset.zero & box.size).inflate(12),
      duration: AppMotion.duration(context, duration),
      curve: AppMotion.curve,
    );
  }

  void _next() {
    final index = _fields.indexOf(_active!) + 1;
    if (index < _fields.length) _fields[index]._startReplacing();
  }

  Widget _keypad(
    BuildContext context, {
    required bool compact,
    required double rowHeight,
  }) {
    final strings = S.of(context);
    final field = _active;
    final signed = field?.widget.signed ?? false;
    final hasNext = field != null && _fields.lastOrNull != field;

    Widget key(CalculatorKey key, {bool enabled = true}) => Expanded(
      child: enabled
          ? key
          : ExcludeSemantics(
              child: IgnorePointer(child: Opacity(opacity: 0.35, child: key)),
            ),
    );
    Widget digit(String value) => key(
      CalculatorKey(
        symbol: Keys.zero,
        labelOverride: value,
        semanticsLabelOverride: value,
        onTapOverride: () => _active?._insertDigits(value),
      ),
    );
    final decimal = key(
      CalculatorKey(
        symbol: Keys.decimal,
        onTapOverride: () => _active?._insertDecimal(),
      ),
      enabled: field?.widget.decimal ?? true,
    );
    final backspace = key(
      CalculatorKey(
        symbol: Keys.back,
        onTapOverride: () => _active?._backspace(),
      ),
    );
    final clear = key(
      CalculatorKey(symbol: Keys.clear, onTapOverride: () => _active?._clear()),
    );
    final signOrZeros = signed
        ? key(
            CalculatorKey(
              symbol: Keys.sign,
              onTapOverride: () => _active?._toggleSign(),
            ),
          )
        : digit('00');
    // Reuse the function and "=" colors for the two navigation keys.
    final next = key(
      CalculatorKey(
        key: const ValueKey('tool-keypad-next'),
        symbol: Keys.percent,
        labelOverride: strings.keypadNext,
        semanticsLabelOverride: strings.keypadNext,
        onTapOverride: _next,
      ),
      enabled: hasNext,
    );
    final done = key(
      CalculatorKey(
        key: const ValueKey('tool-keypad-done'),
        symbol: Keys.equals,
        labelOverride: strings.keypadDone,
        semanticsLabelOverride: strings.keypadDone,
        onTapOverride: () => _active?._focus.unfocus(),
      ),
    );

    final rows = compact
        ? [
            [for (var i = 1; i <= 5; i++) digit('$i'), backspace, clear, next],
            [
              for (var i = 6; i <= 9; i++) digit('$i'),
              digit('0'),
              decimal,
              signOrZeros,
              done,
            ],
          ]
        : [
            [digit('7'), digit('8'), digit('9'), backspace],
            [digit('4'), digit('5'), digit('6'), clear],
            [digit('1'), digit('2'), digit('3'), next],
            [signOrZeros, digit('0'), decimal, done],
          ];
    return Container(
      key: const ValueKey('tool-keypad'),
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
      height: rows.length * rowHeight + 8,
      child: Column(
        children: [
          for (final row in rows)
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: row,
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    final keypadOpen = _active != null;
    return _ToolKeypadScope(
      host: this,
      // The Android back button closes the keypad first, like a keyboard.
      child: PopScope(
        canPop: !keypadOpen || defaultTargetPlatform != TargetPlatform.android,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _active?._focus.unfocus();
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            final height =
                constraints.maxHeight - MediaQuery.paddingOf(context).bottom;
            final short = height < _shortWindow;
            final beside =
                short &&
                _fields.isNotEmpty &&
                constraints.maxWidth >= _sideWidth * 2;
            final compact = short && !beside;
            final resultsOnly =
                !keypadOpen &&
                widget.editingText &&
                isTouchPlatform &&
                height >= _minHeightForResults;
            final rowHeight =
                (height * (compact ? 0.28 : 0.36) / (compact ? 2 : 4)).clamp(
                  compact ? 44.0 : 48.0,
                  56.0,
                );
            final border = BorderSide(color: model.panelBorderColor);
            return Flex(
              direction: beside ? Axis.horizontal : Axis.vertical,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: NotificationListener<ScrollMetricsNotification>(
                    // Follow the page as it makes room for the keypad.
                    onNotification: (notification) {
                      if (notification.depth == 0 &&
                          notification.metrics.axis == Axis.vertical) {
                        _reveal(Duration.zero);
                      }
                      return false;
                    },
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: widget.child,
                    ),
                  ),
                ),
                AnimatedReveal(
                  visible: keypadOpen || resultsOnly,
                  alignment: AlignmentDirectional.topStart,
                  slideOffset: Offset.zero,
                  // Taps on the keys belong to the field being edited.
                  child: TextFieldTapRegion(
                    child: SizedBox(
                      width: beside ? _sideWidth : null,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          border: beside
                              ? BorderDirectional(start: border)
                              : BorderDirectional(top: border),
                        ),
                        child: SafeArea(
                          top: false,
                          child: Center(
                            heightFactor: beside ? null : 1,
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 520),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _ToolResults(widget.results),
                                  if (keypadOpen)
                                    // Beside the page, the height is limited.
                                    Flexible(
                                      flex: beside ? 1 : 0,
                                      child: _keypad(
                                        context,
                                        compact: compact,
                                        rowHeight: rowHeight,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ToolKeypadScope extends InheritedWidget {
  const _ToolKeypadScope({required this.host, required super.child});

  final _ToolKeypadHostState host;

  @override
  bool updateShouldNotify(_ToolKeypadScope oldWidget) => host != oldWidget.host;
}

class _ToolResults extends StatelessWidget {
  const _ToolResults(this.results);

  final List<ToolResult> results;

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    final theme = Theme.of(context).textTheme;
    final ink = model.readableTextColor;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.4,
      child: Padding(
        key: const ValueKey('tool-results'),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (index, result) in results.indexed) ...[
              if (index > 0) const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AnimatedReveal(
                          visible: result.isBest,
                          slideOffset: Offset.zero,
                          child: Padding(
                            padding: const EdgeInsetsDirectional.only(end: 4),
                            child: Icon(
                              Icons.check_circle,
                              size: 14,
                              color: ink,
                            ),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            result.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.bodySmall?.copyWith(
                              color: model.mutedTextColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        result.value ?? '—',
                        maxLines: 1,
                        style: theme.titleLarge?.copyWith(
                          color: ink,
                          fontWeight: FontWeight.w600,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A number input for tools. Inside a [ToolKeypadHost] it opens the app's own
/// keypad on phones and tablets; elsewhere it uses the normal keyboard.
class ToolNumberField extends StatefulWidget {
  const ToolNumberField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.decoration,
    this.error,
    this.decimal = true,
    this.signed = false,
    this.maxLength = 64,
    this.textInputAction = TextInputAction.done,
  });

  final TextEditingController controller;

  /// Called for typing on any keyboard, including the app's own keypad.
  final ValueChanged<String> onChanged;
  final InputDecoration decoration;

  /// What is wrong with the current text. Shown once a number was started, so
  /// not for an empty field or a sign on its own.
  final String? error;
  final bool decimal;
  final bool signed;
  final int maxLength;
  final TextInputAction textInputAction;

  @override
  State<ToolNumberField> createState() => _ToolNumberFieldState();
}

class _ToolNumberFieldState extends State<ToolNumberField> {
  final _focus = FocusNode();
  _ToolKeypadHostState? _host;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocusChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final host = context
        .dependOnInheritedWidgetOfExactType<_ToolKeypadScope>()
        ?.host;
    if (host == _host) return;
    _host?._unregister(this);
    _host = host?.._register(this);
  }

  @override
  void dispose() {
    _host?._unregister(this);
    _focus.dispose();
    super.dispose();
  }

  void _onFocusChanged() =>
      _host?._focusChanged(this, focused: _focus.hasFocus);

  /// Moves here from another field; the next key replaces the old number.
  void _startReplacing() {
    widget.controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: widget.controller.text.length,
    );
    _focus.requestFocus();
  }

  /// The text around the caret or selection.
  (String, String, String) get _parts {
    final text = widget.controller.text;
    final selection = widget.controller.selection;
    final valid = selection.isValid && selection.end <= text.length;
    final start = valid ? selection.start : text.length;
    final end = valid ? selection.end : text.length;
    return (
      text.substring(0, start),
      text.substring(start, end),
      text.substring(end),
    );
  }

  void _setText(String before, String after) {
    final text = '$before$after';
    if (text.length > widget.maxLength) return;
    if (text == widget.controller.text &&
        widget.controller.selection.isCollapsed) {
      return;
    }
    widget.controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: before.length),
    );
    widget.onChanged(text);
  }

  static bool _isSign(String text) => text == '-' || text == '−';

  void _insertDigits(String digits) {
    var (before, _, after) = _parts;
    var added = digits;
    if (after.isEmpty) {
      // A lone zero is only a placeholder: 5 replaces it instead of making 05.
      if (before.endsWith('0') &&
          (before.length == 1 ||
              _isSign(before.substring(0, before.length - 1)))) {
        before = before.substring(0, before.length - 1);
      }
      if ((before.isEmpty || _isSign(before)) && digits == '00') added = '0';
    }
    _setText('$before$added', after);
  }

  void _insertDecimal() {
    final separator = InputSettings.instance.decimalSeparator;
    final (before, _, after) = _parts;
    if (before.contains(separator) || after.contains(separator)) return;
    final zero = before.isEmpty || _isSign(before) ? '0' : '';
    _setText('$before$zero$separator', after);
  }

  void _toggleSign() {
    final text = widget.controller.text;
    final (before, selected, after) = _parts;
    if (text.isNotEmpty && _isSign(text[0])) {
      final caret = before.length + selected.length;
      final unsigned = text.substring(1);
      _setText(
        unsigned.substring(0, caret > 0 ? caret - 1 : 0),
        unsigned.substring(caret > 0 ? caret - 1 : 0),
      );
    } else {
      _setText('-$before$selected', after);
    }
  }

  void _backspace() {
    final (before, selected, after) = _parts;
    if (selected.isEmpty && before.isEmpty) return;
    _setText(
      selected.isNotEmpty || before.isEmpty
          ? before
          : before.characters.skipLast(1).toString(),
      after,
    );
  }

  void _clear() => _setText('', '');

  @override
  Widget build(BuildContext context) {
    final usesKeypad = _host != null && _ToolKeypadHostState.isTouchPlatform;
    final text = widget.controller.text.trim();
    final started = text.isNotEmpty && !_isSign(text);
    return TextField(
      controller: widget.controller,
      focusNode: _focus,
      style: TextStyle(color: context.watch<ThemeModel>().readableTextColor),
      keyboardType: usesKeypad
          ? TextInputType.none
          : TextInputType.numberWithOptions(
              decimal: widget.decimal,
              signed: widget.signed,
            ),
      textInputAction: widget.textInputAction,
      inputFormatters: [LengthLimitingTextInputFormatter(widget.maxLength)],
      onChanged: widget.onChanged,
      decoration: widget.decoration.copyWith(
        errorText: started ? widget.error : null,
      ),
    );
  }
}

/// Leaves a tool right away even while its keypad is open. The default button
/// would only close the keypad, as the Android back button does.
class ToolBackButton extends StatelessWidget {
  const ToolBackButton({super.key});

  @override
  Widget build(BuildContext context) =>
      BackButton(onPressed: () => Navigator.of(context).pop());
}
