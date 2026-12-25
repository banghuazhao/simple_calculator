import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/display.dart';
import 'package:simple_calculator/main.dart';
import 'package:simple_calculator/premium/custom_theme_page.dart';
import 'package:simple_calculator/premium/formula_storage.dart';
import 'package:simple_calculator/premium/formulas_page.dart';
import 'package:simple_calculator/premium/premium_controller.dart';
import 'package:simple_calculator/premium/premium_page.dart';
import 'package:simple_calculator/premium/programmer_page.dart';
import 'package:simple_calculator/premium/scientific_graph_page.dart';
import 'package:simple_calculator/premium/scientific_page.dart';
import 'package:simple_calculator/util/quick_actions_service.dart';
import 'package:simple_calculator/util/storage_manager.dart';

class _FakeStore implements PremiumStore {
  _FakeStore({this.entitlement, this.outcome});

  static const price = '9,99\u00a0€';
  final updates = StreamController<bool>.broadcast();
  final Future<bool>? entitlement;
  final Future<PremiumOutcome>? outcome;

  @override
  Stream<bool> get entitlementUpdates => updates.stream;

  @override
  Future<bool> currentEntitlement() async => await entitlement ?? false;

  @override
  Future<String?> loadPrice() async => price;

  @override
  Future<PremiumOutcome> purchase() async =>
      await outcome ?? PremiumOutcome.purchased;

  @override
  Future<PremiumOutcome> restore() async => PremiumOutcome.notPurchased;
}

