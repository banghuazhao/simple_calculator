import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/calculator.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/currency_converter_page.dart';
import 'package:simple_calculator/display.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/history_sheet.dart';
import 'package:simple_calculator/key_symbol.dart';
import 'package:simple_calculator/main.dart';
import 'package:simple_calculator/premium/custom_theme_page.dart';
import 'package:simple_calculator/premium/scientific_graph_page.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/unit_converter_page.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/clipboard_helper.dart';
import 'package:simple_calculator/util/copy_icon.dart';
import 'package:simple_calculator/util/currency_converter.dart';
import 'package:simple_calculator/util/history_storage.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/page_widgets.dart';
import 'package:simple_calculator/util/storage_manager.dart';
import 'package:simple_calculator/util/theme_cross_fade.dart';
import 'package:simple_calculator/util/theme_model.dart';

import 'support/tool_harness.dart';

Finder _onDisplay(String text) =>
    find.descendant(of: find.byType(Display), matching: find.text(text));

Finder _keyOf(KeySymbol symbol) => find.byWidgetPredicate(
  (widget) => widget is CalculatorKey && widget.symbol == symbol,
);

/// How much the [finder]'s widget has faded in, 0 if it is not there.
double _opacity(WidgetTester tester, Finder finder) => finder.evaluate().isEmpty
    ? 0
    : tester
          .widgetList<FadeTransition>(
            find.ancestor(of: finder, matching: find.byType(FadeTransition)),
          )
          .fold(1, (opacity, fade) => opacity * fade.opacity.value);

