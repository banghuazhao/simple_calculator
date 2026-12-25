import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/everyday_calculations.dart';
import 'package:simple_calculator/main.dart';
import 'package:simple_calculator/premium/formulas_page.dart';
import 'package:simple_calculator/premium/scientific_graph_page.dart';
import 'package:simple_calculator/premium/scientific_history.dart';
import 'package:simple_calculator/premium/scientific_page.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/util/history_storage.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/storage_manager.dart';

import 'support/tool_harness.dart';

/// Loads the calculator from the (empty) stored state.
void resetCalculator() {
  Processor.restoreHistory();
  Processor.restoreDraft();
}

void main() {
  final settings = InputSettings.instance;
  final copied = <String>[];

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      InputSettings.commaDecimalKey: true,
    });
    await StorageManager.init();
    settings.load();
    resetCalculator();
    copied.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            copied.add((call.arguments as Map)['text'] as String);
          }
          return null;
        });
  });

  tearDown(() async {
    await settings.pendingWrites;
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    settings.load(deviceLocale: const Locale('en', 'US'));
    resetCalculator();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  test('the region decides the separator until the user chooses', () async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    bool comma(String language, [String? country]) {
      settings.load(deviceLocale: Locale(language, country));
      return settings.commaDecimalEnabled;
    }

    for (final (language, country) in [
      ('de', 'DE'), ('de', 'AT'), ('de', null), ('en', 'DE'), //
      ('fr', 'FR'), ('fr', 'CA'), ('es', 'ES'), ('es', 'AR'), ('pt', 'BR'),
      ('pt', 'PT'), ('it', 'IT'), ('nl', 'NL'), ('en', 'ZA'),
    ]) {
      expect(comma(language, country), isTrue, reason: '$language-$country');
    }
    for (final (language, country) in [
      ('en', 'US'), ('en', 'GB'), ('en', null), ('de', 'CH'), //
      ('es', 'MX'), ('es', 'US'), ('zh', 'CN'), ('zh', 'HK'), ('zh', 'DE'),
      ('ja', 'JP'), ('ko', 'KR'), ('xx', 'XX'),
    ]) {
      expect(comma(language, country), isFalse, reason: '$language-$country');
    }

    settings.setCommaDecimalEnabled(true);
    await settings.pendingWrites;
    expect(comma('en', 'US'), isTrue);
    settings.setCommaDecimalEnabled(false);
    await settings.pendingWrites;
    expect(comma('de', 'DE'), isFalse);
  });

  test('typed numbers follow the chosen separator', () {
    const comma = {
      '12,50': 12.5, ',5': .5, '12,': 12, '-0,125': -.125, //
      '1.234,56': 1234.56, '1.234': 1234, '1.234.567': 1234567,
      '1.5': 1.5, '0.125': .125, '1,234.5': 1234.5, '1,5e3': 1500,
      '−3,2': -3.2, '+7,25': 7.25,
    };
    const dot = {
      '12.50': 12.5, '.5': .5, '1,234.5': 1234.5, '1,234': 1234, //
      '1,234,567': 1234567, '1.234': 1.234,
    };
    comma.forEach((text, value) {
      expect(Processor.parseNumericInput(text), value, reason: text);
      if (value >= 0) {
        final parsed = EverydayNumber.parse(text)!;
        expect(
          parsed.numerator / parsed.denominator,
          value,
          reason: 'exact $text',
        );
      }
    });
    for (final text in ['1,2,3', '12.34.5', '1.23,4', 'abc', ',', '']) {
      expect(Processor.parseNumericInput(text), isNull, reason: text);
      expect(EverydayNumber.parse(text), isNull, reason: text);
    }

    settings.setCommaDecimalEnabled(false);
    dot.forEach((text, value) {
      expect(Processor.parseNumericInput(text), value, reason: text);
      final parsed = EverydayNumber.parse(text)!;
      expect(parsed.numerator / parsed.denominator, value, reason: text);
    });
    for (final text in ['12,50', '0,125', '12,34', '1,23.4']) {
      expect(Processor.parseNumericInput(text), isNull, reason: text);
      expect(EverydayNumber.parse(text), isNull, reason: text);
    }
  });

  test('unit factors stay exact whatever the separator', () {
    final factor = EverydayNumber.fromDouble(0.45359237);
    expect(factor.numerator, BigInt.from(45359237));
    expect(factor.denominator, BigInt.from(100000000));
  });

  test('expressions round-trip between their typed and stored forms', () {
    const stored = 'nCr(5,2)+1.5';
    expect(settings.localizeExpression(stored), 'nCr(5;2)+1,5');
    expect(settings.canonicalExpression('nCr(5;2)+1,5'), stored);
    expect(settings.canonicalExpression('2.5'), '2.5');
    expect(
      Processor.normalizeTypedExpression('1.234,5 × (2 + ,5) - 10%'),
      '1234.5 × (2 + .5) - 10%',
    );
  });

  void useWindow(WidgetTester tester, Size size) {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size;
    addTearDown(tester.view.reset);
  }

  testWidgets('a bill typed with a comma splits the right amount', (
    tester,
  ) async {
    useWindow(tester, const Size(700, 1600));
    await openTool(tester, 'Tip and bill splitter');
    await enterNumber(tester, 'Bill amount', '12,50');
    await enterNumber(tester, 'Tip (%)', '10');
    await enterNumber(tester, 'Number of people', '2');
    expect(find.text('1,25'), findsOneWidget);
    expect(find.text('13,75'), findsOneWidget);
    expect(find.text('1 person pays 6,88'), findsOneWidget);
    expect(find.text('1 person pays 6,87'), findsOneWidget);

    await enterNumber(tester, 'Bill amount', '1.234,50');
    expect(find.text('1.357,95'), findsOneWidget);
  });

  testWidgets('unit prices and prefilled fields use commas', (tester) async {
    useWindow(tester, const Size(700, 1600));
    await openTool(tester, 'Unit price comparison');
    for (final (key, value) in [
      ('item-a-price', '6,50'),
      ('item-a-size', '750'),
      ('item-b-price', '9,90'),
      ('item-b-size', '1200'),
    ]) {
      await enterNumberIn(
        tester,
        find.descendant(
          of: find.byKey(ValueKey(key)),
          matching: find.byType(TextField),
        ),
        value,
      );
    }
    expect(find.text('8,6667 per kg'), findsOneWidget);
    expect(find.text('8,25 per kg'), findsOneWidget);
    expect(find.text('Item B costs less per unit.'), findsOneWidget);

    await closeTool(tester);
    await openTool(tester, 'Loan and interest', relaunch: false);
    expect(find.widgetWithText(TextField, '6,5'), findsOneWidget);
    expect(find.text('1.580,17'), findsOneWidget);
  });

  testWidgets('history shows, copies, searches, and edits with commas', (
    tester,
  ) async {
    useWindow(tester, const Size(430, 900));
    await tester.pumpWidget(const CalculatorApp());
    await tester.pumpAndSettle();
    expect(Processor.rerunHistory('1234.5 × 2'), isTrue);
    await tester.pumpAndSettle();
    expect(find.text('1.234,5 × 2 ='), findsOneWidget);

    await tester.tap(find.byTooltip('History'));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    Finder inSheet(String text) =>
        find.descendant(of: sheet, matching: find.text(text));
    expect(inSheet('1.234,5 × 2 ='), findsOneWidget);
    expect(inSheet('2.469'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('history-copy-bulk')));
    await tester.pump();
    expect(copied.last, '1234,5 × 2 = 2469');

    for (final (query, visible) in [
      ('1234,', true),
      ('1.234,5', true),
      ('1234.5', true),
      ('1234,6', false),
    ]) {
      await tester.enterText(
        find.byKey(const ValueKey('history-search')),
        query,
      );
      await tester.pumpAndSettle();
      expect(
        inSheet('1.234,5 × 2 ='),
        visible ? findsOneWidget : findsNothing,
        reason: query,
      );
    }
    await tester.enterText(find.byKey(const ValueKey('history-search')), '');
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Calculation actions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit calculation').last);
    await tester.pumpAndSettle();
    final editor = find.byKey(const ValueKey('history-editor-expression'));
    expect(tester.widget<TextField>(editor).controller!.text, '1234,5 × 2');
    await tester.enterText(editor, '1.234,5 × 2,5');
    await tester.tap(find.text('Calculate').last);
    await tester.pumpAndSettle();
    expect(Processor.historyLog.first.expression, '1234.5 × 2.5');
    expect(Processor.historyLog.first.result, '3086.25');
    expect(
      HistoryStorage.instance.load().first.equation,
      isNot(contains(',')),
    );
  });

  testWidgets('scientific, graph, and formula pages accept commas', (
    tester,
  ) async {
    useWindow(tester, const Size(700, 1600));
    await pumpPage(tester, const ScientificPage());
    for (final key in ['1', ',', '5', '×', '3', '=']) {
      await tester.tap(find.widgetWithText(TextButton, key));
      await tester.pumpAndSettle();
    }
    expect(find.text('4,5'), findsOneWidget);
    expect(ScientificHistory.instance.entries.first.expression, '1.5×3');
    await tester.tap(find.byTooltip('Copy result'));
    expect(copied.last, '4,5');
    await tester.enterText(find.byType(TextField), 'nCr(5;2)+0,5');
    await tester.pumpAndSettle();
    expect(find.text('= 10,5'), findsOneWidget);

    await pumpPage(
      tester,
      const ScientificGraphPage(initialExpression: '0.5*x+1.5'),
    );
    expect(find.widgetWithText(TextField, '0,5*x+1,5'), findsOneWidget);
    expect(find.text('y-intercept: (0; 1,5)'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, '-10'), '-2,5');
    await tester.tap(find.text('Plot'));
    await tester.pumpAndSettle();
    expect(find.text('-2,5'), findsWidgets);

    await pumpPage(tester, const FormulasPage());
    await tester.tap(find.text('Order total'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, '12,5'), findsNWidgets(2));
    await tester.enterText(
      find.byKey(const ValueKey('formula-baseline-unit_price')),
      '1.000,25',
    );
    await tester.pumpAndSettle();
    expect(find.text('4001'), findsOneWidget);
  });
}
