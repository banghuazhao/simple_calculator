import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/main.dart';
import 'package:simple_calculator/more_page.dart';
import 'package:simple_calculator/tool_keypad.dart';
import 'package:simple_calculator/unit_converter_page.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/measurement_units.dart';
import 'package:simple_calculator/util/page_widgets.dart';
import 'package:simple_calculator/util/storage_manager.dart';

import 'support/tool_harness.dart';

void _useWindow(WidgetTester tester, Size size, {double bottomInset = 0}) {
  addTearDown(tester.view.reset);
  final insets = FakeViewPadding(bottom: bottomInset);
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size
    ..padding = insets
    ..viewPadding = insets;
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    InputSettings.instance.load();
  });

  testWidgets('the display is as wide as the keypad on every screen', (
    tester,
  ) async {
    for (final size in const [
      Size(320, 568),
      Size(375, 667),
      Size(393, 852),
      Size(1024, 1366),
      Size(700, 560),
    ]) {
      _useWindow(tester, size);
      await tester.pumpWidget(CalculatorApp(key: ValueKey(size)));
      await tester.pumpAndSettle();
      final display = tester.getRect(
        find.byKey(const ValueKey('display-panel')),
      );
      final keys = find.descendant(
        of: find.byType(CalculatorKey),
        matching: find.byType(AnimatedContainer),
      );
      expect(
        display.left,
        moreOrLessEquals(tester.getRect(keys.first).left, epsilon: 1),
        reason: '$size',
      );
      expect(
        display.right,
        moreOrLessEquals(tester.getRect(keys.last).right, epsilon: 1),
        reason: '$size',
      );
    }
  });

  testWidgets('page titles are complete in every language', (tester) async {
    // Letters in tests are almost twice as wide as real ones.
    _useWindow(tester, const Size(430, 640));
    for (final locale in S.delegate.supportedLocales) {
      late S strings;
      await pumpPage(
        tester,
        Builder(
          builder: (context) {
            strings = S.of(context);
            return const SizedBox();
          },
        ),
        locale: locale,
      );
      for (final title in [
        strings.settings,
        strings.MoreApps,
        strings.helpAndShortcuts,
        strings.unitConverter,
        strings.currencyConverter,
        strings.everydayTools,
        strings.everydayTipSplitter,
        strings.everydayUnitPrice,
        strings.everydayDiscountTax,
        strings.everydayPercentTools,
        strings.everydayDateCalculator,
        strings.everydayLoanCompound,
        strings.everydayFuelTrip,
        strings.everydayQuickStats,
        strings.premium,
        strings.scientificCalculator,
        strings.scientificHistory,
        strings.scientificGraph,
        strings.programmerMode,
        strings.reusableFormulas,
        strings.customTheme,
      ]) {
        await pumpPage(
          tester,
          Scaffold(
            appBar: AppBar(
              leading: const BackButton(),
              title: PageTitle(title),
              actions: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.refresh)),
              ],
            ),
          ),
          locale: locale,
        );
        final paragraph = tester.renderObject<RenderParagraph>(
          find.descendant(
            of: find.byType(PageTitle),
            matching: find.byType(RichText),
          ),
        );
        expect(paragraph.didExceedMaxLines, isFalse, reason: '$locale: $title');
      }
    }
  });

  testWidgets('chips are evenly spaced and stay put when chosen', (
    tester,
  ) async {
    _useWindow(tester, const Size(393, 852));
    await pumpPage(tester, const UnitConverterPage());
    final chips = find.byType(ChoiceChip);
    // The visible chip, without the space around it that can be tapped too.
    List<Rect> places() => [
      for (var i = 0; i < chips.evaluate().length; i++)
        tester.getRect(
          find
              .descendant(of: chips.at(i), matching: find.byType(Material))
              .first,
        ),
    ];
    final before = places();
    var rows = 1;
    for (var i = 1; i < before.length; i++) {
      if (before[i].top == before[i - 1].top) {
        expect(
          before[i].left - before[i - 1].right,
          moreOrLessEquals(8, epsilon: 0.1),
        );
      } else {
        rows++;
        expect(
          before[i].top - before[i - 1].bottom,
          moreOrLessEquals(8, epsilon: 0.1),
        );
      }
    }
    expect(rows, greaterThan(1));

    await tester.tap(chips.at(2));
    await tester.pumpAndSettle();
    expect(tester.widget<ChoiceChip>(chips.at(2)).selected, isTrue);
    expect(places(), before);
  });

  testWidgets('a picker matches the text fields and opens from any part', (
    tester,
  ) async {
    _useWindow(tester, const Size(393, 852));
    await pumpPage(tester, const UnitConverterPage());
    final picker = find.byType(PickerField<MeasurementUnit>).first;
    final place = tester.getRect(picker);
    expect(place.height, tester.getSize(find.byType(ToolNumberField)).height);

    InputBorder? border() {
      final decorator = tester.widget<InputDecorator>(
        find.descendant(of: picker, matching: find.byType(InputDecorator)),
      );
      return decorator.isFocused
          ? decorator.decoration.focusedBorder
          : decorator.decoration.enabledBorder;
    }

    final resting = border();
    await tester.tapAt(place.topLeft + const Offset(4, 12));
    await tester.pumpAndSettle();
    final menuItem = find.text('Kilometres (km)').last;
    expect(menuItem.hitTestable(), findsOneWidget);
    await tester.tap(menuItem);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: picker, matching: find.text('Kilometres (km)')),
      findsOneWidget,
    );
    expect(border(), resting);
  });

  for (final (size, stacked) in const [
    (Size(393, 852), true),
    (Size(800, 900), false),
  ]) {
    testWidgets('result buttons share the width at ${size.width}', (
      tester,
    ) async {
      _useWindow(tester, size);
      await openTool(tester, 'Loan and interest');
      final actions = find.byType(ResultActions);
      await tester.ensureVisible(actions);
      await tester.pumpAndSettle();
      final area = tester.getRect(actions);
      final use = tester.getRect(
        find.descendant(of: actions, matching: find.bySubtype<FilledButton>()),
      );
      final copy = tester.getRect(
        find.descendant(
          of: actions,
          matching: find.bySubtype<OutlinedButton>(),
        ),
      );
      expect(use.width, moreOrLessEquals(copy.width));
      if (stacked) {
        expect(use.width, moreOrLessEquals(area.width));
        expect(use.bottom, lessThan(copy.top));
      } else {
        expect(use.top, copy.top);
        expect(copy.right, lessThan(use.left));
        expect(copy.left, area.left);
        expect(use.right, area.right);
      }
    });
  }

  testWidgets('pages run on behind the home indicator but scroll clear of it', (
    tester,
  ) async {
    const screen = Size(393, 700);
    const clear = 700 - 34.0;
    _useWindow(tester, screen, bottomInset: 34);
    await openTool(tester, 'Loan and interest');
    final page = find.ancestor(
      of: find.byType(ResultActions),
      matching: find.byType(SingleChildScrollView),
    );
    expect(tester.getRect(page).bottom, screen.height);
    final position = tester
        .state<ScrollableState>(
          find.descendant(of: page, matching: find.byType(Scrollable)).first,
        )
        .position;
    position.jumpTo(position.maxScrollExtent);
    await tester.pumpAndSettle();
    expect(
      tester.getRect(find.byType(ResultActions)).bottom,
      lessThanOrEqualTo(clear),
    );

    // The keypad does not move, so it stays clear all the time.
    position.jumpTo(0);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ToolNumberField).first);
    await tester.pumpAndSettle();
    final keypad = tester.getRect(find.byKey(const ValueKey('tool-keypad')));
    expect(keypad.bottom, lessThanOrEqualTo(clear));
    expect(keypad.bottom, greaterThan(clear - 24));
  });

  testWidgets('a line below the app bar shows that a page is scrolled', (
    tester,
  ) async {
    _useWindow(tester, const Size(393, 600));
    await pumpPage(tester, const MorePage());
    double elevation() => tester
        .widget<Material>(
          find
              .descendant(
                of: find.byType(AppBar),
                matching: find.byType(Material),
              )
              .first,
        )
        .elevation;
    expect(elevation(), 0);
    await tester.drag(find.byType(ListView).first, const Offset(0, -200));
    await tester.pumpAndSettle();
    expect(elevation(), greaterThan(0));
  });
}