/// Where a screen reader finds the [finder]'s widget.
Offset _spokenCenter(WidgetTester tester, Finder finder) {
  SemanticsNode? node = tester.getSemantics(finder);
  var center = node.rect.center;
  for (; node != null; node = node.parent) {
    if (node.transform case final transform?) {
      center = MatrixUtils.transformPoint(transform, center);
    }
  }
  return center / tester.view.devicePixelRatio;
}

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

    testWidgets('the equals sign waits until the equation has made room', (
      tester,
    ) async {
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      Finder key(String label) => find.descendant(
        of: find.byType(CalculatorKey),
        matching: find.text(label),
      );
      for (final label in ['9', '×', '8']) {
        await tester.tap(key(label));
        await tester.pumpAndSettle();
      }
      await tester.tap(key('='));
      await tester.pump();
      final operand = find.byTooltip(S.current.editSecondOperand);
      var seen = 0;
      for (var i = 0; i < 40; i++) {
        final opacity = tester
            .widget<Opacity>(
              find
                  .ancestor(of: _onDisplay('='), matching: find.byType(Opacity))
                  .first,
            )
            .opacity;
        if (opacity > 0) {
          seen++;
          expect(
            tester.getTopLeft(_onDisplay('=')).dx,
            greaterThanOrEqualTo(tester.getTopRight(operand).dx),
          );
        }
        await tester.pump(const Duration(milliseconds: 8));
      }
      expect(seen, greaterThan(20));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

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

  group('no delays and no jumps', () {
    testWidgets('every tap shows the key going down, however quick', (
      tester,
    ) async {
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      // C also has a long press, which must not hold up the feedback.
      for (final symbol in [Keys.five, Keys.clear]) {
        final key = find.byWidgetPredicate(
          (widget) => widget is CalculatorKey && widget.symbol == symbol,
        );
        double width() => tester
            .getRect(
              find.descendant(
                of: key,
                matching: find.byType(AnimatedContainer),
              ),
            )
            .width;
        final resting = width();

        final finger = await tester.startGesture(tester.getCenter(key));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 40));
        expect(width(), lessThan(resting * 0.97), reason: symbol.value);
        await tester.pump(const Duration(seconds: 1));
        await finger.up();
        await tester.pumpAndSettle();
        expect(width(), moreOrLessEquals(resting), reason: symbol.value);

        // Over before the next frame, as on a trackpad.
        await tester.tap(key);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 60));
        expect(width(), lessThan(resting * 0.97), reason: symbol.value);
        await tester.pumpAndSettle();
        expect(width(), moreOrLessEquals(resting), reason: symbol.value);
      }
    });

    testWidgets('closing content gives up its room at once', (tester) async {
      var visible = true;
      late StateSetter update;
      await tester.pumpWidget(
        _wrapPage(
          Scaffold(
            body: Column(
              children: [
                StatefulBuilder(
                  builder: (_, setState) {
                    update = setState;
                    return AnimatedReveal(
                      visible: visible,
                      child: const SizedBox(height: 200),
                    );
                  },
                ),
                const Text('below'),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      double below() => tester.getTopLeft(find.text('below')).dy;
      final open = below();

      update(() => visible = false);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      expect(below(), lessThan(open - 40));
      await tester.pumpAndSettle();
      expect(below(), open - 200);
    });

    testWidgets('a dialog starts to leave at once', (tester) async {
      await tester.pumpWidget(_wrapPage(const Scaffold(body: Text('page'))));
      final context = tester.element(find.text('page'));
      unawaited(
        AppMotion.showDialog<void>(
          context: context,
          builder: (_) => const AlertDialog(content: Text('dialog')),
        ),
      );
      await tester.pumpAndSettle();
      Navigator.of(context, rootNavigator: true).pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      final fade = tester.widget<FadeTransition>(
        find
            .ancestor(
              of: find.byType(AlertDialog),
              matching: find.byType(FadeTransition),
            )
            .first,
      );
      expect(fade.opacity.value, lessThan(0.6));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets('a value replaced on its way in does not jump', (tester) async {
      var value = 'one';
      late StateSetter update;
      await tester.pumpWidget(
        _wrapPage(
          Scaffold(
            body: StatefulBuilder(
              builder: (_, setState) {
                update = setState;
                return AnimatedValueSwitcher(
                  valueKey: value,
                  child: Text(value, style: const TextStyle(fontSize: 60)),
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      double top(String text) => tester.getTopLeft(find.text(text)).dy;
      final resting = top('one');

      update(() => value = 'two');
      await tester.pump();
      expect(top('one'), moreOrLessEquals(resting));
      await tester.pump(const Duration(milliseconds: 20));
      final arriving = top('two');
      expect(arriving, greaterThan(resting));

      update(() => value = 'three');
      await tester.pump();
      expect(top('two'), moreOrLessEquals(arriving));
      await tester.pumpAndSettle();
      expect(find.text('two'), findsNothing);
      expect(top('three'), moreOrLessEquals(resting));
    });

    testWidgets('a new theme dissolves the picture of the old one', (
      tester,
    ) async {
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      final model = Provider.of<ThemeModel>(
        tester.element(find.byType(Calculator)),
        listen: false,
      );
      final picture = find.descendant(
        of: find.byType(ThemeCrossFade),
        matching: find.byType(RawImage),
      );

      model.switchTheme(9);
      await tester.pump();
      expect(tester.widget<RawImage>(picture).opacity!.value, 1);
      // Taps go to the app, not to the picture.
      await tester.tap(find.text('7'));
      await tester.pump(const Duration(milliseconds: 120));
      expect(
        tester.widget<RawImage>(picture).opacity!.value,
        inExclusiveRange(0, 1),
      );
      expect(tester.widget<Display>(find.byType(Display)).current, '7');
      await tester.pumpAndSettle();
      expect(picture, findsNothing);

      // Something else changing is no reason to fade.
      model.setLightThemeIndex(3);
      await tester.pump();
      expect(picture, findsNothing);

      // The system must not take its previews halfway.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      model.switchTheme(0);
      await tester.pump();
      expect(picture, findsNothing);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();

      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      await tester.pumpAndSettle();
      model.switchTheme(9);
      await tester.pump();
      expect(picture, findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('the sidebar makes room for a new calculation', (tester) async {
      addTearDown(tester.view.reset);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1200, 850);
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      Processor.rerunHistory('1 + 1');
      Processor.rerunHistory('2 + 2');
      await tester.pumpAndSettle();
      double top(String equation) => tester
          .getTopLeft(
            find.descendant(
              of: find.byType(HistorySheet),
              matching: find.text(equation),
            ),
          )
          .dy;
      final before = top('2 + 2 =');

      Processor.rerunHistory('3 + 3');
      await tester.pump();
      await tester.pump();
      expect(top('2 + 2 ='), lessThan(before + 4));
      await tester.pumpAndSettle();
      expect(top('2 + 2 ='), greaterThan(before + 50));
      expect(top('3 + 3 ='), moreOrLessEquals(before));
    });
  });

  group('changes that can be followed', () {
    testWidgets('a result grows out of its preview, and undoing reverses it', (
      tester,
    ) async {
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      for (final symbol in [Keys.two, Keys.add, Keys.three]) {
        await tester.tap(_keyOf(symbol));
      }
      await tester.pumpAndSettle();
      final preview = tester.getRect(_onDisplay('= 5'));

      await tester.tap(_keyOf(Keys.equals));
      await tester.pump();
      final start = tester.getRect(_onDisplay('5'));
      expect(start.width, lessThan(preview.width));
      await tester.pump(const Duration(milliseconds: 60));
      final growing = tester.getRect(_onDisplay('5'));
      await tester.pumpAndSettle();
      final result = tester.getRect(_onDisplay('5'));
      expect(result.width, greaterThan(preview.width));
      expect(growing.width, inExclusiveRange(start.width, result.width));
      expect(
        growing.center.dy,
        inExclusiveRange(result.center.dy, start.center.dy),
      );

      await tester.tap(find.byTooltip('Undo'));
      await tester.pump();
      expect(tester.getRect(_onDisplay('5')), rectMoreOrLessEquals(result));
      await tester.pump(const Duration(milliseconds: 120));
      expect(
        tester.getRect(_onDisplay('5')).width,
        inExclusiveRange(start.width, result.width),
      );
      await tester.pumpAndSettle();
      expect(_onDisplay('5'), findsNothing);
      expect(tester.getRect(_onDisplay('= 5')), preview);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a result starts exactly where its preview stands', (
      tester,
    ) async {
      addTearDown(tester.view.reset);
      tester.view.devicePixelRatio = 1;
      // The number is smaller than usual on the last two.
      for (final size in const [
        Size(390, 844),
        Size(320, 568),
        Size(844, 390),
      ]) {
        tester.view.physicalSize = size;
        Processor.clearAll();
        await tester.pumpWidget(CalculatorApp(key: ValueKey(size)));
        await tester.pumpAndSettle();
        for (final symbol in [Keys.two, Keys.add, Keys.three]) {
          await tester.tap(_keyOf(symbol));
        }
        await tester.pumpAndSettle();
        final preview = tester.getRect(_onDisplay('= 5'));

        await tester.tap(_keyOf(Keys.equals));
        await tester.pump();
        final start = tester.getRect(_onDisplay('5'));
        expect(start.center.dy, closeTo(preview.center.dy, 0.5));
        expect(start.right, closeTo(preview.right, 0.5));
        // All characters are equally wide in the font of the tests.
        expect(start.width, closeTo(preview.width / 3, 0.5));
        await tester.pumpAndSettle();
      }
    });

    testWidgets('a tapped theme spreads from that spot', (tester) async {
      var color = Colors.white;
      await tester.pumpWidget(
        _wrapPage(
          StatefulBuilder(
            builder: (_, setState) => ThemeCrossFade(
              theme: color,
              child: GestureDetector(
                onTap: () => setState(() => color = Colors.black),
                child: ColoredBox(color: color),
              ),
            ),
          ),
        ),
      );
      const spot = Offset(100, 200);
      await tester.tapAt(spot);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));
      final old = tester
          .widget<ClipPath>(
            find.descendant(
              of: find.byType(ThemeCrossFade),
              matching: find.byType(ClipPath),
            ),
          )
          .clipper!
          .getClip(const Size(800, 600));
      expect(old.contains(spot), isFalse);
      expect(old.contains(const Offset(790, 590)), isTrue);
      await tester.pumpAndSettle();
      expect(find.byType(RawImage), findsNothing);
    });

    testWidgets('a copy button shows a check mark for a moment', (
      tester,
    ) async {
      addTearDown(tester.view.reset);
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(1200, 850);
      final messenger = tester.binding.defaultBinaryMessenger;
      var works = true;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData' && !works) {
          throw PlatformException(code: 'unavailable');
        }
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      Processor.rerunHistory('1 + 1');
      Processor.rerunHistory('2 + 2');
      Processor.useResult(7);
      await tester.pumpAndSettle();
      final check = find.byIcon(Icons.check);
      Finder buttonIn(Finder place) =>
          find.descendant(of: place, matching: find.byType(CopyIcon));
      final onDisplay = buttonIn(
        find.byKey(const ValueKey('display-clipboard-actions')),
      );
      final rows = buttonIn(
        find.descendant(
          of: find.byType(HistorySheet),
          matching: find.byTooltip('Copy calculation'),
        ),
      );
      expect(rows, findsNWidgets(2));

      // Only the one that was pressed.
      for (final button in [onDisplay, rows.first, rows.last]) {
        await tester.tap(button);
        await tester.pump();
        await tester.pump(AppMotion.medium);
        expect(check, findsOneWidget);
        expect(find.descendant(of: button, matching: check), findsOneWidget);
        await tester.pump(ClipboardHelper.messageDuration);
        await tester.pumpAndSettle();
        expect(check, findsNothing);
      }

      // What has been copied is gone.
      await tester.tap(onDisplay);
      await tester.pump(AppMotion.medium);
      expect(check, findsOneWidget);
      Processor.useResult(8);
      await tester.pumpAndSettle();
      expect(check, findsNothing);

      works = false;
      await tester.tap(onDisplay);
      await tester.pump(AppMotion.medium);
      expect(check, findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('the check mark is enough where the system shows the copy', (
      tester,
    ) async {
      final messenger = tester.binding.defaultBinaryMessenger;
      const channel = MethodChannel('com.appsbay.simple_calculator/clipboard');
      messenger
        ..setMockMethodCallHandler(SystemChannels.platform, (_) async => null)
        ..setMockMethodCallHandler(channel, (_) async => true);
      addTearDown(() {
        messenger
          ..setMockMethodCallHandler(SystemChannels.platform, null)
          ..setMockMethodCallHandler(channel, null);
        ClipboardHelper.shownBySystem = false;
      });
      await tester.pumpWidget(const CalculatorApp());
      Processor.useResult(7);
      await tester.pumpAndSettle();

      await ClipboardHelper.init();
      await tester.tap(
        find.descendant(
          of: find.byKey(const ValueKey('display-clipboard-actions')),
          matching: find.byType(CopyIcon),
        ),
      );
      await tester.pump();
      await tester.pump(AppMotion.medium);
      expect(find.byIcon(Icons.check), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);

      // This says more than that something was copied.
      final display = tester.element(find.byType(Display));
      await ClipboardHelper.copy(display, 'link', confirmation: 'Link copied');
      await tester.pump();
      expect(find.text('Link copied'), findsOneWidget);
      await tester.pumpAndSettle(const Duration(seconds: 2));
    });

    testWidgets('undo and redo turn their icon when they are pressed', (
      tester,
    ) async {
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      await tester.tap(_keyOf(Keys.five));
      await tester.pumpAndSettle();
      Future<double> turnsAfter(
        String button,
        Future<void> Function(Finder) press,
      ) async {
        final icon = find.byTooltip(button);
        await press(icon);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 80));
        final turns = tester
            .widget<RotationTransition>(
              find
                  .ancestor(of: icon, matching: find.byType(RotationTransition))
                  .first,
            )
            .turns
            .value;
        await tester.pumpAndSettle();
        return turns;
      }

      Future<void> slideOff(Finder button) async {
        final finger = await tester.startGesture(tester.getCenter(button));
        await finger.moveBy(const Offset(0, 120));
        await finger.up();
      }

      expect(await turnsAfter('Undo', slideOff), 0);
      expect(await turnsAfter('Redo', tester.tap), 0);
      expect(await turnsAfter('Undo', tester.tap), lessThan(-0.05));
      expect(await turnsAfter('Undo', tester.tap), 0);
      expect(await turnsAfter('Redo', tester.tap), greaterThan(0.05));
    });

    testWidgets('swapping makes both choices trade places', (tester) async {
      addTearDown(tester.view.reset);
      tester.view.devicePixelRatio = 1;
      for (final (size, page, from, to) in [
        (
          const Size(400, 900),
          const UnitConverterPage(),
          'Metres (m)',
          'Feet (ft)',
        ),
        (
          const Size(1000, 900),
          const CurrencyConverterPage(),
          'USD (\$) — US Dollar',
          'EUR (€) — Euro',
        ),
      ]) {
        tester.view.physicalSize = size;
        await pumpPage(tester, page);
        Offset place(String choice) => tester.getCenter(find.text(choice));
        final before = (place(from), place(to));

        await tester.tap(find.byTooltip('Swap units'));
        await tester.pump();
        expect((place(from), place(to)), before);
        await tester.pump(const Duration(milliseconds: 60));
        final halfway = place(from);
        await tester.pumpAndSettle();
        expect(
          (place(from) - before.$2).distance,
          lessThan((halfway - before.$2).distance),
          reason: from,
        );
        expect((place(from) - before.$2).dy.abs(), lessThan(1), reason: from);
        expect((place(to) - before.$1).dy.abs(), lessThan(1), reason: to);
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('a screen reader finds what has moved in its new place', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      var moved = false;
      late StateSetter update;
      await tester.pumpWidget(
        _wrapPage(
          StatefulBuilder(
            builder: (_, setState) {
              update = setState;
              return Column(
                children: [
                  SizedBox(height: moved ? 200 : 0),
                  SlideToPlace(
                    trigger: moved,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text('button'),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      );
      final button = find.byType(TextButton);
      expect(_spokenCenter(tester, button), tester.getCenter(button));
      update(() => moved = true);
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(button).dy, 200);
      expect(_spokenCenter(tester, button), tester.getCenter(button));
      semantics.dispose();
    });

    testWidgets('a column makes room for a child and closes its gap', (
      tester,
    ) async {
      var letters = 'abc';
      late StateSetter update;
      Future<void> show({required bool disableAnimations}) => tester.pumpWidget(
        _wrapPage(
          SingleChildScrollView(
            child: StatefulBuilder(
              builder: (_, setState) {
                update = setState;
                return AnimatedColumn(
                  children: [
                    for (final letter in letters.split(''))
                      SizedBox(
                        key: ValueKey(letter),
                        height: 100,
                        child: Text(letter),
                      ),
                  ],
                );
              },
            ),
          ),
          disableAnimations: disableAnimations,
        ),
      );
      double top(String letter) => tester.getTopLeft(find.text(letter)).dy;
      Future<void> change(String value) async {
        update(() => letters = value);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 60));
      }

      await show(disableAnimations: false);
      expect(top('c'), 200);

      await change('ac');
      expect(find.text('b'), findsOneWidget);
      expect(top('c'), inExclusiveRange(100, 200));
      await tester.pumpAndSettle();
      expect(find.text('b'), findsNothing);
      expect(top('c'), 100);

      await change('xac');
      expect(top('a'), inExclusiveRange(0, 100));
      await tester.pumpAndSettle();
      expect(top('a'), 100);

      // Back before it was gone.
      await change('ac');
      await change('xac');
      await tester.pumpAndSettle();
      expect([top('x'), top('a'), top('c')], [0, 100, 200]);

      await show(disableAnimations: true);
      update(() => letters = 'cd');
      await tester.pump();
      expect(find.text('a'), findsNothing);
      expect([top('c'), top('d')], [0, 100]);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a deleted calculation closes its gap, and undo opens it', (
      tester,
    ) async {
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      addTearDown(tester.view.reset);
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(1200, 850);
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      for (var i = 1; i <= 40; i++) {
        Processor.rerunHistory('$i + 0');
      }
      await tester.pumpAndSettle();
      Finder inHistory(String text) => find.descendant(
        of: find.byType(HistorySheet),
        matching: find.text(text),
      );
      double top(int number) =>
          tester.getTopLeft(inHistory('$number + 0 =')).dy;
      Future<void> delete(int row) async {
        await tester.tap(find.byTooltip('Calculation actions').at(row));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Delete calculation'));
        await tester.pump();
      }

      final (second, third) = (top(39), top(38));
      await delete(1);
      // It is gone at once, only its row takes a moment.
      expect(Processor.historyLog, hasLength(39));
      await tester.pump(const Duration(milliseconds: 100));
      expect(inHistory('39 + 0 ='), findsOneWidget);
      expect(top(38), inExclusiveRange(second, third));
      await tester.pumpAndSettle();
      expect(inHistory('39 + 0 ='), findsNothing);
      expect(top(38), second);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect((top(39), top(38)), (second, third));

      // Scrolled away before the gap is closed.
      await delete(1);
      final list = tester.state<ScrollableState>(
        find
            .descendant(
              of: find.byType(HistorySheet),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      list.position.jumpTo(list.position.maxScrollExtent);
      await tester.pumpAndSettle();
      list.position.jumpTo(0);
      await tester.pumpAndSettle();
      expect(inHistory('39 + 0 ='), findsNothing);
      expect(top(38), moreOrLessEquals(second, epsilon: 0.1));

      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      await tester.pumpAndSettle();
      await delete(1);
      await tester.pump();
      expect(inHistory('38 + 0 ='), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a calculation that is swiped away closes its gap at once', (
      tester,
    ) async {
      addTearDown(tester.view.reset);
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(1200, 850);
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      for (var i = 1; i <= 3; i++) {
        Processor.rerunHistory('$i + 0');
      }
      await tester.pumpAndSettle();
      Finder row(int number) => find.descendant(
        of: find.byType(HistorySheet),
        matching: find.text('$number + 0 ='),
      );
      Future<void> swipeAway() async {
        await tester.fling(row(2), const Offset(-300, 0), 1500);
        while (Processor.historyLog.length == 3) {
          await tester.pump(const Duration(milliseconds: 16));
        }
        await tester.pump();
      }

      final place = tester.getTopLeft(row(2));
      final next = tester.getTopLeft(row(1));
      await swipeAway();
      expect(tester.getTopLeft(row(1)), next);
      await tester.pump(const Duration(milliseconds: 60));
      expect(
        tester.getTopLeft(row(1)).dy,
        inExclusiveRange(place.dy, next.dy - 10),
      );
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(row(1)), place);
      expect(row(2), findsNothing);
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(row(2)), place);

      // Undone before the row is gone.
      await swipeAway();
      await tester.pump(const Duration(milliseconds: 60));
      tester.widget<SnackBarAction>(find.byType(SnackBarAction)).onPressed();
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(row(2)), place);
      expect(tester.getTopLeft(row(1)), next);
      expect(tester.takeException(), isNull);
    });

    testWidgets('the heading of a day leaves with its last calculation', (
      tester,
    ) async {
      addTearDown(tester.view.reset);
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(1200, 850);
      final now = DateTime.now();
      await HistoryStorage.instance.save([
        for (final (id, daysAgo) in [(4, 0), (3, 0), (2, 1), (1, 9)])
          StoredCalculation(
            id: id,
            equation: '$id + 0 =',
            result: '$id',
            timestampMs: DateTime(
              now.year,
              now.month,
              now.day - daysAgo,
            ).millisecondsSinceEpoch,
          ),
      ]);
      Processor.restoreHistory();
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      Finder row(int number) => find.descendant(
        of: find.byType(HistorySheet),
        matching: find.text('$number + 0 ='),
      );
      double top(int number) => tester.getTopLeft(row(number)).dy;

      /// Deletes a row and gives the place of the [other] one just before the
      /// gap is closed.
      Future<double> delete(int number, {required int other}) async {
        final index = Processor.historyLog.indexWhere(
          (entry) => entry.id == number,
        );
        await tester.tap(find.byTooltip('Calculation actions').at(index));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Delete calculation'));
        await tester.pump();
        var place = double.nan;
        while (row(number).evaluate().isNotEmpty) {
          place = top(other);
          await tester.pump(const Duration(milliseconds: 4));
        }
        await tester.pumpAndSettle();
        return place;
      }

      for (final day in ['Today', 'Yesterday', 'Earlier']) {
        expect(
          tester.getTopLeft(find.text(day)).dx,
          tester.getTopLeft(find.byType(HistorySheet)).dx + 20,
        );
      }
      final place = await delete(2, other: 1);
      expect(find.text('Yesterday'), findsNothing);
      expect(place, moreOrLessEquals(top(1), epsilon: 3));

      // A single calculation has no heading, whichever of the two is left.
      await delete(1, other: 4);
      final (first, second) = (top(4), top(3));
      for (final (number, other) in [(4, 3), (3, 4)]) {
        final place = await delete(number, other: other);
        expect(find.text('Today'), findsNothing);
        expect(top(other), lessThan(first - 20));
        expect(place, moreOrLessEquals(top(other), epsilon: 3));

        final single = top(other);
        await tester.tap(find.text('Undo'));
        await tester.pump();
        await tester.pump();
        expect(top(other), moreOrLessEquals(single, epsilon: 3));
        await tester.pumpAndSettle();
        expect((top(4), top(3)), (first, second));
        expect(find.text('Today'), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('the totals open with the second calculation and close again', (
      tester,
    ) async {
      addTearDown(tester.view.reset);
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(1200, 850);
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      final totals = find.byKey(const ValueKey('history-visible-sum'));
      double height() => tester
          .getSize(
            find
                .ancestor(of: totals, matching: find.byType(AnimatedReveal))
                .first,
          )
          .height;

      Processor.rerunHistory('1 + 0');
      await tester.pumpAndSettle();
      expect(totals, findsNothing);
      Processor.rerunHistory('2 + 0');
      await tester.pump();
      // It is still without any height here.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      final opening = height();
      await tester.pumpAndSettle();
      final full = height();
      expect(opening, inExclusiveRange(0, full));

      Processor.removeHistoryEntry(Processor.historyLog.first.id);
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      expect(height(), inExclusiveRange(0, full));
      await tester.pumpAndSettle();
      expect(totals, findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a chip goes straight from one color to the other', (
      tester,
    ) async {
      var selected = 'one';
      await pumpPage(
        tester,
        Scaffold(
          body: StatefulBuilder(
            builder: (_, setState) => ChipGroup(
              children: [
                for (final name in ['one', 'two'])
                  ChoiceChip(
                    label: Text(name),
                    selected: name == selected,
                    onSelected: (_) => setState(() => selected = name),
                  ),
              ],
            ),
          ),
        ),
      );
      Color fill(String name) {
        final ink = tester.widget<Ink>(
          find.ancestor(of: find.text(name), matching: find.byType(Ink)),
        );
        return (ink.decoration! as ShapeDecoration).color!;
      }

      List<double> channels(Color color) => [
        color.a,
        color.r,
        color.g,
        color.b,
      ];
      final on = channels(fill('one'));
      final off = channels(fill('two'));
      expect(on, isNot(off));

      await tester.tap(find.text('two'));
      for (var frame = 0; frame < 20; frame++) {
        await tester.pump(const Duration(milliseconds: 16));
        for (final name in ['one', 'two']) {
          for (final (i, value) in channels(fill(name)).indexed) {
            expect(
              value,
              inInclusiveRange(
                (on[i] < off[i] ? on[i] : off[i]) - 0.01,
                (on[i] < off[i] ? off[i] : on[i]) + 0.01,
              ),
              reason: '$name in frame $frame',
            );
          }
        }
      }
      expect(channels(fill('one')), off);
      expect(channels(fill('two')), on);
    });

    testWidgets('a tab replaces the other and closes its keypad', (
      tester,
    ) async {
      await openTool(tester, 'Loan and interest');
      final loan = find.byKey(const ValueKey('loan-principal-field'));
      final compound = find.byKey(const ValueKey('compound-starting-field'));
      final keypad = find.byKey(const ValueKey('tool-keypad-done'));
      await tester.tap(loan);
      await tester.pumpAndSettle();
      expect(keypad, findsOneWidget);

      await tester.tap(find.text('Compound'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      expect(loan.hitTestable(), findsNothing);
      expect(compound, findsOneWidget);
      final arriving = tester.getTopLeft(compound).dx;
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(compound).dx, lessThan(arriving));
      expect(loan, findsNothing);
      expect(keypad, findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('pages and tabs do not show through each other', (
      tester,
    ) async {
      Future<void> expectInTurn(Finder old, Finder next) async {
        await tester.pump();
        expect(_opacity(tester, old), greaterThan(0.5));
        for (var i = 0; i < 20; i++) {
          await tester.pump(const Duration(milliseconds: 16));
          expect(
            math.min(_opacity(tester, old), _opacity(tester, next)),
            lessThan(0.3),
          );
        }
        await tester.pumpAndSettle();
        expect(_opacity(tester, next), 1);
      }

      final display = find.byType(Display);
      final tools = find.text('Shopping & dining');
      final loan = find.byKey(const ValueKey('loan-principal-field'));
      final compound = find.byKey(const ValueKey('compound-starting-field'));
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Everyday tools'));
      await expectInTurn(display, tools);
      await tester.ensureVisible(find.text('Loan and interest'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Loan and interest'));
      await expectInTurn(find.text('Finance & business'), loan);
      await tester.tap(find.text('Compound'));
      await expectInTurn(loan, compound);
      await tester.tap(find.byType(BackButton));
      await expectInTurn(compound, find.text('Finance & business'));
      await tester.tap(find.byType(BackButton));
      await expectInTurn(find.text('Finance & business'), display);
    });

    testWidgets('what is revealed is as wide as without the animation', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapPage(
          const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AnimatedReveal(visible: true, child: Text('revealed')),
              AnimatedTabContent(second: false, child: Text('tab')),
            ],
          ),
        ),
      );
      expect(tester.getSize(find.text('revealed')).width, 800);
      expect(tester.getSize(find.text('tab')).width, 800);
    });
  });
}
