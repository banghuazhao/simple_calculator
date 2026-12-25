import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/currency_converter_page.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/tool_keypad.dart';
import 'package:simple_calculator/unit_converter_page.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/storage_manager.dart';

import 'support/tool_harness.dart';

final _keypad = find.byKey(const ValueKey('tool-keypad'));
final _results = find.byKey(const ValueKey('tool-results'));
final _next = find.byKey(const ValueKey('tool-keypad-next'));
final _done = find.byKey(const ValueKey('tool-keypad-done'));

Finder _key(String symbol) =>
    find.descendant(of: _keypad, matching: keyFace(symbol));

Finder _shown(String text) =>
    find.descendant(of: _results, matching: find.text(text));

Future<void> _press(WidgetTester tester, String keys) async {
  for (final key in keys.split(' ')) {
    await tester.tap(_key(key));
    await tester.pumpAndSettle();
  }
}

Future<void> _focus(WidgetTester tester, Finder field) async {
  await tester.ensureVisible(field);
  await tester.pumpAndSettle();
  await tester.tap(field);
  await tester.pumpAndSettle();
}

String _text(WidgetTester tester, Finder field) => tester
    .widget<EditableText>(
      find.descendant(
        of: field,
        matching: find.byType(EditableText),
        matchRoot: true,
      ),
    )
    .controller
    .text;

bool _nextEnabled(WidgetTester tester) => !tester
    .widgetList<IgnorePointer>(
      find.ancestor(of: _next, matching: find.byType(IgnorePointer)),
    )
    .any((widget) => widget.ignoring);

