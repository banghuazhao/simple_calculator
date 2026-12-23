import 'dart:convert';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/history_expression.dart';
import 'package:simple_calculator/key_controller.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/util/backup_manager.dart';
import 'package:simple_calculator/util/calculator_draft_storage.dart';
import 'package:simple_calculator/util/history_storage.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/storage_manager.dart';
import 'package:simple_calculator/util/theme_model.dart';

const _symbols = {
  '0': Keys.zero,
  '1': Keys.one,
  '2': Keys.two,
  '3': Keys.three,
  '4': Keys.four,
  '5': Keys.five,
  '6': Keys.six,
  '7': Keys.seven,
  '8': Keys.eight,
  '9': Keys.nine,
  '.': Keys.decimal,
  '+': Keys.add,
  '-': Keys.subtract,
  '×': Keys.multiply,
  '÷': Keys.divide,
  '%': Keys.percent,
  '±': Keys.sign,
  '<': Keys.back,
  'C': Keys.clear,
  '=': Keys.equals,
};

/// Presses one key per character, for example `12+8=`.
void _press(String keys) {
  for (final key in keys.split('')) {
    Processor.process(KeyEvent(CalculatorKey(symbol: _symbols[key]!)));
  }
}

List<(String, String)> _rows() => [
  for (final entry in Processor.historyLog) (entry.equation, entry.result),
];

