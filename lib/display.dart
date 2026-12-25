import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/clipboard_helper.dart';
import 'package:simple_calculator/util/copy_icon.dart';
import 'package:simple_calculator/util/input_feedback.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/page_heroes.dart';
import 'package:simple_calculator/util/text_size.dart';
import 'package:simple_calculator/util/theme_model.dart';

class Display extends StatefulWidget {
  const Display({
    super.key,
    required this.current,
    required this.history,
    this.isResult = false,
    this.preview,
    this.error,
    this.leftOperand,
    this.rightOperand,
    this.binaryOperator,
    this.rightOperandIsPercent = false,
    this.onCorrectOperand,
    this.onBackspace,
    this.onPaste,
  });

  final String current;
  final String history;
  final bool isResult;
  final String? preview;
  final CalculationError? error;
  final OperandEdit? leftOperand;
  final OperandEdit? rightOperand;
  final String? binaryOperator;
  final bool rightOperandIsPercent;
  final ValueChanged<OperandEdit>? onCorrectOperand;
  final VoidCallback? onBackspace;
  final VoidCallback? onPaste;

  @override
  State<Display> createState() => _DisplayState();
}

class _DisplayState extends State<Display> with SingleTickerProviderStateMixin {
  static const _previewKey = ValueKey('display-live-preview-visible');

  int _errorShakeCount = 0;

  /// How far the finger has moved, and how far the number has followed it.
  double _swiped = 0;
  late final _pull = AnimationController.unbounded(vsync: this);

  /// Tells one number from the next. What is typed just changes, a new number
  /// comes in.
  late String _number = widget.isResult ? 'result_${widget.current}' : 'input';

  /// Whether the result is what the preview already showed. It grows out of it.
  bool _confirmed = false;

  /// Whether that was undone. The result turns into the preview again.
  bool _withdrawn = false;

  /// Counts the expressions, for a new one to replace the last as a whole.
  int _expression = 0;

  @override
  void didUpdateWidget(covariant Display oldWidget) {
    super.didUpdateWidget(oldWidget);
    final isError = widget.current == 'Error' || widget.error != null;
    final wasError = oldWidget.current == 'Error' || oldWidget.error != null;
    if (isError && (!wasError || widget.error != oldWidget.error)) {
      _errorShakeCount++;
    }

    final changed = widget.current != oldWidget.current;
    if (widget.isResult ||
        oldWidget.isResult ||
        changed ||
        widget.preview != oldWidget.preview) {
      _withdrawn =
          !widget.isResult &&
          oldWidget.isResult &&
          _isPreview(widget.preview, oldWidget.current);
    }
    if (!widget.isResult) {
      if (oldWidget.isResult &&
          widget.leftOperand?.display != oldWidget.leftOperand?.display) {
        _expression++;
      }
      _confirmed = false;
      // An operator goes on with the result that is there.
      if (changed || widget.binaryOperator == null) _number = 'input';
    } else if (changed || !oldWidget.isResult) {
      _confirmed =
          !oldWidget.isResult &&
          !isError &&
          _isPreview(oldWidget.preview, widget.current);
      _number = 'result_${widget.current}';
    }
  }

  @override
  void dispose() {
    _pull.dispose();
    super.dispose();
  }

  void _onSwipe(DragUpdateDetails details) {
    if (AppMotion.reduceMotion(context)) return;
    _swiped += details.primaryDelta ?? 0;
    // Follows closely at first and then holds back, never past 32 points.
    _pull.value = _swiped / (1 + _swiped.abs() / 32);
  }

  void _onSwipeEnd([DragEndDetails? details]) {
    if ((details?.primaryVelocity ?? 0).abs() >= 150) {
      unawaited(InputFeedback.lightImpact());
      widget.onBackspace!();
    }
    _swiped = 0;
    if (_pull.value == 0) return;
    unawaited(
      _pull.animateTo(
        0,
        duration: AppMotion.medium,
        curve: AppMotion.emphasized,
      ),
    );
  }

  String _formatForDisplay(String s) =>
      InputSettings.instance.formatDisplayNumber(s);

