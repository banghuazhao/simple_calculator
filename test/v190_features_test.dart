import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/currency_converter_page.dart';
import 'package:simple_calculator/display.dart';
import 'package:simple_calculator/everyday_calculations.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/history_sheet.dart';
import 'package:simple_calculator/main.dart';
import 'package:simple_calculator/more_page.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/util/backup_manager.dart';
import 'package:simple_calculator/util/currency_converter.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/measurement_units.dart';
import 'package:simple_calculator/util/storage_manager.dart';
import 'package:simple_calculator/util/theme_model.dart';

import 'support/tool_harness.dart';

Widget _wrapPage(Widget child, {ThemeModel? theme}) {
  return ChangeNotifierProvider<ThemeModel>.value(
    value: theme ?? ThemeModel(),
    child: MaterialApp(
      key: UniqueKey(),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    InputSettings.instance.load();
    CurrencyConverterStore.instance.load();
    Processor.restoreHistory();
    Processor.restoreDraft();
    Processor.restoreMemory();
    Processor.clearHistory();
    Processor.clearAll();
  });

  group('vertical clipboard actions, history average, and theme filter UX', () {
    testWidgets('copy/paste stack vertically, memory bar is removed, and history offers Use avg', (
      tester,
    ) async {
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();

      // Memory bar should no longer occupy calculator space
      expect(find.byKey(const ValueKey('calculator-memory-bar')), findsNothing);

      // Copy and Paste icons should be stacked vertically on the left of Display
      final copyCenter = tester.getCenter(find.byIcon(Icons.copy_outlined));
      final pasteCenter = tester.getCenter(
        find.byIcon(Icons.content_paste_outlined),
      );
      expect((copyCenter.dx - pasteCenter.dx).abs(), lessThan(1.0));
      expect(pasteCenter.dy, greaterThan(copyCenter.dy));

      Future<void> tapKey(String label) async {
        await tester.tap(
          find.descendant(
            of: find.byType(CalculatorKey),
            matching: find.text(label),
          ),
        );
        await tester.pumpAndSettle();
      }

      // Compute 10 + 20 = 30 and 50 + 40 = 90 (history avg = 60)
      for (final k in ['1', '0', '+', '2', '0', '=']) {
        await tapKey(k);
      }
      Processor.memoryStore();
      expect(Processor.memoryValue, 30);

      for (final k in ['5', '0', '+', '4', '0', '=']) {
        await tapKey(k);
      }
      Processor.memoryStore();
      expect(Processor.memoryValue, 90);

      // Open history and verify visible sum + average
      await tester.tap(find.byTooltip('History'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(
        find.byKey(const ValueKey('history-visible-avg')),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('history-visible-avg')), findsOneWidget);
      expect(find.text('Avg: 60'), findsOneWidget);

      await tester.ensureVisible(find.byKey(const ValueKey('history-use-avg')));
      await tester.tap(find.byKey(const ValueKey('history-use-avg')));
      await tester.pumpAndSettle();
      expect(find.byType(HistorySheet), findsNothing);
      expect(tester.widget<Display>(find.byType(Display)).current, '60');
    });

    testWidgets('Settings theme filter switches between All, Light, and Dark', (
      tester,
    ) async {
      final theme = ThemeModel();
      await tester.pumpWidget(_wrapPage(const MorePage(), theme: theme));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('active-theme-badge')), findsOneWidget);
      expect(find.textContaining('Warm Sand'), findsWidgets);

      await tester.tap(find.byKey(const ValueKey('theme-filter-dark')));
      await tester.pumpAndSettle();
      // Midnight Plum is the first dark theme (index 3)
      expect(find.text('Midnight Plum'), findsOneWidget);
      expect(find.text('Warm Sand'), findsNothing);

      await tester.tap(find.text('Midnight Plum'));
      await tester.pumpAndSettle();
      expect(theme.themeColor, 3);
    });

    test('resolvedTheme chipTheme maintains WCAG AA contrast across all 18 themes', () {
      final model = ThemeModel();
      final base = ThemeData();
      for (var i = 0; i < ThemeModel.themeCount; i++) {
        model.switchTheme(i);
        final resolved = model.resolvedTheme(base);
        final chipTheme = resolved.chipTheme;
        final unselectedBg = chipTheme.backgroundColor!;
        final unselectedFg = WidgetStateProperty.resolveAs<Color?>(
          chipTheme.labelStyle?.color,
          const <WidgetState>{},
        )!;
        expect(
          ThemeModel.contrastRatio(unselectedBg, unselectedFg),
          greaterThanOrEqualTo(4.5),
          reason: 'Unselected chip contrast on theme $i',
        );
        final selectedBg = chipTheme.selectedColor!;
        final selectedFg = chipTheme.secondaryLabelStyle!.color!;
        expect(
          ThemeModel.contrastRatio(selectedBg, selectedFg),
          greaterThanOrEqualTo(4.5),
          reason: 'Selected chip contrast on theme $i',
        );
      }
    });
  });

  group('inclusive tax, extra loan payoff, fuel trip, quick stats, and units', () {
    test('inclusive tax extraction, extra loan payoff, fuel trip, and stats compute accurately', () {
      // Inclusive GST: $115 at 15% tax -> pre-tax $100, tax $15
      final gst = DiscountCalculation(
        originalPrice: 115,
        discountPercent: 0,
        extraDiscountPercent: 0,
        taxPercent: 15,
        taxInclusive: true,
      );
      expect(gst.preTaxPrice, closeTo(100.0, 1e-9));
      expect(gst.taxAmount, closeTo(15.0, 1e-9));
      expect(gst.finalPrice, closeTo(115.0, 1e-9));

      // Loan extra payment saves months and interest
      final loan = LoanCalculation(
        principal: 250000,
        annualRatePercent: 6.0,
        termYears: 30,
        extraMonthlyPayment: 300,
      );
      expect(loan.monthsSaved, greaterThan(60));
      expect(loan.interestSaved, greaterThan(50000));

      // Fuel trip calculation
      final trip = FuelTripCalculation(
        distance: 200,
        efficiency: 8.0,
        fuelPrice: 2.50,
        unit: FuelEfficiencyUnit.litersPer100Km,
        passengers: 4,
      );
      expect(trip.fuelNeeded, closeTo(16.0, 1e-9));
      expect(trip.totalCost, closeTo(40.0, 1e-9));
      expect(trip.costPerPerson, closeTo(10.0, 1e-9));

      final mpgTrip = FuelTripCalculation(
        distance: 150,
        efficiency: 30,
        fuelPrice: 4.0,
        unit: FuelEfficiencyUnit.mpgUs,
        passengers: 2,
      );
      expect(mpgTrip.fuelNeeded, closeTo(5.0, 1e-9));
      expect(mpgTrip.totalCost, closeTo(20.0, 1e-9));
      expect(mpgTrip.costPerPerson, closeTo(10.0, 1e-9));

      // Quick stats calculation
      final parsed = QuickStatsCalculation.parseNumbers('10, 20, 30, 40\n1,000');
      expect(parsed, [10, 20, 30, 40, 1000]);
      final stats = QuickStatsCalculation(const [10, 20, 30, 40]);
      expect(stats.count, 4);
      expect(stats.sum, 100);
      expect(stats.mean, 25);
      expect(stats.median, 25);
      expect(stats.min, 10);
      expect(stats.max, 40);
      expect(stats.stdDev, closeTo(11.180339887, 1e-6));

      // Energy & Pressure units
      expect(
        MeasurementUnit.kilocalorie.convertTo(
          1,
          MeasurementUnit.kilojoule,
          MeasurementQuantity.energy,
        ),
        closeTo(4.184, 1e-9),
      );
      expect(
        MeasurementUnit.bar.convertTo(
          1,
          MeasurementUnit.kilopascal,
          MeasurementQuantity.pressure,
        ),
        closeTo(100.0, 1e-9),
      );
    });

    testWidgets('Fuel & trip cost and Quick stats pages calculate and send result to calculator', (
      tester,
    ) async {
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();

      // Open Everyday tools -> Fuel and trip cost
      await tester.tap(find.byTooltip('Everyday tools'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('Fuel and trip cost'), 200);
      await tester.tap(find.text('Fuel and trip cost'));
      await tester.pumpAndSettle();

      // Default 250 km @ 7.5 L/100km * 2.45 = 18.75 L -> 45.94
      expect(find.text('18.75 L'), findsOneWidget);
      expect(find.text('45.94'), findsOneWidget);

      await tester.ensureVisible(find.text('Use this result'));
      await tester.tap(find.text('Use this result'));
      await tester.pumpAndSettle();
      expect(tester.widget<Display>(find.byType(Display)).current, '45.94');

      // Open Everyday tools -> Quick stats and average
      await tester.tap(find.byTooltip('Everyday tools'));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('everyday-calculator-value-chip')),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(find.text('Quick stats and average'), 200);
      await tester.tap(find.text('Quick stats and average'));
      await tester.pumpAndSettle();

      await enterNumberIn(
        tester,
        find.byKey(const ValueKey('quick-stats-input')),
        '10, 20, 30',
      );
      expect(find.text('60'), findsOneWidget); // Sum
      expect(find.text('20'), findsWidgets); // Mean & Median

      await tester.ensureVisible(find.byKey(const ValueKey('stats-use-mean')));
      await tester.tap(find.byKey(const ValueKey('stats-use-mean')));
      await tester.pumpAndSettle();
      expect(tester.widget<Display>(find.byType(Display)).current, '20');
    });

    testWidgets('Currency converter pins pairs and displays multi-currency breakdown', (
      tester,
    ) async {
      await tester.pumpWidget(_wrapPage(const CurrencyConverterPage()));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('currency-pinned-pairs')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('currency-popular-breakdown')),
        findsOneWidget,
      );

      // Tap USD -> GBP preset
      await tester.tap(find.widgetWithText(ActionChip, 'USD → GBP'));
      await tester.pumpAndSettle();
      expect(find.textContaining('GBP'), findsWidgets);

      // Unpin USD -> GBP
      await tester.tap(find.byKey(const ValueKey('currency-pin-button')));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(ActionChip, 'USD → GBP'), findsNothing);
    });
  });

  group('rubber-duck audit regressions', () {
    test('LoanCalculation avoids NaN at extreme rate/term and guards zero principal', () {
      final extreme = LoanCalculation(
        principal: 100000,
        annualRatePercent: 500,
        termYears: 100,
        extraMonthlyPayment: 500,
      );
      expect(extreme.monthlyPayment.isFinite, isTrue);
      expect(extreme.totalPayment.isFinite, isTrue);
      expect(extreme.totalInterest.isFinite, isTrue);

      final zeroPrincipal = LoanCalculation(
        principal: 0,
        annualRatePercent: 5,
        termYears: 30,
        extraMonthlyPayment: 100,
      );
      expect(zeroPrincipal.monthlyPayment, 0);
      expect(zeroPrincipal.monthsSaved, 0);
      expect(zeroPrincipal.interestSaved, 0);
    });

    test('QuickStatsCalculation computes scaled stdDev without overflow and parses comma decimals', () {
      final large = QuickStatsCalculation(const [1e200, 2e200]);
      expect(large.stdDev.isFinite, isTrue);
      expect(large.stdDev, closeTo(0.5e200, 1e188));

      final hugeOverflow = QuickStatsCalculation(const [1e308, 1e308]);
      expect(hugeOverflow.sum.isInfinite, isTrue);
      expect(hugeOverflow.stdDev.isNaN, isTrue);

      InputSettings.instance.setCommaDecimalEnabled(true);
      final euro = QuickStatsCalculation.parseNumbers('12,5; 18; 24,75');
      expect(euro, [12.5, 18.0, 24.75]);
      InputSettings.instance.setCommaDecimalEnabled(false);
    });

    test('BackupManager round-trips pinned currency pairs', () async {
      final theme = ThemeModel();
      CurrencyConverterStore.instance.togglePinPair('EUR', 'JPY');
      expect(
        CurrencyConverterStore.instance.isPairPinned('EUR', 'JPY'),
        isTrue,
      );
      final json = BackupManager.exportJson(theme);
      expect(json.contains('pinnedCurrencyPairs'), isTrue);

      // Clear and restore
      CurrencyConverterStore.instance.togglePinPair('EUR', 'JPY');
      expect(
        CurrencyConverterStore.instance.isPairPinned('EUR', 'JPY'),
        isFalse,
      );
      final ok = await BackupManager.importJson(json, theme);
      expect(ok, isTrue);
      expect(
        CurrencyConverterStore.instance.isPairPinned('EUR', 'JPY'),
        isTrue,
      );
    });

    testWidgets('Display handles ultra-short viewport without negative constraints', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapPage(
          Scaffold(
            body: SizedBox(
              width: 320,
              height: 12,
              child: Display(
                current: '12345',
                history: '',
                onPaste: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('HistorySheet summary footer and Settings theme header do not overflow on 320px French @ 2.2x scale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      Processor.rerunHistory('1000 + 2500');
      Processor.rerunHistory('3400 + 5600');

      await tester.pumpWidget(
        ChangeNotifierProvider<ThemeModel>(
          create: (_) => ThemeModel(),
          child: MaterialApp(
            locale: const Locale('fr'),
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: const TextScaler.linear(2.2),
              ),
              child: child!,
            ),
            home: const Scaffold(body: HistorySheet(embedded: true)),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('history-visible-sum')),
        200,
        scrollable: find
            .descendant(
              of: find.byType(CustomScrollView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('history-visible-sum')), findsOneWidget);

      await tester.pumpWidget(
        ChangeNotifierProvider<ThemeModel>(
          create: (_) => ThemeModel(),
          child: MaterialApp(
            locale: const Locale('fr'),
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: const TextScaler.linear(2.2),
              ),
              child: child!,
            ),
            home: const MorePage(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('active-theme-badge')), findsOneWidget);
    });
  });
}