/// A phone or tablet window with its safe areas.
void _useWindow(
  WidgetTester tester,
  Size size, {
  double top = 0,
  double bottom = 0,
  double sides = 0,
  double textScale = 1,
}) {
  final padding = FakeViewPadding(
    left: sides,
    top: top,
    right: sides,
    bottom: bottom,
  );
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size
    ..padding = padding
    ..viewPadding = padding;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    InputSettings.instance.load();
    Processor.restoreHistory();
    Processor.restoreDraft();
  });

  // Each opens a page with number fields, on its own tab where it has several.
  final pages = <String, Future<void> Function(WidgetTester)>{
    'bill': (tester) => openTool(tester, 'Tip and bill splitter'),
    'unit price': (tester) => openTool(tester, 'Unit price comparison'),
    'discount': (tester) => openTool(tester, 'Discount and tax'),
    'percent': (tester) => openTool(tester, 'Percentage change and margin'),
    'date': (tester) async {
      await openTool(tester, 'Date calculator');
      await tester.tap(find.byType(ChoiceChip).at(1));
      await tester.pumpAndSettle();
    },
    'loan': (tester) => openTool(tester, 'Loan and interest'),
    'savings': (tester) async {
      await openTool(tester, 'Loan and interest');
      await tester.tap(find.byType(ChoiceChip).at(1));
      await tester.pumpAndSettle();
    },
    'fuel': (tester) => openTool(tester, 'Fuel and trip cost'),
    'units': (tester) => pumpPage(tester, const UnitConverterPage()),
    'currency': (tester) => pumpPage(tester, const CurrencyConverterPage()),
  };

  for (final (name, size, top, bottom, sides, textScale) in [
    ('a tall phone', const Size(393, 852), 59.0, 34.0, 0.0, 1.0),
    ('a small phone', const Size(375, 667), 20.0, 0.0, 0.0, 1.0),
    (
      'a small phone with large text',
      const Size(320, 568),
      20.0,
      0.0,
      0.0,
      2.0,
    ),
    ('a phone in landscape', const Size(852, 393), 0.0, 21.0, 59.0, 1.0),
    ('split screen', const Size(393, 390), 24.0, 0.0, 0.0, 1.0),
    ('a tablet', const Size(820, 1180), 24.0, 20.0, 0.0, 1.0),
  ]) {
    testWidgets('fields and key results stay visible on $name', (tester) async {
      _useWindow(
        tester,
        size,
        top: top,
        bottom: bottom,
        sides: sides,
        textScale: textScale,
      );
      for (final MapEntry(key: page, value: open) in pages.entries) {
        await open(tester);
        expect(_keypad, findsNothing, reason: page);
        final fields = find.byType(ToolNumberField);
        final count = fields.evaluate().length;
        expect(count, greaterThan(0), reason: page);
        for (var i = 0; i < count; i++) {
          final reason = '$page field $i on $name';
          await _focus(tester, fields.at(i));
          expect(_keypad, findsOneWidget, reason: reason);
          final field = tester.getRect(fields.at(i));
          final results = tester.getRect(_results);
          final keypad = tester.getRect(_keypad);
          final appBar = tester.getRect(find.byType(AppBar).last);
          expect(field.overlaps(results), isFalse, reason: reason);
          expect(field.overlaps(keypad), isFalse, reason: reason);
          expect(
            field.top,
            greaterThanOrEqualTo(appBar.bottom),
            reason: reason,
          );
          expect(field.bottom, lessThanOrEqualTo(size.height), reason: reason);
          expect(
            results.top,
            greaterThanOrEqualTo(appBar.bottom),
            reason: reason,
          );
          expect(
            keypad.bottom,
            lessThanOrEqualTo(size.height - bottom + 0.01),
            reason: reason,
          );
          expect(results.bottom, lessThanOrEqualTo(keypad.top), reason: reason);
          for (final key in tester.widgetList(
            find.descendant(of: _keypad, matching: find.byType(CalculatorKey)),
          )) {
            final face = tester.getSize(find.byWidget(key));
            expect(face.height, greaterThanOrEqualTo(44), reason: reason);
            expect(face.width, greaterThanOrEqualTo(36), reason: reason);
          }
          expect(tester.takeException(), isNull, reason: reason);
        }
        await tester.tap(_done);
        await tester.pumpAndSettle();
        expect(_keypad, findsNothing, reason: page);
        expect(tester.takeException(), isNull, reason: page);
      }
    });
  }

  testWidgets('results update with every key', (tester) async {
    _useWindow(tester, const Size(393, 852), top: 59, bottom: 34);
    await openTool(tester, 'Tip and bill splitter');
    final bill = find.widgetWithText(ToolNumberField, 'Bill amount');
    await _focus(tester, bill);
    expect(_shown('—'), findsNWidgets(2));

    await _press(tester, '1 0 0');
    expect(_text(tester, bill), '100');
    expect(_shown('100.00'), findsNWidgets(2));
    await _press(tester, '. 5 .');
    expect(_text(tester, bill), '100.5');
    expect(_shown('100.50'), findsNWidgets(2));

    await tester.tap(_next);
    await tester.pumpAndSettle();
    final tip = find.widgetWithText(ToolNumberField, 'Tip (%)');
    await _press(tester, '2 0');
    expect(_text(tester, tip), '20');
    expect(_shown('120.60'), findsNWidgets(2));

    // The number of people is whole, so there is no decimal key.
    await tester.tap(_next);
    await tester.pumpAndSettle();
    final people = find.widgetWithText(ToolNumberField, 'Number of people');
    await _press(tester, '7');
    await tester.tap(_key('.'), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(_text(tester, people), '7');
    expect(_shown('17.22 – 17.23'), findsOneWidget);
    expect(_nextEnabled(tester), isFalse);
    await _press(tester, 'C');
    expect(_text(tester, people), isEmpty);
    expect(_shown('—'), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('keys edit at the caret and follow the decimal setting', (
    tester,
  ) async {
    InputSettings.instance.setCommaDecimalEnabled(true);
    addTearDown(() => InputSettings.instance.setCommaDecimalEnabled(false));
    _useWindow(tester, const Size(393, 852));
    await pumpPage(tester, const UnitConverterPage());
    final field = find.byType(ToolNumberField);
    await _focus(tester, field);
    final controller = tester.widget<ToolNumberField>(field).controller;
    await _press(tester, 'C ±');
    expect(controller.text, '-');
    expect(find.text('Enter a valid number.'), findsNothing);
    await _press(tester, ', 5');
    expect(controller.text, '-0,5');
    await _press(tester, '±');
    expect(controller.text, '0,5');
    expect(_shown('1,6404199 ft'), findsOneWidget);

    controller.selection = const TextSelection.collapsed(offset: 1);
    await _press(tester, '7 ⌫ 3');
    expect(controller.text, '03,5');
    expect(controller.selection.baseOffset, 2);
    await _press(tester, '±');
    expect(controller.text, '-03,5');
    expect(controller.selection.baseOffset, 3);

    controller.selection = const TextSelection(baseOffset: 0, extentOffset: 5);
    await _press(tester, '0 0 8');
    expect(controller.text, '8');
    controller.selection = const TextSelection(baseOffset: 0, extentOffset: 1);
    await _press(tester, '⌫');
    expect(controller.text, isEmpty);

    // Length is limited like it is for the system keyboard.
    controller.text = '1' * 64;
    await _press(tester, '2');
    expect(controller.text, '1' * 64);
  });

  testWidgets('unsigned fields offer a double zero instead of a sign', (
    tester,
  ) async {
    _useWindow(tester, const Size(393, 852));
    await openTool(tester, 'Loan and interest');
    final amount = find.byKey(const ValueKey('loan-principal-field'));
    await _focus(tester, amount);
    expect(_key('±'), findsNothing);
    await _press(tester, 'C 00 5 00 00');
    expect(_text(tester, amount), '50000');
  });

  testWidgets('new fields join the order used by Next', (tester) async {
    _useWindow(tester, const Size(393, 852));
    await openTool(tester, 'Unit price comparison');
    final fields = find.byType(ToolNumberField);
    await _focus(tester, fields.at(5));
    expect(_nextEnabled(tester), isFalse);
    final add = find.byKey(const ValueKey('unit-price-add-item'));
    await tester.ensureVisible(add);
    await tester.pumpAndSettle();
    await tester.tap(add);
    await tester.pumpAndSettle();
    expect(_nextEnabled(tester), isTrue);
    await tester.tap(_next);
    await tester.pumpAndSettle();
    await _press(tester, '9');
    expect(_text(tester, find.byKey(const ValueKey('item-c-price'))), '9');
    // Removing the item that is being edited closes its keypad.
    await tester.ensureVisible(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(_keypad, findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the cheaper of two items is marked', (tester) async {
    _useWindow(tester, const Size(393, 852));
    await openTool(tester, 'Unit price comparison');
    final fields = find.byType(ToolNumberField);
    await _focus(tester, fields.first);
    await _press(tester, '5');
    await tester.tap(_next);
    await tester.pumpAndSettle();
    await _press(tester, '5 00');
    expect(_shown('10.00 per kg'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsNothing);
    await _focus(tester, fields.at(3));
    await _press(tester, '8');
    await tester.tap(_next);
    await tester.pumpAndSettle();
    await _press(tester, '1 00 0');
    expect(_shown('8.00 per kg'), findsOneWidget);
    expect(
      tester.getCenter(find.byIcon(Icons.check_circle)).dx,
      greaterThan(393 / 2),
    );
  });

  testWidgets('short pages start at the top and do not jump', (tester) async {
    _useWindow(tester, const Size(393, 852), top: 59, bottom: 34);
    await openTool(tester, 'Tip and bill splitter');
    final bill = find.byType(TextField).first;
    final bar = tester.getRect(find.byType(AppBar)).bottom;
    final resting = tester.getTopLeft(bill);
    expect(resting.dy, lessThan(bar + 40));

    await _focus(tester, bill);
    expect(_keypad, findsOneWidget);
    expect(tester.getTopLeft(bill), resting);

    await openTool(tester, 'Date calculator');
    expect(
      tester.getTopLeft(find.byType(ChoiceChip).first).dy,
      lessThan(bar + 40),
    );
  });

  testWidgets('scrolling the page closes the keypad', (tester) async {
    _useWindow(tester, const Size(393, 852));
    await openTool(tester, 'Discount and tax');
    await _focus(tester, find.byType(ToolNumberField).first);
    expect(_keypad, findsOneWidget);
    await tester.drag(
      find.byType(SingleChildScrollView).last,
      const Offset(0, -120),
    );
    await tester.pumpAndSettle();
    expect(_keypad, findsNothing);
  });

  testWidgets('back closes the keypad first on Android only', (tester) async {
    _useWindow(tester, const Size(393, 852));
    for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
      debugDefaultTargetPlatformOverride = platform;
      await openTool(tester, 'Discount and tax');
      await _focus(tester, find.byType(ToolNumberField).first);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      if (platform == TargetPlatform.android) {
        expect(_keypad, findsNothing);
        expect(find.byType(ToolNumberField), findsWidgets);
        await _focus(tester, find.byType(ToolNumberField).first);
        expect(_keypad, findsOneWidget);
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
      }
      expect(find.byType(ToolNumberField), findsNothing);
      expect(find.text('Everyday tools'), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('desktop keeps its keyboard and layout', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    await openTool(tester, 'Discount and tax');
    final field = find.byType(ToolNumberField).first;
    await _focus(tester, field);
    expect(_keypad, findsNothing);
    expect(_results, findsNothing);
    expect(
      tester
          .widget<TextField>(
            find.descendant(of: field, matching: find.byType(TextField)),
          )
          .keyboardType,
      const TextInputType.numberWithOptions(decimal: true, signed: false),
    );
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('quick stats keep their results above the system keyboard', (
    tester,
  ) async {
    _useWindow(tester, const Size(393, 852), top: 59, bottom: 34);
    await openTool(tester, 'Quick stats and average');
    expect(_results, findsNothing);
    await _focus(tester, find.byKey(const ValueKey('quick-stats-input')));
    tester.view.viewInsets = const FakeViewPadding(bottom: 336);
    tester.view.padding = const FakeViewPadding(top: 59);
    await tester.pumpAndSettle();
    expect(_keypad, findsNothing);
    expect(_shown('25.2'), findsOneWidget);
    expect(_shown('126'), findsOneWidget);
    expect(tester.getRect(_results).bottom, lessThanOrEqualTo(852 - 336));
    expect(
      tester
          .getRect(find.byKey(const ValueKey('quick-stats-input')))
          .overlaps(tester.getRect(_results)),
      isFalse,
    );
    expect(tester.takeException(), isNull);
  });
}