void main() {
  testWidgets('Mac restores its Premium purchase and stays ad-free', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    const methods = MethodChannel('simple_calculator/premium');
    const events = MethodChannel('simple_calculator/premium_entitlement');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(methods, (call) async {
      return switch (call.method) {
        'currentEntitlement' => false,
        'price' => _FakeStore.price,
        'restore' => 'restored',
        _ => throw MissingPluginException(),
      };
    });
    messenger.setMockMethodCallHandler(events, (call) async => null);
    addTearDown(() {
      messenger.setMockMethodCallHandler(methods, null);
      messenger.setMockMethodCallHandler(events, null);
    });
    final controller = PremiumController();
    addTearDown(controller.dispose);
    await controller.initialize();
    await controller.loadProduct();

    expect(controller.isSupported, isTrue);
    expect(controller.isPremium, isFalse);
    expect(controller.allowsAds, isFalse);
    await tester.pumpWidget(CalculatorApp(premiumController: controller));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SwiftSum Premium'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'A one-time purchase unlocks every tool below.',
      ),
      findsOneWidget,
    );
    expect(find.text('Ad-free calculator'), findsNothing);
    expect(find.text('Buy Premium · ${_FakeStore.price}'), findsOneWidget);
    await tester.tap(find.text('Restore purchases'));
    await tester.pumpAndSettle();

    expect(controller.isPremium, isTrue);
    expect(controller.allowsAds, isFalse);
    expect(find.text('Premium is active.'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Premium purchase restored.'),
      120,
      scrollable: find.descendant(
        of: find.byType(PremiumPage),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(find.widgetWithText(ListTile, 'Scientific calculator'));
    await tester.pumpAndSettle();
    expect(find.byType(ScientificPage), findsOneWidget);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(controller.isPremium, isFalse);
    expect(find.byType(ScientificPage), findsNothing);
  }, variant: const TargetPlatformVariant({TargetPlatform.macOS}));

  testWidgets('Premium purchase unlocks tools until entitlement is revoked', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    final store = _FakeStore();
    final controller = PremiumController(store: store, supported: true);
    addTearDown(() async {
      controller.dispose();
      await store.updates.close();
    });
    await controller.initialize();
    await controller.loadProduct();

    await tester.pumpWidget(CalculatorApp(premiumController: controller));
    await tester.pumpAndSettle();
    final premiumTools = find.byTooltip('Premium tools');
    expect(premiumTools, findsNothing);
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SwiftSum Premium'));
    await tester.pumpAndSettle();

    final scientific = find.widgetWithText(ListTile, 'Scientific calculator');
    final formulas = find.widgetWithText(ListTile, 'Reusable formulas');
    final buy = find.text('Buy Premium · ${_FakeStore.price}');
    final hint = find.text('Tap a tool to preview it.');
    final lastTool = find.widgetWithText(ListTile, 'Custom theme');
    expect(
      find.text(
        'A one-time purchase unlocks every tool below and removes ads.',
      ),
      findsOneWidget,
    );
    expect(hint, findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(PremiumTool.values.length));
    expect(controller.allowsAds, isTrue);

    addTearDown(() => tester.binding.setSurfaceSize(null));
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.binding.setSurfaceSize(const Size(375, 667));
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    await tester.pumpAndSettle();
    final premiumScroll = find.descendant(
      of: find.byType(PremiumPage),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(buy, -120, scrollable: premiumScroll);
    await tester.pumpAndSettle();
    expect(buy.hitTestable(), findsOneWidget);
    final restore = find.text('Restore purchases');
    await tester.scrollUntilVisible(restore, 120, scrollable: premiumScroll);
    await tester.pumpAndSettle();
    expect(restore.hitTestable(), findsOneWidget);
    await tester.scrollUntilVisible(lastTool, 120, scrollable: premiumScroll);
    await tester.pumpAndSettle();
    expect(lastTool.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.binding.setSurfaceSize(null);
    tester.platformDispatcher.clearTextScaleFactorTestValue();
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(buy, -120, scrollable: premiumScroll);
    await tester.pumpAndSettle();
    await tester.tap(buy);
    await tester.pumpAndSettle();
    final active = find.text('Premium is active.');
    await tester.scrollUntilVisible(active, -120, scrollable: premiumScroll);
    expect(active, findsOneWidget);
    expect(buy, findsNothing);
    expect(hint, findsNothing);
    expect(controller.isPremium, isTrue);
    expect(controller.allowsAds, isFalse);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(premiumTools);
    await tester.pumpAndSettle();
    expect(find.byType(PremiumPage), findsOneWidget);

    await tester.tap(scientific);
    await tester.pumpAndSettle();
    expect(find.byType(ScientificPage), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(formulas);
    await tester.pumpAndSettle();
    expect(find.byType(FormulasPage), findsOneWidget);
    await tester.tap(find.text('New formula'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('formula-name')), 'Draft');
    await tester.enterText(
      find.byKey(const ValueKey('formula-expression')),
      '2+2',
    );
    await tester.pumpAndSettle();

    store.updates.add(false);
    // An already visible Save button must respect a revocation received before
    // Flutter has rendered the updated route.
    await tester.idle();
    expect(controller.isPremium, isFalse);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('formula-name')), findsNothing);
    expect(find.byType(FormulasPage), findsNothing);
    expect(find.byType(PremiumPage), findsOneWidget);
    expect(hint, findsOneWidget);
    expect(FormulaStorage.instance.load(), isEmpty);
    expect(controller.allowsAds, isTrue);
    Navigator.of(
      tester.element(find.byType(PremiumPage)),
    ).popUntil((route) => route.isFirst);
    await tester.pumpAndSettle();
    expect(premiumTools, findsNothing);
    expect(tester.takeException(), isNull);
  });

  final tools = <String, Type>{
    'Scientific calculator': ScientificPage,
    'Graph': ScientificGraphPage,
    'Programmer base converter': ProgrammerPage,
    'Reusable formulas': FormulaSamplePage,
    'Custom theme': CustomThemePage,
  };

  for (final (size, textScale) in [
    (const Size(393, 852), 1.0),
    (const Size(320, 568), 2.0),
    (const Size(852, 393), 1.0),
    (const Size(1024, 768), 1.0),
  ]) {
    testWidgets('every tool has a preview that cannot be used, $size', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      await StorageManager.init();
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = size;
      tester.platformDispatcher.textScaleFactorTestValue = textScale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final controller = PremiumController(
        store: _FakeStore(),
        supported: true,
      );
      addTearDown(controller.dispose);
      await controller.initialize();
      await controller.loadProduct();
      await tester.pumpWidget(CalculatorApp(premiumController: controller));
      await tester.pumpAndSettle();
      unawaited(
        Navigator.of(tester.element(find.byType(Display))).push(
          MaterialPageRoute<void>(builder: (_) => const PremiumPage()),
        ),
      );
      await tester.pumpAndSettle();

      for (final MapEntry(key: name, value: page) in tools.entries) {
        final tile = find.widgetWithText(ListTile, name);
        await tester.scrollUntilVisible(
          tile,
          60,
          scrollable: find.descendant(
            of: find.byType(PremiumPage),
            matching: find.byType(Scrollable),
          ),
        );
        await tester.ensureVisible(tile);
        await tester.pumpAndSettle();
        await tester.tap(tile);
        await tester.pumpAndSettle();
        final sample = find.byType(page);
        expect(sample, findsOneWidget, reason: name);
        expect(sample.hitTestable(), findsNothing, reason: name);
        final picture = tester.getRect(sample);
        expect(picture.width, greaterThan(120), reason: name);
        expect(picture.height, greaterThan(200), reason: name);
        await tester.tapAt(picture.center);
        await tester.pumpAndSettle();
        expect(sample, findsOneWidget, reason: name);
        expect(tester.testTextInput.isVisible, isFalse, reason: name);
        final buy = find.descendant(
          of: find.byType(BottomSheet),
          matching: find.text('Buy Premium · ${_FakeStore.price}'),
        );
        await tester.ensureVisible(buy);
        await tester.pumpAndSettle();
        expect(buy.hitTestable(), findsOneWidget, reason: name);
        expect(tester.takeException(), isNull, reason: name);
        Navigator.of(tester.element(buy)).pop();
        await tester.pumpAndSettle();
        expect(sample, findsNothing, reason: name);
        expect(controller.isPremium, isFalse);
      }
      expect(FormulaStorage.instance.load(), isEmpty);
    });
  }

  testWidgets('waiting for the store moves nothing on the page', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    final outcome = Completer<PremiumOutcome>();
    final controller = PremiumController(
      store: _FakeStore(outcome: outcome.future),
      supported: true,
    );
    addTearDown(controller.dispose);
    await controller.initialize();
    await controller.loadProduct();
    await tester.pumpWidget(CalculatorApp(premiumController: controller));
    await tester.pumpAndSettle();
    unawaited(
      Navigator.of(tester.element(find.byType(Display)))
          .push(MaterialPageRoute<void>(builder: (_) => const PremiumPage())),
    );
    await tester.pumpAndSettle();
    final buy = find.text('Buy Premium · ${_FakeStore.price}');
    final button = find.ancestor(
      of: buy,
      matching: find.bySubtype<FilledButton>(),
    );
    List<Rect> places() => [
      tester.getRect(button),
      tester.getRect(find.text('Restore purchases')),
      tester.getRect(find.widgetWithText(ListTile, 'Scientific calculator')),
    ];
    final before = places();

    await tester.tap(buy);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.descendant(
        of: button,
        matching: find.byType(CircularProgressIndicator),
      ),
      findsOneWidget,
    );
    expect(tester.widget<FilledButton>(button).onPressed, isNull);
    expect(places(), before);

    outcome.complete(PremiumOutcome.cancelled);
    await tester.pumpAndSettle();
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(tester.widget<FilledButton>(button).onPressed, isNotNull);
  });

  testWidgets('buying from a preview unlocks every tool', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    final controller = PremiumController(store: _FakeStore(), supported: true);
    addTearDown(controller.dispose);
    await controller.initialize();
    await controller.loadProduct();
    await tester.pumpWidget(CalculatorApp(premiumController: controller));
    await tester.pumpAndSettle();
    unawaited(
      Navigator.of(tester.element(find.byType(Display)))
          .push(MaterialPageRoute<void>(builder: (_) => const PremiumPage())),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Graph'));
    await tester.pumpAndSettle();
    final buy = find.descendant(
      of: find.byType(BottomSheet),
      matching: find.text('Buy Premium · ${_FakeStore.price}'),
    );
    await tester.ensureVisible(buy);
    await tester.pumpAndSettle();
    await tester.tap(buy);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text('Premium is active.'), findsOneWidget);

    for (final MapEntry(key: name, value: page) in {
      ...tools,
      'Reusable formulas': FormulasPage,
    }.entries) {
      final tile = find.widgetWithText(ListTile, name);
      await tester.ensureVisible(tile);
      await tester.pumpAndSettle();
      await tester.tap(tile);
      await tester.pumpAndSettle();
      expect(find.byType(page), findsOneWidget, reason: name);
      expect(find.byType(BottomSheet), findsNothing, reason: name);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('the scientific shortcut opens the tool once it is bought', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    for (final active in [true, false]) {
      final answer = Completer<bool>();
      final controller = PremiumController(
        store: _FakeStore(entitlement: answer.future),
        supported: true,
      );
      unawaited(controller.initialize());
      await tester.pumpWidget(
        CalculatorApp(key: UniqueKey(), premiumController: controller),
      );
      await tester.pump(const Duration(seconds: 1));

      // Like a cold start from the shortcut: the store has not answered yet.
      QuickActionsService.instance.dispatch(
        QuickActionsService.actionScientific,
      );
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(PremiumPage), findsNothing);
      expect(find.byType(ScientificPage), findsNothing);
      answer.complete(active);
      await tester.pumpAndSettle();
      expect(
        find.byType(ScientificPage),
        active ? findsOneWidget : findsNothing,
      );
      expect(find.byType(PremiumPage), active ? findsNothing : findsOneWidget);
      if (active) {
        await tester.pageBack();
        await tester.pumpAndSettle();
        expect(find.byType(PremiumPage), findsNothing);
        expect(find.byType(Display), findsOneWidget);
      }
      await tester.pumpWidget(const SizedBox.shrink());
      controller.dispose();
    }
  });

  testWidgets('what is for buyers folds away once Premium is active', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    final store = _FakeStore();
    final controller = PremiumController(store: store, supported: true);
    addTearDown(controller.dispose);
    await controller.initialize();
    await tester.pumpWidget(CalculatorApp(premiumController: controller));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SwiftSum Premium'));
    await tester.pumpAndSettle();
    final buy = find.textContaining(_FakeStore.price);
    final hint = find.text('Tap a tool to preview it.');
    double top() => tester.getTopLeft(find.text('Graph')).dy;
    expect(buy, findsOneWidget);
    expect(hint, findsOneWidget);
    final before = top();

    store.updates.add(true);
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    final folding = top();
    await tester.pumpAndSettle();
    expect(find.text('Premium is active.'), findsOneWidget);
    expect(buy, findsNothing);
    expect(hint, findsNothing);
    expect(folding, inExclusiveRange(top(), before));
    expect(tester.takeException(), isNull);
  });
}
