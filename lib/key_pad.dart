import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/processor.dart';

class KeyPad extends StatelessWidget {
  const KeyPad({
    super.key,
    this.activeOperator,
    this.clearShowsAllClear = false,
    this.canClearEntry = false,
  });

  /// The space beside the keys.
  static const margin = 20.0;

  /// Keys are square where there is room for that. On shorter screens they get
  /// up to a quarter wider than tall, so that the keypad still ends where the
  /// display above it ends.
  static Size sizeWithin(double maxWidth, double maxHeight) {
    final height = math.min(maxWidth * 5 / 4, maxHeight);
    return Size(math.min(maxWidth, height * 4 / 5 * 1.25), height);
  }

  final String? activeOperator;
  final bool clearShowsAllClear;
  final bool canClearEntry;

  Widget _row(List<CalculatorKey> keys) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [for (final key in keys) Expanded(child: key)],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: margin),
      // Fit the entire grid in the space left by safe areas and other panes.
      child: LayoutBuilder(
        builder: (_, constraints) => SizedBox.fromSize(
          size: sizeWithin(constraints.maxWidth, constraints.maxHeight),
          child: Column(
            children: [
              _row([
                CalculatorKey(
                  symbol: Keys.clear,
                  labelOverride: clearShowsAllClear ? 'AC' : null,
                  semanticsLabelOverride: clearShowsAllClear
                      ? strings.allClear
                      : canClearEntry
                      ? strings.clearEntry
                      : null,
                  onTapOverride: canClearEntry ? Processor.clearEntry : null,
                  onLongPress: Processor.clearAll,
                ),
                const CalculatorKey(symbol: Keys.sign),
                const CalculatorKey(symbol: Keys.percent),
                CalculatorKey(
                  symbol: Keys.divide,
                  isActive: activeOperator == Keys.divide.value,
                ),
              ]),
              _row([
                const CalculatorKey(symbol: Keys.seven),
                const CalculatorKey(symbol: Keys.eight),
                const CalculatorKey(symbol: Keys.nine),
                CalculatorKey(
                  symbol: Keys.multiply,
                  isActive: activeOperator == Keys.multiply.value,
                ),
              ]),
              _row([
                const CalculatorKey(symbol: Keys.four),
                const CalculatorKey(symbol: Keys.five),
                const CalculatorKey(symbol: Keys.six),
                CalculatorKey(
                  symbol: Keys.subtract,
                  isActive: activeOperator == Keys.subtract.value,
                ),
              ]),
              _row([
                const CalculatorKey(symbol: Keys.one),
                const CalculatorKey(symbol: Keys.two),
                const CalculatorKey(symbol: Keys.three),
                CalculatorKey(
                  symbol: Keys.add,
                  isActive: activeOperator == Keys.add.value,
                ),
              ]),
              _row(const [
                CalculatorKey(symbol: Keys.zero),
                CalculatorKey(symbol: Keys.decimal),
                CalculatorKey(symbol: Keys.back),
                CalculatorKey(symbol: Keys.equals),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}