Future<void> _restart() async {
  await CalculatorDraftStorage.instance.flush();
  await HistoryStorage.instance.flush();
  Processor.restoreHistory();
  Processor.restoreDraft();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await CalculatorDraftStorage.instance.flush();
    await HistoryStorage.instance.flush();
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    InputSettings.instance.load();
    Processor.restoreHistory();
    Processor.restoreDraft();
  });

  test('a running total is one entry, updated in place', () {
    _press('12+8+');
    expect(_rows(), [('12 + 8 =', '20')]);
    final id = Processor.historyLog.single.id;
    _press('30+');
    expect(_rows(), [('12 + 8 + 30 =', '50')]);
    _press('50=');
    expect(_rows(), [('12 + 8 + 30 + 50 =', '100')]);
    expect(Processor.historyLog.single.id, id);
    // The calculator itself keeps showing the latest step.
    expect(Processor.state.current, '100');
    expect(Processor.state.history, '50 + 50 =');
  });

  test('sums are grouped before × and ÷ to match the result', () {
    _press('1280+360×25=');
    expect(_rows().first, ('(1280 + 360) × 25 =', '41000'));
    _press('C1+2×3+4÷2=');
    expect(_rows().first, ('((1 + 2) × 3 + 4) ÷ 2 =', '6.5'));
    _press('C8×5÷2+1-3=');
    expect(_rows().first, ('8 × 5 ÷ 2 + 1 - 3 =', '18'));
    _press('C5±-3±×2=');
    expect(_rows().first, ('(-5 - -3) × 2 =', '-4'));
    expect(Processor.historyLog, hasLength(4));
  });

  test('percentages can be part of a longer calculation', () {
    _press('100+50+10%=');
    expect(_rows().first, ('100 + 50 + 10% =', '165'));
    _press('C200+10%-20=');
    expect(_rows().first, ('200 + 10% - 20 =', '200'));
    _press('C100+50×10%=');
    expect(_rows().first, ('(100 + 50) × 10% =', '15'));
    for (final (expression, value) in [
      ('100 + 50 + 10%', 165.0),
      ('200 + 10% - 20', 200.0),
      ('(100 + 50) × 10%', 15.0),
      ('100 + 5 × 10%', 100.5),
    ]) {
      expect(Processor.rerunHistory(expression), isTrue);
      expect(Processor.currentNumericValue, value, reason: expression);
    }
    for (final invalid in ['10% + 5', '5 + 10%%', '5 + %', '(5 + 1)%']) {
      expect(Processor.rerunHistory(invalid), isFalse, reason: invalid);
    }
  });

  test('continuing after "=" starts a new entry', () {
    _press('2+3=×4+1=');
    expect(_rows(), [('5 × 4 + 1 =', '21'), ('2 + 3 =', '5')]);
    InputSettings.instance.setRepeatEqualsEnabled(true);
    _press('C2+3+4==');
    expect(_rows().take(2), [('9 + 4 =', '13'), ('2 + 3 + 4 =', '9')]);
  });

  test('undo in the middle corrects the entry instead of adding one', () {
    _press('12+8+300+');
    expect(_rows(), [('12 + 8 + 300 =', '320')]);
    Processor.undo();
    _press('<=');
    expect(_rows(), [('12 + 8 + 30 =', '50')]);

    // A finished calculation is kept, as before.
    Processor.undo();
    _press('0=');
    expect(_rows(), [
      ('12 + 8 + 300 =', '320'),
      ('12 + 8 + 30 =', '50'),
    ]);
  });

  test('redo keeps the calculation and its entry together', () {
    _press('2+3+4+');
    for (var i = 0; i < 2; i++) {
      Processor.undo();
    }
    Processor.redo();
    Processor.redo();
    _press('5=');
    expect(_rows(), [('2 + 3 + 4 + 5 =', '14')]);
  });

  test('correcting an operand never rewrites a finished calculation', () {
    _press('2+3+4=');
    expect(
      Processor.correctOperand(Processor.state.rightOperand!, '10'),
      OperandCorrection.applied,
    );
    _press('=');
    expect(_rows(), [('2 + 3 + 10 =', '15'), ('2 + 3 + 4 =', '9')]);

    // A new left operand no longer comes from the earlier steps.
    expect(
      Processor.correctOperand(Processor.state.leftOperand!, '7'),
      OperandCorrection.applied,
    );
    _press('=');
    expect(_rows().first, ('7 + 10 =', '17'));
    expect(Processor.historyLog, hasLength(3));
  });

  test('changing the running result starts a new calculation', () {
    for (final (keys, expected) in [
      ('2+3+<6×2=', ('56 × 2 =', '112')),
      ('2+3+<±×2=', ('-5 × 2 =', '-10')),
      ('2+3+<%×2=', ('0.05 × 2 =', '0.1')),
      ('2+3+%×2=', ('0.05 × 2 =', '0.1')),
      ('12+3+<<×2=', ('1 × 2 =', '2')),
    ]) {
      _press('C');
      Processor.clearHistory();
      _press(keys);
      expect(_rows(), hasLength(2), reason: keys);
      expect(_rows().first, expected, reason: keys);
    }
    // Replacing only the operator still continues it.
    _press('C');
    Processor.clearHistory();
    _press('2+3+<×4=');
    expect(_rows(), [('(2 + 3) × 4 =', '20')]);
  });

  test('an error can be corrected without losing the earlier steps', () {
    _press('5+3÷0=');
    expect(Processor.state.error, CalculationError.divideByZero);
    expect(_rows(), [('5 + 3 =', '8')]);
    _press('<2=');
    expect(_rows(), [('(5 + 3) ÷ 2 =', '4')]);
  });

  test('pinned, named and deleted entries are left alone', () {
    _press('2+3+');
    Processor.setHistoryPinned(Processor.historyLog.single.id, true);
    _press('4+');
    expect(_rows(), [('2 + 3 =', '5'), ('2 + 3 + 4 =', '9')]);

    Processor.renameHistoryEntry(Processor.historyLog.last.id, 'Lunch');
    _press('5+');
    expect(_rows(), [
      ('2 + 3 =', '5'),
      ('2 + 3 + 4 + 5 =', '14'),
      ('2 + 3 + 4 =', '9'),
    ]);

    final deletion = Processor.removeHistoryEntry(Processor.historyLog[1].id)!;
    _press('6=');
    expect(Processor.restoreHistoryEntry(deletion), isTrue);
    expect(_rows().toSet(), {
      ('2 + 3 =', '5'),
      ('2 + 3 + 4 =', '9'),
      ('2 + 3 + 4 + 5 =', '14'),
      ('2 + 3 + 4 + 5 + 6 =', '20'),
    });
  });

  test('a calculation continues in the same entry after a restart', () async {
    _press('1÷3×');
    final id = Processor.historyLog.single.id;
    await _restart();
    _press('3+');
    expect(_rows(), [('1 ÷ 3 × 3 =', '1')]);
    expect(Processor.historyLog.single.id, id);
    await _restart();
    _press('4=');
    expect(_rows(), [('1 ÷ 3 × 3 + 4 =', '5')]);

    // Once finished, it stays finished.
    await _restart();
    expect(
      Processor.correctOperand(Processor.state.rightOperand!, '9'),
      OperandCorrection.applied,
    );
    _press('=');
    expect(_rows(), [('1 ÷ 3 × 3 + 9 =', '10'), ('1 ÷ 3 × 3 + 4 =', '5')]);
  });

  test('a damaged chain never costs the saved calculation', () async {
    _press('2+3+4');
    await CalculatorDraftStorage.instance.flush();
    final preferences = StorageManager.sharedPreferences!;
    final saved =
        jsonDecode(
              preferences.getString(CalculatorDraftStorage.preferencesKey)!,
            )
            as Map<String, Object?>;
    expect(saved['chain'], isA<Map>());
    for (final chain in <Object?>[
      null,
      'text',
      {'text': '2 + 3', 'raw': '2 + 3'},
      {'text': '2 + 3', 'raw': '2 + 4', 'entry': 0},
      {'text': '2 +', 'raw': '2 + 3', 'entry': 0},
      {'text': '2 + 3', 'raw': '2 + 3', 'entry': -1},
    ]) {
      await preferences.setString(
        CalculatorDraftStorage.preferencesKey,
        jsonEncode({...saved, 'chain': chain}),
      );
      Processor.restoreHistory();
      Processor.restoreDraft();
      expect(Processor.state.current, '4', reason: '$chain');
      _press('=');
      expect(_rows().first, ('5 + 4 =', '9'), reason: '$chain');
      Processor.removeHistoryEntry(Processor.historyLog.first.id);
      await HistoryStorage.instance.flush();
    }
  });

  test('importing a backup mid-calculation keeps every imported entry', () async {
    _press('2+3+');
    final backup = {
      'app': BackupManager.appIdentifier,
      'version': BackupManager.currentVersion,
      'history': [
        {
          'id': Processor.historyLog.single.id,
          'equation': '2 + 3 =',
          'result': '5',
        },
      ],
    };
    expect(
      await BackupManager.importJson(jsonEncode(backup), ThemeModel()),
      isTrue,
    );
    _press('4=');
    expect(_rows(), [('2 + 3 + 4 =', '9'), ('2 + 3 =', '5')]);
  });

  test('very long calculations continue from their running total', () async {
    _press('1000000');
    for (var i = 0; i < 80; i++) {
      _press('+1000000');
    }
    _press('=');
    expect(Processor.state.current, '81000000');
    expect(Processor.historyLog.length, inInclusiveRange(2, 3));
    for (var i = 0; i < 40; i++) {
      _press('+1×2');
    }
    _press('=');
    for (final entry in Processor.historyLog) {
      expect(
        HistoryExpression.evaluate(entry.expression),
        double.parse(entry.preciseResult),
      );
    }
    final rows = _rows();
    await _restart();
    expect(_rows(), rows);
  });

  test('a full history of the longest calculations is stored whole', () async {
    String longest(String number) {
      var expression = number;
      while (true) {
        final next = '$expression ÷ $number';
        if (next.length > HistoryExpression.maxLength) return expression;
        expression = next;
      }
    }

    final entries = [
      for (var i = 0; i < HistoryStorage.maxEntries; i++)
        StoredCalculation(
          id: HistoryStorage.maxId - i,
          equation: '${longest('1.23456789012345')} =',
          result: '-1.23456789012345e-100',
          rawResult: '-1.2345678901234567e-100',
          rawExpression: longest('1.2345678901234567'),
          name: '"' * HistoryStorage.maxNameLength,
          timestampMs: 1766448000000,
        ),
    ];
    await HistoryStorage.instance.save(entries);
    expect(HistoryStorage.instance.load(), hasLength(entries.length));
  });

  test('every entry evaluates to its own result for random input', () {
    final random = Random(20261223);
    const keys = '01234567890123456789..++--××÷÷+-×%±<C==';
    for (var round = 0; round < 60; round++) {
      _press('C');
      Processor.clearHistory();
      final typed = StringBuffer();
      for (var i = 0; i < 80; i++) {
        final key = keys[random.nextInt(keys.length)];
        typed.write(key);
        _press(key);
        if (random.nextInt(25) == 0) Processor.undo();
        if (random.nextInt(60) == 0) Processor.redo();
      }
      for (final entry in Processor.historyLog) {
        expect(
          HistoryExpression.evaluate(entry.expression),
          double.parse(entry.preciseResult),
          reason: '${entry.expression} after $typed',
        );
        expect(
          () => HistoryExpression.evaluate(
            HistoryExpression.fromEquation(entry.equation),
          ),
          returnsNormally,
          reason: '${entry.equation} after $typed',
        );
      }
    }
  });
}
