import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/display.dart';
import 'package:simple_calculator/everyday_tools_page.dart';
import 'package:simple_calculator/main.dart';
import 'package:simple_calculator/more_page.dart';
import 'package:simple_calculator/premium/premium_controller.dart';
import 'package:simple_calculator/premium/premium_page.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/util/page_heroes.dart';
import 'package:simple_calculator/util/page_widgets.dart';
import 'package:simple_calculator/util/storage_manager.dart';

import 'support/tool_harness.dart';

/// Premium has been bought here.
class _Store implements PremiumStore {
  @override
  Stream<bool> get entitlementUpdates => const Stream.empty();

  @override
  Future<bool> currentEntitlement() async => true;

  @override
  Future<String?> loadPrice() async => null;

  @override
  Future<PremiumOutcome> purchase() async => PremiumOutcome.purchased;

  @override
  Future<PremiumOutcome> restore() async => PremiumOutcome.restored;
}

Future<void> _startApp(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  await StorageManager.init();
  Processor.clearHistory();
  Processor.clearAll();
  final premium = PremiumController(store: _Store(), supported: true);
  addTearDown(premium.dispose);
  await premium.initialize();
  await tester.pumpWidget(CalculatorApp(premiumController: premium));
  await tester.pumpAndSettle();
}

/// Taps something that opens or closes a page and stops on the way there.
Future<void> _tapAndStopHalfway(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
}

/// Shown, not typed into a field.
Finder _text(String text) =>
    find.byWidgetPredicate((widget) => widget is Text && widget.data == text);

Finder _onDisplay(String text) =>
    find.descendant(of: find.byType(Display), matching: _text(text));

