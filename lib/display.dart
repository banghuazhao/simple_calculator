import 'dart:async';
import 'dart:math' as math;

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/util/clipboard_helper.dart';
import 'package:simple_calculator/util/input_feedback.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/theme_model.dart';

class Display extends StatelessWidget {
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

  String _formatForDisplay(String s) =>
      InputSettings.instance.formatDisplayNumber(s);

  Widget _operand(
    OperandEdit operand,
    String label,
    TextStyle style,
    double slotHeight,
    ThemeModel model,
  ) {
    final percent =
        operand.position == OperandPosition.right && rightOperandIsPercent;
    final value = '${_formatForDisplay(operand.display)}${percent ? '%' : ''}';
    final ink = style.color ?? model.panelTextColor;
    return Flexible(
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
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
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
          onPressed: () => onCorrectOperand!(operand),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value, maxLines: 1, softWrap: false),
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
    final transitionDuration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 160);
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
        Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: textColor,
          fontSize: compact ? 14 : 16,
        ) ??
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
        final isError = current == 'Error';
        final formattedCurrent = isError
            ? strings.error
            : _formatForDisplay(current);
        final displayKey = isResult
            ? ValueKey('result_$formattedCurrent')
            : const ValueKey('input');
        final copyNumber = isError
            ? null
            : () => ClipboardHelper.copyNumber(context, current);
        final copyCalculation = isResult && !isError && history.isNotEmpty
            ? () => ClipboardHelper.copy(context, '$history $current')
            : null;
        final left = leftOperand;
        final right = rightOperand;
        final operator = binaryOperator;
        final errorHint = switch (error) {
          CalculationError.divideByZero => strings.scientificDivideByZero,
          CalculationError.overflow => strings.scientificOverflow,
          null => null,
        };
        final showPreview = preview != null && !isResult && !isError;

        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onHorizontalDragEnd: onBackspace == null
              ? null
              : (details) {
                  final velocity = details.primaryVelocity ?? 0;
                  if (velocity.abs() >= 150) {
                    unawaited(InputFeedback.lightImpact());
                    onBackspace!();
                  }
                },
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

                return Align(
                  alignment: Alignment.bottomCenter,
                  heightFactor: 1,
                  child: SizedBox(
                    height: panelHeight,
                    child: Material(
                      key: const ValueKey('display-panel'),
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
                              child:
                                  left != null &&
                                      operator != null &&
                                      onCorrectOperand != null
                                  ? Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        _operand(
                                          left,
                                          strings.editFirstOperand,
                                          historyStyle,
                                          historySlotHeight,
                                          model,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                          ),
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Text(
                                              operator,
                                              style: historyStyle,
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
                                        if (copyCalculation != null) ...[
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 6,
                                            ),
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                '=',
                                                style: historyStyle,
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            tooltip: strings.copyCalculation,
                                            color: actionIconColor,
                                            style: IconButton.styleFrom(
                                              tapTargetSize:
                                                  MaterialTapTargetSize
                                                      .shrinkWrap,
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
                                            icon: const Icon(
                                              Icons.copy_outlined,
                                              size: 18,
                                            ),
                                          ),
                                        ],
                                      ],
                                    )
                                  : history.isNotEmpty
                                  ? Semantics(
                                      label: copyCalculation == null
                                          ? history
                                          : strings.copyCalculation,
                                      value: copyCalculation == null
                                          ? null
                                          : history,
                                      button: copyCalculation != null,
                                      onTap: copyCalculation,
                                      excludeSemantics: true,
                                      child: InkWell(
                                        excludeFromSemantics: true,
                                        borderRadius: BorderRadius.circular(12),
                                        onTap: copyCalculation,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                          ),
                                          child: AnimatedSwitcher(
                                            duration: transitionDuration,
                                            child: Align(
                                              key: ValueKey(history),
                                              alignment: Alignment.centerRight,
                                              child: FittedBox(
                                                fit: BoxFit.scaleDown,
                                                alignment:
                                                    Alignment.centerRight,
                                                child: Text(
                                                  history,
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
                                    )
                                  : const SizedBox.shrink(),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  if (!isError || onPaste != null) ...[
                                    Builder(
                                      builder: (context) {
                                        final showCopy = !isError;
                                        final showPaste = onPaste != null;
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
                                          child: DecoratedBox(
                                            key: const ValueKey(
                                              'display-clipboard-actions',
                                            ),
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
                                                  ExcludeSemantics(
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
                                                          child: Icon(
                                                            Icons.copy_outlined,
                                                            color:
                                                                actionIconColor,
                                                            size: iconSize,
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
                                                  SizedBox(
                                                    width: 36,
                                                    height: btnHeight,
                                                    child: IconButton(
                                                      tooltip:
                                                          strings.pasteNumber,
                                                      padding: EdgeInsets.zero,
                                                      constraints:
                                                          BoxConstraints.tightFor(
                                                            width: 36,
                                                            height: btnHeight,
                                                          ),
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                      onPressed: onPaste,
                                                      icon: Icon(
                                                        Icons
                                                            .content_paste_outlined,
                                                        color: actionIconColor,
                                                        size: iconSize,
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
                                            child: AnimatedSwitcher(
                                              duration: transitionDuration,
                                              child: Align(
                                                key: displayKey,
                                                alignment:
                                                    Alignment.centerRight,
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
                                  duration: transitionDuration,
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
                                          key: const ValueKey(
                                            'display-live-preview-visible',
                                          ),
                                          alignment: Alignment.centerRight,
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            alignment: Alignment.centerRight,
                                            child: Text(
                                              '= ${_formatForDisplay(preview!)}',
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
