import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/key_controller.dart';
import 'package:simple_calculator/key_symbol.dart';
import 'package:simple_calculator/processor.dart';

void main() {
  late CalcState state;
  late StreamSubscription<CalcState> subscription;

  Future<void> flushStates() => Future<void>.delayed(Duration.zero);

  Future<void> press(List<KeySymbol> symbols) async {
    for (final symbol in symbols) {
      Processor.process(KeyEvent(CalculatorKey(symbol: symbol)));
    }
    await flushStates();
  }

  Future<void> undo() async {
    Processor.undo();
    await flushStates();
  }

  setUp(() async {
    subscription = Processor.listen((value) => state = value);
    Processor.refresh();
    await flushStates();
    expect(state.current, '0');
    expect(Processor.canUndo, isFalse);
  });

  tearDown(() async {
    // Each case stays below the 30-entry undo limit, so draining the stack
    // restores the original zero without exposing a production reset API.
    while (Processor.canUndo) {
      Processor.undo();
    }
    Processor.clearHistory();
    await flushStates();
    await subscription.cancel();
  });

  test('a sign can precede digits on either side of an operator', () async {
    await press([Keys.sign, Keys.decimal, Keys.five]);
    expect(state.current, '-0.5');
    await press([Keys.sign]);
    expect(state.current, '0.5');

    await press([Keys.add, Keys.sign, Keys.back]);
    expect(state.history, '0.5 +');
    expect(state.rightOperand, isNull);
    await press([Keys.sign, Keys.three]);
    expect(state.current, '-3');
    expect(state.preview, '-2.5');
    await press([Keys.equals]);
    expect(state.current, '-2.5');
  });

  test('a pending sign does not commit a zero operand', () async {
    await press([Keys.eight, Keys.divide, Keys.sign]);
    expect(state.current, '-0');
    expect(state.preview, isNull);
    await press([Keys.sign, Keys.multiply, Keys.sign, Keys.decimal, Keys.five]);
    expect(state.preview, '-4');
    expect(Processor.historyLog, isEmpty);
    await press([Keys.equals]);
    expect(Processor.historyLog.single.equation, '8 × -0.5 =');
  });

  test(
    'backspacing the last negative digit allows percent and further input',
    () async {
      await press([Keys.one, Keys.sign, Keys.back]);
      expect(state.current, '0');

      await press([Keys.percent, Keys.two, Keys.add, Keys.three, Keys.equals]);
      expect(state.current, '5');
      expect(state.isResult, isTrue);
    },
  );

  test(
    'backspacing a negative second operand permits replacement and percent',
    () async {
      await press([
        Keys.four,
        Keys.add,
        Keys.one,
        Keys.sign,
        Keys.back,
        Keys.percent,
      ]);
      // As with deleting a positive second operand, percent now applies to A.
      expect(state.current, '0.04');

      await press([Keys.two, Keys.equals]);
      expect(state.current, '2.04');
    },
  );

  for (final example in <(KeySymbol, String)>[
    (Keys.add, '11'),
    (Keys.subtract, '5'),
    (Keys.multiply, '24'),
    (Keys.divide, '2.66666666666667'),
  ]) {
    test(
      'basic ${example.$1.value} arithmetic and history remain correct',
      () async {
        await press([Keys.eight, example.$1, Keys.three, Keys.equals]);

        expect(state.current, example.$2);
        expect(state.history, '8 ${example.$1.value} 3 =');
        expect(state.isResult, isTrue);
        expect(Processor.historyLog.single.result, example.$2);
      },
    );
  }

  for (final example in <(KeySymbol, String)>[
    (Keys.add, '220'),
    (Keys.subtract, '180'),
    (Keys.multiply, '20'),
    (Keys.divide, '2000'),
  ]) {
    test(
      'percent respects ${example.$1.value} and remains in history',
      () async {
        await press([
          Keys.two,
          Keys.zero,
          Keys.zero,
          example.$1,
          Keys.one,
          Keys.zero,
          Keys.percent,
        ]);
        final expression = '200 ${example.$1.value} 10%';
        expect(state.history, expression);

        await press([Keys.equals]);
        expect(state.current, example.$2);
        expect(state.history, '$expression =');
        expect(Processor.historyLog.single.expression, expression);

        await undo();
        expect(state.history, expression);
        await undo();
        expect(state.history, '200 ${example.$1.value}');
        expect(state.current, '10');
      },
    );
  }

  test('chaining a contextual percentage uses the adjusted result', () async {
    await press([
      Keys.two,
      Keys.zero,
      Keys.zero,
      Keys.add,
      Keys.one,
      Keys.zero,
      Keys.percent,
      Keys.multiply,
    ]);
    expect(state.history, '220 ×');
    expect(Processor.historyLog.single.equation, '200 + 10% =');

    await press([Keys.two, Keys.equals]);
    expect(state.current, '440');
  });

  test('chaining and recalling a result retain its precision', () async {
    await press([Keys.one, Keys.divide, Keys.three, Keys.multiply]);
    expect(state.current, '0.333333333333333');
    final fraction = Processor.historyLog.single;
    expect(fraction.preciseResult, (1 / 3).toString());

    await press([Keys.three, Keys.equals]);
    expect(state.current, '1');
    final multiplication = Processor.historyLog.first;
    expect(multiplication.expression, '${1 / 3} × 3');
    expect(Processor.rerunHistory(multiplication.expression), isTrue);
    await flushStates();
    expect(state.current, '1');
    expect(Processor.historyLog, hasLength(3));

    Processor.setFromHistory(
      fraction.result,
      preciseResult: fraction.preciseResult,
    );
    await press([Keys.multiply, Keys.three, Keys.equals]);
    expect(state.current, '1');
  });

  test('decimal chains and history reruns carry no hidden residue', () async {
    await press([Keys.decimal, Keys.one, Keys.add, Keys.decimal, Keys.two]);
    expect(state.preview, '0.3');
    await press([Keys.subtract, Keys.decimal, Keys.three]);
    expect(state.preview, '0');
    final sum = Processor.historyLog.single;
    expect(sum.preciseResult, '0.3');
    await press([Keys.equals]);
    expect(Processor.currentNumericValue, 0);

    expect(Processor.rerunHistory(sum.expression), isTrue);
    expect(Processor.currentNumericValue, 0.3);
    await press([
      Keys.subtract,
      Keys.decimal,
      Keys.two,
      Keys.subtract,
      Keys.decimal,
      Keys.one,
      Keys.equals,
    ]);
    expect(state.current, '0');
    expect(Processor.rerunHistory('2(0.1 + 0.2) - 0.6'), isTrue);
    expect(Processor.currentNumericValue, 0);
    expect(Processor.rerunHistory('2 ÷ (0.1 + 0.2 - 0.3)'), isFalse);
  });

  test(
    'percentages and decimal factors can be used in further calculations',
    () async {
      await press([Keys.two, Keys.add, Keys.seven, Keys.percent, Keys.equals]);
      expect(Processor.currentNumericValue, 2.14);
      expect(Processor.rerunHistory('0.1 + 20%'), isTrue);
      expect(Processor.currentNumericValue, 0.12);
      await press([Keys.divide, Keys.decimal, Keys.one, Keys.equals]);
      expect(Processor.currentNumericValue, 1.2);
      await press([Keys.multiply, Keys.decimal, Keys.three, Keys.equals]);
      expect(Processor.currentNumericValue, 0.36);
    },
  );

  test('small differences and full-precision operands are retained', () async {
    expect(Processor.rerunHistory('1.00000000000001 - 1'), isTrue);
    expect(Processor.currentNumericValue, 1e-14);
    expect(Processor.rerunHistory('1e-200 ÷ 2'), isTrue);
    expect(Processor.currentNumericValue, 5e-201);
    await press([
      Keys.one,
      Keys.divide,
      Keys.three,
      Keys.multiply,
      Keys.three,
      Keys.subtract,
      Keys.one,
      Keys.equals,
    ]);
    expect(state.current, '0');
  });

  test('the largest finite pasted value remains usable', () async {
    final maximum = double.maxFinite.toString();
    expect(Processor.parsePastedNumber(maximum), maximum);
    expect(Processor.paste(maximum), isTrue);
    await press([Keys.subtract]);
    expect(state.current, maximum);

    expect(Processor.paste(maximum), isTrue);
    await press([Keys.equals]);
    expect(state.current, '0');
  });

  test(
    'accepted keys publish one finalized state and no-ops publish none',
    () async {
      final changes = <CalcState>[];
      final listener = Processor.listen(changes.add);
      addTearDown(listener.cancel);

      await press([Keys.one, Keys.decimal, Keys.decimal, Keys.add, Keys.two]);
      expect(changes, hasLength(4));
      expect(changes.every((state) => state.canUndo), isTrue);

      changes.clear();
      await press([Keys.multiply]);
      expect(changes, hasLength(1));
      expect(changes.single.history, '3 ×');
      expect(changes.single.isResult, isFalse);

      changes.clear();
      await press([Keys.two, Keys.equals, Keys.equals]);
      expect(changes, hasLength(2));
      expect(changes.last.current, '6');
      expect(changes.last.isResult, isTrue);
    },
  );

  test('decimal input ignores duplicate decimal points', () async {
    await press([
      Keys.one,
      Keys.decimal,
      Keys.decimal,
      Keys.five,
      Keys.add,
      Keys.two,
      Keys.decimal,
      Keys.two,
      Keys.five,
      Keys.equals,
    ]);
    expect(state.current, '3.75');
    expect(state.history, '1.5 + 2.25 =');
  });

  test(
    'division by zero shows an error and accepts a fresh calculation',
    () async {
      await press([Keys.one, Keys.divide, Keys.zero, Keys.equals]);
      expect(state.current, 'Error');
      expect(state.history, isEmpty);
      expect(Processor.historyLog, isEmpty);

      await press([Keys.two, Keys.add, Keys.three, Keys.equals]);
      expect(state.current, '5');
      expect(Processor.historyLog.single.result, '5');
    },
  );

  test('backspace lets the user replace a zero divisor after =', () async {
    await press([Keys.eight, Keys.divide, Keys.zero, Keys.equals]);
    expect(state.current, 'Error');
    await press([Keys.back]);
    expect(state.history, '8 ÷');
    expect(state.isResult, isFalse);
    await press([Keys.two, Keys.equals]);
    expect(state.current, '4');
    expect(Processor.historyLog.single.equation, '8 ÷ 2 =');
  });

  test(
    'changing operators skips a cleared entry but uses typed zero',
    () async {
      await press([Keys.eight, Keys.multiply, Keys.four]);
      expect(state.preview, '32');
      Processor.clearEntry();
      await flushStates();
      expect(state.current, '0');
      expect(state.preview, isNull);
      await press([Keys.add]);
      expect(state.history, '8 +');
      expect(Processor.historyLog, isEmpty);

      await press([Keys.multiply, Keys.zero, Keys.add]);
      expect(state.history, '0 +');
      expect(Processor.historyLog.single.equation, '8 × 0 =');
    },
  );

  test(
    'the history sidebar skips keystrokes that do not change the log',
    () async {
      var updates = 0;
      final listener = Processor.historyChanges.listen((_) => updates++);
      addTearDown(listener.cancel);
      await press([Keys.one, Keys.add, Keys.two, Keys.back, Keys.three]);
      expect(updates, 0);
      await press([Keys.equals]);
      expect(updates, 1);
      await undo();
      expect(updates, 1);
      Processor.clearHistory();
      await flushStates();
      expect(updates, 2);
    },
  );

  test('a tool result fills the pending operand in one undo step', () async {
    await press([Keys.eight, Keys.multiply]);
    Processor.useResult(2.5);
    await flushStates();
    expect(state.current, '2.5');
    expect(state.preview, '20');
    await undo();
    expect(state.history, '8 ×');
    expect(state.rightOperand, isNull);
    expect(Processor.historyLog, isEmpty);
  });

  test(
    'undo is safe when empty and restores each input and result step',
    () async {
      await undo();
      expect(state.current, '0');
      expect(Processor.canUndo, isFalse);

      await press([Keys.one, Keys.two, Keys.add, Keys.three, Keys.equals]);
      expect(state.current, '15');
      expect(Processor.canUndo, isTrue);

      await undo();
      expect(state.current, '3');
      expect(state.history, '12 +');
      expect(state.isResult, isFalse);
      await undo();
      expect(state.current, '12');
      expect(state.history, '12 +');
      await undo();
      expect(state.current, '12');
      expect(state.history, isEmpty);
      await undo();
      expect(state.current, '1');
      await undo();
      expect(state.current, '0');
      expect(Processor.canUndo, isFalse);
      await undo();
      expect(state.current, '0');
      // Undo changes calculator input; completed history remains available.
      expect(Processor.historyLog.single.result, '15');
    },
  );

  test('undo after clear restores the complete result and equation', () async {
    await press([Keys.eight, Keys.add, Keys.two, Keys.equals, Keys.clear]);
    expect(state.current, '0');
    expect(state.history, isEmpty);

    await undo();
    expect(state.current, '10');
    expect(state.history, '8 + 2 =');
    expect(state.isResult, isTrue);
  });

  test(
    'history recall is undoable without adding another history entry',
    () async {
      await press([Keys.one, Keys.add, Keys.two, Keys.equals]);
      final entry = Processor.historyLog.single;
      await press([Keys.clear, Keys.seven]);

      Processor.setFromHistory(entry.result);
      await flushStates();
      expect(state.current, '3');
      expect(state.history, isEmpty);
      expect(state.isResult, isFalse);
      expect(Processor.historyLog, hasLength(1));

      await undo();
      expect(state.current, '7');
      expect(state.history, isEmpty);
    },
  );

  test(
    'deleting and clearing history preserves the displayed calculation',
    () async {
      await press([Keys.one, Keys.add, Keys.two, Keys.equals, Keys.clear]);
      await press([Keys.four, Keys.multiply, Keys.five, Keys.equals]);
      final entries = Processor.historyLog;
      expect(entries.map((entry) => entry.result), ['20', '3']);

      Processor.removeHistoryEntry(entries.first.id);
      expect(Processor.historyLog.single.result, '3');
      expect(state.current, '20');
      Processor.clearHistory();
      expect(Processor.historyLog, isEmpty);
      expect(state.current, '20');
    },
  );

  test('formatting preserves scientific notation exponent zeros', () async {
    await press([Keys.nine, Keys.divide, Keys.eight, Keys.equals]);
    await press(List.filled(5, Keys.percent));

    expect(double.parse(state.current), closeTo(1.125e-10, 1e-25));
    expect(state.current, endsWith('e-10'));
  });

  test(
    'backspacing scientific notation never leaves a partial exponent',
    () async {
      Processor.setFromHistory('1.125e-10');
      await flushStates();

      await press([Keys.back]);
      expect(state.current, '1.125e-1');
      await press([Keys.back]);
      expect(state.current, '1.125');
      await press([Keys.percent]);
      expect(state.current, '0.01125');
    },
  );
}