void main() {
  const billIcon = Icons.receipt_long_outlined;
  const bill = 'Tip and bill splitter';

  testWidgets("a tool's icon moves into the title of its page and back", (
    tester,
  ) async {
    await _startApp(tester);
    await tester.tap(find.byTooltip('Everyday tools'));
    await tester.pumpAndSettle();
    final icon = find.byIcon(billIcon);
    final inList = tester.getRect(icon);

    // There is only one of them, the one on its way.
    await _tapAndStopHalfway(tester, find.text(bill));
    final leaving = tester.getRect(icon);
    await tester.pumpAndSettle();
    final inTitle = tester.getRect(icon);
    expect(inTitle.center.dy, lessThan(kToolbarHeight));
    expect(inTitle.width, lessThan(inList.width));
    expect(
      leaving.center.dy,
      inExclusiveRange(inTitle.center.dy, inList.center.dy),
    );
    expect(leaving.width, inExclusiveRange(inTitle.width, inList.width));

    await _tapAndStopHalfway(tester, find.byType(BackButton));
    expect(
      tester.getCenter(icon).dy,
      inExclusiveRange(inTitle.center.dy, inList.center.dy),
    );
    await tester.pumpAndSettle();
    expect(tester.getRect(icon), inList);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the icon follows a page that is swiped back', (tester) async {
    await _startApp(tester);
    await tester.tap(find.byTooltip('Everyday tools'));
    await tester.pumpAndSettle();
    final icon = find.byIcon(billIcon);
    final inList = tester.getCenter(icon).dy;
    await tester.tap(find.text(bill));
    await tester.pumpAndSettle();
    final inTitle = tester.getCenter(icon).dy;

    Future<double> drag(TestGesture finger, double distance) async {
      await finger.moveBy(Offset(distance, 0));
      await tester.pump();
      await tester.pump();
      return tester.getCenter(icon).dy;
    }

    var finger = await tester.startGesture(const Offset(4, 400));
    await drag(finger, 40);
    final far = await drag(finger, 360);
    expect(far, inExclusiveRange(inTitle, inList));
    expect(await drag(finger, -200), inExclusiveRange(inTitle, far));
    await finger.up();
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsOneWidget);
    expect(tester.getCenter(icon).dy, inTitle);

    finger = await tester.startGesture(const Offset(4, 400));
    await drag(finger, 40);
    await drag(finger, 600);
    await finger.up();
    await tester.pumpAndSettle();
    expect(find.text(bill).hitTestable(), findsOneWidget);
    expect(tester.getCenter(icon).dy, inList);
    expect(tester.takeException(), isNull);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets("the calculator's number moves to the page that offers it", (
    tester,
  ) async {
    await _startApp(tester);
    Processor.useResult(1640);
    await tester.pumpAndSettle();
    final onDisplay = tester.getRect(_onDisplay('1,640'));

    await _tapAndStopHalfway(tester, find.byTooltip('Everyday tools'));
    final leaving = tester.getRect(find.text('1,640'));
    await tester.pumpAndSettle();
    final onButton = tester.getRect(find.text('1,640'));
    expect(onButton.height, lessThan(onDisplay.height));
    expect(leaving.height, inExclusiveRange(onButton.height, onDisplay.height));
    expect(
      leaving.center.dy,
      inExclusiveRange(onButton.center.dy, onDisplay.center.dy),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('a result goes straight to the display', (tester) async {
    await _startApp(tester);
    await tester.tap(find.byTooltip('Everyday tools'));
    await tester.pumpAndSettle();
    await openTool(tester, bill, relaunch: false);
    await enterNumber(tester, 'Bill amount', '34.5');
    final use = find.text('Use this result');
    await tester.ensureVisible(use);
    await tester.pumpAndSettle();

    await _tapAndStopHalfway(tester, use);
    // The list of tools in between does not show up again.
    expect(find.byType(EverydayToolsPage, skipOffstage: false), findsNothing);
    // What the tool and the calculator show alike stays in one place.
    final asOnPage = tester.getTopLeft(_text('34.50').last);
    final asOnDisplay = tester.getTopLeft(_text('34.5'));
    expect(asOnPage.dx, moreOrLessEquals(asOnDisplay.dx));
    await tester.pumpAndSettle();
    expect(_onDisplay('34.5'), findsOneWidget);
    expect(
      tester.state<NavigatorState>(find.byType(Navigator).first).canPop(),
      isFalse,
    );

    // The same from further down.
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SwiftSum Premium'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Programmer base converter'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(use);
    await tester.pumpAndSettle();
    await _tapAndStopHalfway(tester, use);
    expect(find.byType(PremiumPage, skipOffstage: false), findsNothing);
    expect(find.byType(MorePage, skipOffstage: false), findsNothing);
    await tester.pumpAndSettle();
    expect(_onDisplay('255'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('every page has each of its heroes once', (tester) async {
    await _startApp(tester);
    Processor.useResult(1640);
    await tester.pumpAndSettle();
    // Flutter complains about a second one as soon as a page comes or goes.
    Future<void> visit(String page) async {
      await openTool(tester, page, relaunch: false);
      expect(tester.takeException(), isNull, reason: page);
      await closeTool(tester);
      expect(tester.takeException(), isNull, reason: page);
    }

    await tester.tap(find.byTooltip('Everyday tools'));
    await tester.pumpAndSettle();
    for (final tool in [
      bill,
      'Unit price comparison',
      'Discount and tax',
      'Percentage change and margin',
      'Loan and interest',
      'Currency converter',
      'Unit converter',
      'Fuel and trip cost',
      'Date calculator',
      'Quick stats and average',
    ]) {
      await visit(tool);
    }
    await closeTool(tester);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await visit('Custom theme');
    await openTool(tester, 'SwiftSum Premium', relaunch: false);
    for (final tool in [
      'Scientific calculator',
      'Graph',
      'Programmer base converter',
      'Reusable formulas',
      'Custom theme',
    ]) {
      await visit(tool);
    }
  });

  testWidgets('nothing moves between pages with Reduce Motion', (tester) async {
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    await _startApp(tester);
    Processor.useResult(1640);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Everyday tools'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(bill));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 5));
    final icon = find.descendant(
      of: find.byType(AppBar),
      matching: find.byIcon(billIcon),
    );
    final place = tester.getRect(icon);
    // One in the list, one in the title and none on its way.
    expect(find.byIcon(billIcon), findsNWidgets(2));
    await tester.pumpAndSettle();
    expect(tester.getRect(icon), place);

    await enterNumber(tester, 'Bill amount', '34.5');
    await tester.ensureVisible(find.text('Use this result'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Use this result'));
    await tester.pumpAndSettle();
    expect(_onDisplay('34.5'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a long title does without the icon', (tester) async {
    addTearDown(tester.view.reset);
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(320, 568);
    for (final (title, fits) in [
      ('Fuel', true),
      ('Percentage change and profit margin', false),
    ]) {
      await pumpPage(
        tester,
        Scaffold(
          appBar: AppBar(title: PageTitle(title, icon: billIcon)),
        ),
      );
      expect(
        find.byType(ToolIcon),
        fits ? findsOneWidget : findsNothing,
        reason: title,
      );
      expect(tester.takeException(), isNull);
    }
  });
}