  bool _isPreview(String? preview, String result) =>
      preview != null &&
      _formatForDisplay(preview) == _formatForDisplay(result);

  Widget _operand(
    OperandEdit operand,
    String label,
    TextStyle style,
    double slotHeight,
    ThemeModel model,
  ) {
    final percent =
        operand.position == OperandPosition.right &&
        widget.rightOperandIsPercent;
    final value = '${_formatForDisplay(operand.display)}${percent ? '%' : ''}';
    final ink = style.color ?? model.panelTextColor;
    return Flexible(
      child: SlideToPlace(
        trigger: widget.isResult,
        child: PressScale(
          pressedScale: 0.94,
          child: Tooltip(
            message: label,
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: ink,
                backgroundColor: ink.withValues(
                  alpha: model.highContrastEnabled ? 0.16 : 0.075,
                ),
                minimumSize: Size(44, math.min(34, slotHeight)),
                maximumSize: Size(double.infinity, slotHeight),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 2,
                ),
                visualDensity: VisualDensity.compact,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: model.panelBorderColor),
                ),
                textStyle: style.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              onPressed: () => widget.onCorrectOperand!(operand),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(value, maxLines: 1, softWrap: false),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = Provider.of<ThemeModel>(context);
    final compact = MediaQuery.sizeOf(context).height <= 740;
    final transitionDuration = AppMotion.duration(
      context,
      const Duration(milliseconds: 180),
    );
    final themeDuration = AppMotion.duration(context, AppMotion.theme);
    final textColor = model.panelTextColor;
    final actionIconColor = model.highContrastEnabled
        ? textColor
        : textColor.withValues(alpha: 0.65);

    final mainStyle =
        Theme.of(context).textTheme.displayMedium?.copyWith(
          color: textColor,
          fontWeight: FontWeight.w500,
          fontSize: compact ? 48 : 60,
          fontFeatures: const [FontFeature.tabularFigures()],
        ) ??
        const TextStyle();

    final historyStyle =
        Theme.of(context).textTheme.bodyLarge
            ?.copyWith(color: textColor, fontSize: compact ? 14 : 16) ??
        const TextStyle();

    final previewStyle =
        Theme.of(context).textTheme.titleMedium?.copyWith(
          color: model.highContrastEnabled
              ? textColor
              : textColor.withValues(alpha: 0.65),
          fontSize: compact ? 15 : 18,
          fontFeatures: const [FontFeature.tabularFigures()],
        ) ??
        const TextStyle();

    return ListenableBuilder(
      listenable: InputSettings.instance,
      builder: (context, _) {
        final current = widget.current;
        final history = InputSettings.instance.localizeExpression(
          widget.history,
        );
        final isResult = widget.isResult;
        final preview = widget.preview;
        final error = widget.error;
        final isError = current == 'Error';
        final formattedCurrent = isError
            ? strings.error
            : _formatForDisplay(current);
        final copyNumber = isError
            ? null
            : () => ClipboardHelper.copyNumber(context, current);
        final calculation = '$history ${ClipboardHelper.numberText(current)}';
        final copyCalculation = isResult && !isError && history.isNotEmpty
            ? () => ClipboardHelper.copy(context, calculation)
            : null;
        final left = widget.leftOperand;
        final right = widget.rightOperand;
        final operator = widget.binaryOperator;
        final errorHint = switch (error) {
          CalculationError.divideByZero => strings.scientificDivideByZero,
          CalculationError.overflow => strings.scientificOverflow,
          null => null,
        };
        final showPreview = preview != null && !isResult && !isError;

        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onHorizontalDragUpdate: widget.onBackspace == null ? null : _onSwipe,
          onHorizontalDragEnd: widget.onBackspace == null ? null : _onSwipeEnd,
          onHorizontalDragCancel: widget.onBackspace == null
              ? null
              : _onSwipeEnd,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final preferredPanelHeight = compact ? 156.0 : 188.0;
                final panelHeight = constraints.maxHeight.isFinite
                    ? math.min(constraints.maxHeight, preferredPanelHeight)
                    : preferredPanelHeight;
                // Account for top/bottom card padding (8) and 1px border (2).
                final innerHeight = math.max(0.0, panelHeight - 10);
                final textScaler = MediaQuery.textScalerOf(context);
                final previewFontSize = compact ? 15.0 : 18.0;
                final basePreviewHeight = math.max(
                  compact ? 28.0 : 32.0,
                  textScaler.scale(previewFontSize) * 1.4 + 4,
                );
                final historySlotHeight = math.min(48.0, innerHeight * 0.36);
                final previewSlotHeight = math.min(
                  basePreviewHeight,
                  innerHeight * 0.24,
                );
                final mainSlotHeight = math.max(
                  0.0,
                  innerHeight - historySlotHeight - previewSlotHeight,
                );

                final previewed = _confirmed
                    ? formattedCurrent
                    : _withdrawn && preview != null
                    ? _formatForDisplay(preview)
                    : null;
                final previewPlace = previewed == null
                    ? null
                    : (
                        below: (mainSlotHeight + previewSlotHeight) / 2,
                        width: textSize(context, previewed, previewStyle).width,
                        number: textSize(context, previewed, mainStyle),
                        opacity: previewStyle.color!.a,
                      );

                final Widget historySlotChild;
                if (left != null &&
                    operator != null &&
                    widget.onCorrectOperand != null) {
                  historySlotChild = SizedBox(
                    key: ValueKey(('display-operands', _expression)),
                    height: historySlotHeight,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _operand(
                          left,
                          strings.editFirstOperand,
                          historyStyle,
                          historySlotHeight,
                          model,
                        ),
                        SlideToPlace(
                          trigger: isResult,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: AnimatedValueSwitcher(
                                valueKey: operator,
                                alignment: Alignment.center,
                                slideOffset: const Offset(0, 0.16),
                                child: Text(
                                  InputSettings.typesetOperators(operator),
                                  style: historyStyle,
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (right != null)
                          _operand(
                            right,
                            strings.editSecondOperand,
                            historyStyle,
                            historySlotHeight,
                            model,
                          ),
                        if (copyCalculation == null)
                          // End the row where the number below it ends.
                          const SizedBox(width: 8)
                        else ...[
                          Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: _FadeIn(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text('=', style: historyStyle),
                              ),
                            ),
                          ),
                          _FadeIn(
                            child: Transform.translate(
                              // The icon, not its tap area, lines up as well.
                              offset: const Offset(7, 0),
                              child: PressScale(
                                pressedScale: 0.88,
                                child: IconButton(
                                  tooltip: strings.copyCalculation,
                                  color: actionIconColor,
                                  style: IconButton.styleFrom(
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  padding: EdgeInsets.zero,
                                  constraints: BoxConstraints(
                                    minWidth: 48,
                                    minHeight: math.min(
                                      48.0,
                                      historySlotHeight,
                                    ),
                                    maxHeight: historySlotHeight,
                                  ),
                                  onPressed: copyCalculation,
                                  icon: CopyIcon(calculation, size: 18),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                } else if (history.isNotEmpty) {
                  historySlotChild = Semantics(
                    key: const ValueKey('display-history-line'),
                    label: copyCalculation == null
                        ? history
                        : strings.copyCalculation,
                    value: copyCalculation == null ? null : history,
                    button: copyCalculation != null,
                    onTap: copyCalculation,
                    excludeSemantics: true,
                    child: InkWell(
                      excludeFromSemantics: true,
                      borderRadius: BorderRadius.circular(12),
                      onTap: copyCalculation,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: AnimatedSwitcher(
                          duration: transitionDuration,
                          switchInCurve: AppMotion.emphasized,
                          switchOutCurve: AppMotion.exitCurve,
                          transitionBuilder: (child, animation) =>
                              AppMotion.fadeSlideTransition(
                                child,
                                animation,
                                beginOffset: const Offset(0, 0.14),
                              ),
                          child: Align(
                            key: ValueKey(history),
                            alignment: Alignment.centerRight,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerRight,
                              child: Text(
                                InputSettings.instance.formatDisplayExpression(
                                  widget.history,
                                ),
                                style: historyStyle,
                                textAlign: TextAlign.right,
                                maxLines: 1,
                                softWrap: false,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                } else {
                  historySlotChild = const SizedBox.shrink(
                    key: ValueKey('display-history-empty'),
                  );
                }

                final number = NumberHero(
                  text: formattedCurrent,
                  style: mainStyle,
                  child: AnimatedSwitcher(
                    duration: AppMotion.duration(
                      context,
                      Duration(
                        milliseconds: previewed != null
                            ? 260
                            : isResult
                            ? 210
                            : 120,
                      ),
                    ),
                    switchInCurve: previewed != null
                        ? AppMotion.curve
                        : AppMotion.emphasized,
                    switchOutCurve: AppMotion.exitCurve,
                    transitionBuilder: (child, animation) => _NumberTransition(
                      animation: animation,
                      typed: child.key == const ValueKey('input'),
                      preview: previewPlace,
                      child: child,
                    ),
                    layoutBuilder: (currentChild, previousChildren) => Stack(
                      alignment: Alignment.centerRight,
                      children: [...previousChildren, ?currentChild],
                    ),
                    child: Align(
                      key: ValueKey(_number),
                      alignment: Alignment.centerRight,
                      heightFactor: 1,
                      child: AutoSizeText(
                        formattedCurrent,
                        style: mainStyle,
                        maxLines: 1,
                        textAlign: TextAlign.right,
                        minFontSize: 12,
                      ),
                    ),
                  ),
                );

                return Align(
                  alignment: Alignment.bottomCenter,
                  heightFactor: 1,
                  child: SizedBox(
                    height: panelHeight,
                    child: Material(
                      key: const ValueKey('display-panel'),
                      animationDuration: themeDuration,
                      color: model.panelColor,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: model.panelBorderColor),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SizedBox(
                              height: historySlotHeight,
                              child: AnimatedSwitcher(
                                duration: transitionDuration,
                                switchInCurve: AppMotion.emphasized,
                                switchOutCurve: AppMotion.exitCurve,
                                transitionBuilder: (child, animation) =>
                                    AppMotion.fadeSlideTransition(
                                      child,
                                      animation,
                                      beginOffset: const Offset(0, 0.14),
                                    ),
                                layoutBuilder:
                                    (currentChild, previousChildren) => Stack(
                                      alignment: Alignment.centerRight,
                                      children: [
                                        ...previousChildren,
                                        ?currentChild,
                                      ],
                                    ),
                                child: historySlotChild,
                              ),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  if (!isError || widget.onPaste != null) ...[
                                    Builder(
                                      builder: (context) {
                                        final showCopy = !isError;
                                        final showPaste =
                                            widget.onPaste != null;
                                        final buttonCount =
                                            (showCopy ? 1 : 0) +
                                            (showPaste ? 1 : 0);
                                        final maxStackHeight = math.max(
                                          0.0,
                                          mainSlotHeight - 2,
                                        );
                                        final btnHeight = math.max(
                                          0.0,
                                          math.min(
                                            34.0,
                                            buttonCount > 1
                                                ? (maxStackHeight - 1) / 2
                                                : maxStackHeight,
                                          ),
                                        );
                                        final iconSize = math.min(
                                          18.0,
                                          math.max(0.0, btnHeight - 4),
                                        );
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            left: 4,
                                            right: 6,
                                          ),
                                          child: AnimatedContainer(
                                            key: const ValueKey(
                                              'display-clipboard-actions',
                                            ),
                                            duration: themeDuration,
                                            curve: AppMotion.curve,
                                            decoration: BoxDecoration(
                                              color: textColor.withValues(
                                                alpha: model.highContrastEnabled
                                                    ? 0.14
                                                    : 0.055,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: model.highContrastEnabled
                                                  ? Border.all(
                                                      color: model
                                                          .panelBorderColor,
                                                    )
                                                  : null,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                if (showCopy)
                                                  PressScale(
                                                    pressedScale: 0.88,
                                                    child: ExcludeSemantics(
                                                      child: SizedBox(
                                                        width: 36,
                                                        height: btnHeight,
                                                        child: InkWell(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                          onTap: copyNumber,
                                                          child: Center(
                                                            child: CopyIcon(
                                                              ClipboardHelper.numberText(
                                                                current,
                                                              ),
                                                              color:
                                                                  actionIconColor,
                                                              size: iconSize,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                if (showCopy &&
                                                    showPaste &&
                                                    maxStackHeight >= 2)
                                                  Container(
                                                    width: 20,
                                                    height: 1,
                                                    color: model
                                                        .panelBorderColor
                                                        .withValues(
                                                          alpha: 0.55,
                                                        ),
                                                  ),
                                                if (showPaste)
                                                  PressScale(
                                                    pressedScale: 0.88,
                                                    child: SizedBox(
                                                      width: 36,
                                                      height: btnHeight,
                                                      child: IconButton(
                                                        tooltip:
                                                            strings.pasteNumber,
                                                        padding:
                                                            EdgeInsets.zero,
                                                        constraints:
                                                            BoxConstraints.tightFor(
                                                              width: 36,
                                                              height: btnHeight,
                                                            ),
                                                        visualDensity:
                                                            VisualDensity
                                                                .compact,
                                                        onPressed:
                                                            widget.onPaste,
                                                        icon: Icon(
                                                          Icons
                                                              .content_paste_outlined,
                                                          color:
                                                              actionIconColor,
                                                          size: iconSize,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                  Expanded(
                                    child: Semantics(
                                      label: isError
                                          ? strings.error
                                          : strings.copyResult,
                                      value: isError ? null : formattedCurrent,
                                      button: !isError,
                                      onTap: copyNumber,
                                      excludeSemantics: true,
                                      child: InkWell(
                                        excludeFromSemantics: true,
                                        borderRadius: BorderRadius.circular(12),
                                        onTap: copyNumber,
                                        child: ConstrainedBox(
                                          constraints: BoxConstraints(
                                            minHeight: math.min(
                                              48.0,
                                              mainSlotHeight,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                            ),
                                            child: ShakeFeedback(
                                              trigger: _errorShakeCount,
                                              amplitude: 6.5,
                                              child: AnimatedBuilder(
                                                animation: _pull,
                                                builder: (context, child) =>
                                                    Transform.translate(
                                                      offset: Offset(
                                                        _pull.value,
                                                        0,
                                                      ),
                                                      child: child,
                                                    ),
                                                child: number,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: previewSlotHeight,
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(8, 0, 8, 2),
                                child: AnimatedSwitcher(
                                  duration: _withdrawn
                                      ? AppMotion.duration(
                                          context,
                                          const Duration(milliseconds: 260),
                                        )
                                      : transitionDuration,
                                  switchInCurve: _withdrawn
                                      ? AppMotion.curve
                                      : AppMotion.emphasized,
                                  switchOutCurve: AppMotion.exitCurve,
                                  transitionBuilder: (child, animation) {
                                    if (previewed != null &&
                                        child.key == _previewKey) {
                                      // The result takes its place, or is still
                                      // on the way to it.
                                      return _confirmed
                                          ? const SizedBox.shrink()
                                          : FadeTransition(
                                              opacity: animation.drive(
                                                CurveTween(curve: _handover),
                                              ),
                                              child: child,
                                            );
                                    }
                                    return AppMotion.fadeSlideTransition(
                                      child,
                                      animation,
                                      beginOffset: const Offset(0, 0.24),
                                    );
                                  },
                                  layoutBuilder:
                                      (currentChild, previousChildren) => Stack(
                                        alignment: Alignment.centerRight,
                                        children: [
                                          ...previousChildren,
                                          ?currentChild,
                                        ],
                                      ),
                                  child: errorHint != null
                                      ? Semantics(
                                          key: const ValueKey(
                                            'display-error-hint',
                                          ),
                                          liveRegion: true,
                                          child: Align(
                                            alignment: Alignment.centerRight,
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                errorHint,
                                                style: previewStyle.copyWith(
                                                  color: textColor,
                                                ),
                                                maxLines: 1,
                                                softWrap: false,
                                              ),
                                            ),
                                          ),
                                        )
                                      : showPreview
                                      ? Align(
                                          key: _previewKey,
                                          alignment: Alignment.centerRight,
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            alignment: Alignment.centerRight,
                                            child: Text(
                                              '= ${_formatForDisplay(preview)}',
                                              key: const ValueKey(
                                                'display-live-preview',
                                              ),
                                              style: previewStyle,
                                              maxLines: 1,
                                              softWrap: false,
                                            ),
                                          ),
                                        )
                                      : const SizedBox.shrink(
                                          key: ValueKey(
                                            'display-live-preview-empty',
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
                );
              },
            ),
          ),
        );
      },
    );
  }
}

/// Fades in when it is added, once the operands have made room for it.
/// Shows what follows an equation once the equation has made room for it.
class _FadeIn extends StatelessWidget {
  const _FadeIn({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: AppMotion.duration(context, AppMotion.medium),
    curve: const Interval(0.55, 1),
    child: child,
    builder: (_, opacity, child) => Opacity(opacity: opacity, child: child),
  );
}

/// Where the preview of a result is and how it looks, compared to the result.
typedef _PreviewPlace = ({
  double below,
  double width,
  Size number,
  double opacity,
});

/// When a result that turns into the preview gives way to it.
const _handover = Interval(0.99, 1);

/// How a number comes onto the display and goes again.
class _NumberTransition extends StatefulWidget {
  const _NumberTransition({
    required this.animation,
    required this.typed,
    required this.preview,
    required this.child,
  });

  final Animation<double> animation;

  /// What is typed is just there. A result comes up from below.
  final bool typed;

  /// Set while the result and the preview turn into each other.
  final _PreviewPlace? preview;
  final Widget child;

  @override
  State<_NumberTransition> createState() => _NumberTransitionState();
}

class _NumberTransitionState extends State<_NumberTransition> {
  late final _cameWith = widget.preview;
  _PreviewPlace? _leavesWith;

  /// How far the number had come when the next one took its place.
  double? _leftAt;
  bool _leaves = false;

  @override
  void initState() {
    super.initState();
    widget.animation.addStatusListener(_onStatus);
  }

  @override
  void didUpdateWidget(_NumberTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_leftAt == null || _leaves) return;
    _leaves = true;
    _leavesWith = widget.preview;
  }

  @override
  void dispose() {
    widget.animation.removeStatusListener(_onStatus);
    super.dispose();
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.reverse) _leftAt = widget.animation.value;
  }

  /// How far below its place the number starts or ends, at what size and
  /// strength.
  ({double below, double scale, double opacity}) _away(
    _PreviewPlace? preview,
    Size room, {
    required bool leaving,
  }) {
    if (widget.typed) {
      // An operand that is done with joins the expression above.
      return preview == null
          ? (below: 0, scale: 1, opacity: 0)
          : (below: -36, scale: 0.8, opacity: 0);
    }
    if (preview == null) {
      return (below: leaving ? -7 : 14, scale: 0.96, opacity: 0);
    }
    final (:below, :width, :number, :opacity) = preview;
    // The number is smaller where there is less room for it.
    final fitted = [
      1.0,
      room.width / number.width,
      room.height / number.height,
    ].reduce(math.min);
    return (
      below: below,
      scale: width / (number.width * fitted),
      opacity: opacity,
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final room = constraints.biggest;
      final start = _away(_cameWith, room, leaving: false);
      final end = _away(_leavesWith, room, leaving: true);
      return AnimatedBuilder(
        animation: widget.animation,
        child: widget.child,
        builder: (context, child) {
          final value = widget.animation.value;
          final there = _leftAt ?? value;
          final gone = _leftAt == null || there == 0 ? 0.0 : 1 - value / there;
          double now(double start, double inPlace, double end) =>
              ui.lerpDouble(ui.lerpDouble(start, inPlace, there), end, gone)!;
          // Two numbers on top of each other would read as a third one.
          final fade = _leavesWith == null
              ? math.min(1.0, gone * 1.7)
              : _handover.transform(gone);
          return Opacity(
            opacity: now(start.opacity, 1, end.opacity) * (1 - fade),
            child: Transform.translate(
              offset: Offset(0, now(start.below, 0, end.below)),
              child: Transform.scale(
                alignment: Alignment.centerRight,
                scale: now(start.scale, 1, end.scale),
                child: child,
              ),
            ),
          );
        },
      );
    },
  );
}
