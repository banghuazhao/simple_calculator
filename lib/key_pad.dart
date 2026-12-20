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
      padding: const EdgeInsets.symmetric(horizontal: 20),
      // Fit the entire grid in the space left by safe areas and other panes.
      child: AspectRatio(
        aspectRatio: 4 / 5,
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
    );
  }
}
