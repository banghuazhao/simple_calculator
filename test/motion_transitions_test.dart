import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/currency_converter_page.dart';
import 'package:simple_calculator/display.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/history_sheet.dart';
import 'package:simple_calculator/main.dart';
import 'package:simple_calculator/premium/custom_theme_page.dart';
import 'package:simple_calculator/premium/scientific_graph_page.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/unit_converter_page.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/currency_converter.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/storage_manager.dart';
import 'package:simple_calculator/util/theme_model.dart';

Widget _wrapPage(
  Widget child, {
  ThemeModel? theme,
  bool disableAnimations = false,
}) {
  return ChangeNotifierProvider<ThemeModel>.value(
    value: theme ?? ThemeModel(),
    child: MaterialApp(
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      builder: (context, appChild) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(disableAnimations: disableAnimations),
        child: appChild!,
      ),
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

  group('motion primitives and reduced motion', () {
    testWidgets(
      'AppMotion respects disableAnimations and AnimatedReveal unmounts hidden child',
      (tester) async {
        Duration? normalDuration;
        Duration? reducedDuration;
        var visible = true;
        late StateSetter setLocalState;

        await tester.pumpWidget(
          _wrapPage(
            StatefulBuilder(
              builder: (context, setState) {
                setLocalState = setState;
                normalDuration = AppMotion.duration(context, AppMotion.medium);
                return Scaffold(
                  body: AnimatedReveal(
                    visible: visible,
                    child: const Text('revealed-child'),
                  ),
                );
              },
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(normalDuration, AppMotion.medium);
        expect(find.text('revealed-child'), findsOneWidget);

        setLocalState(() => visible = false);
        await tester.pumpAndSettle();
        expect(find.text('revealed-child'), findsNothing);

        await tester.pumpWidget(
          _wrapPage(
            Builder(
              builder: (context) {
                reducedDuration = AppMotion.duration(context, AppMotion.medium);
                return const Scaffold(
                  body: StaggeredEntrance(
                    index: 2,
                    child: Text('reduced-motion-child'),
                  ),
                );
              },
            ),
            disableAnimations: true,
          ),
        );
        await tester.pump();
        expect(reducedDuration, Duration.zero);
        expect(find.text('reduced-motion-child'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'wide history sidebar animates closed and unmounts HistorySheet',
      (tester) async {
        addTearDown(tester.view.reset);
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(1200, 800);

        await tester.pumpWidget(const CalculatorApp());
        await tester.pumpAndSettle();
        expect(find.byType(HistorySheet), findsOneWidget);

        await tester.tap(find.byTooltip('History'));
        await tester.pump(const Duration(milliseconds: 80));
        await tester.pumpAndSettle();
        expect(find.byType(HistorySheet), findsNothing);

        await tester.tap(find.byTooltip('History'));
        await tester.pumpAndSettle();
        expect(find.byType(HistorySheet), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'display error shake and C/AC transitions settle without shifting layout',
      (tester) async {
        await tester.pumpWidget(const CalculatorApp());
        await tester.pumpAndSettle();

        Future<void> tapKey(String label) async {
          await tester.tap(
            find.descendant(
              of: find.byType(CalculatorKey),
              matching: find.text(label),
            ),
          );
          await tester.pumpAndSettle();
        }

        final panelFinder = find.byKey(const ValueKey('display-panel'));
        final initialRect = tester.getRect(panelFinder);

        for (final symbol in ['9', '÷', '0', '=']) {
          await tapKey(symbol);
        }
        expect(tester.widget<Display>(find.byType(Display)).current, 'Error');
        expect(tester.getRect(panelFinder), initialRect);

        await tapKey('C');
        await tapKey('3');
        await tapKey('=');
        expect(tester.widget<Display>(find.byType(Display)).current, '3');
        expect(tester.getRect(panelFinder), initialRect);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'unit and currency converters rotate swap icon and animate result changes',
      (tester) async {
        await tester.pumpWidget(_wrapPage(const UnitConverterPage()));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField), '10');
        await tester.pumpAndSettle();

        final unitRotationBefore = tester
            .widget<AnimatedRotation>(find.byType(AnimatedRotation))
            .turns;
        await tester.tap(find.byTooltip(S.current.converterSwap));
        await tester.pumpAndSettle();
        final unitRotationAfter = tester
            .widget<AnimatedRotation>(find.byType(AnimatedRotation))
            .turns;
        expect(unitRotationAfter, closeTo(unitRotationBefore + 0.5, 1e-9));

        await tester.pumpWidget(_wrapPage(const CurrencyConverterPage()));
        await tester.pumpAndSettle();

        final currencyRotationBefore = tester
            .widget<AnimatedRotation>(find.byType(AnimatedRotation))
            .turns;
        await tester.tap(find.byTooltip(S.current.converterSwap));
        await tester.pumpAndSettle();
        final currencyRotationAfter = tester
            .widget<AnimatedRotation>(find.byType(AnimatedRotation))
            .turns;
        expect(
          currencyRotationAfter,
          closeTo(currencyRotationBefore + 0.5, 1e-9),
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('custom theme editor and scientific graph animate cleanly', (
      tester,
    ) async {
      await tester.pumpWidget(_wrapPage(const CustomThemePage()));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(InkWell).at(2));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        _wrapPage(const ScientificGraphPage(initialExpression: 'x^2')),
      );
      await tester.pump(const Duration(milliseconds: 120));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('scientific-graph-plot')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  });
}
