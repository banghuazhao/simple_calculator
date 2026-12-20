import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/display.dart';
import 'package:simple_calculator/main.dart';
import 'package:simple_calculator/premium/premium_controller.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/util/storage_manager.dart';

class _PremiumController extends PremiumController {
  @override
  bool get isPremium => true;
}

void main() {
  testWidgets(
    'calculator stays usable in tablet landscape and compact windows',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await StorageManager.init();
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.binding.setSurfaceSize(const Size(800, 600));
      await tester.pumpWidget(const CalculatorApp());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      for (final size in const [
        Size(1200, 700),
        Size(500, 800),
        Size(320, 568),
      ]) {
        await tester.binding.setSurfaceSize(size);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'Window size $size');
        expect(tester.getBottomRight(find.text('=')).dy, lessThan(size.height));
      }

      await tester.tap(find.text('1'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('+'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('2'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('='));
      await tester.pumpAndSettle();
      expect(tester.widget<Display>(find.byType(Display)).current, '3');
    },
  );

  testWidgets('premium toolbar fits a narrow split window with a side inset', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 669);
    const insets = FakeViewPadding(right: 44, bottom: 21);
    tester.view.padding = insets;
    tester.view.viewPadding = insets;
    final premium = _PremiumController();
    addTearDown(premium.dispose);
    await tester.pumpWidget(CalculatorApp(premiumController: premium));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(
      find.byIcon(Icons.workspace_premium_outlined).hitTestable(),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.history).hitTestable(), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets(
    'calculation survives rotation, folding and asymmetric split windows',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await StorageManager.init();
      Processor.restoreDraft();
      Processor.restoreHistory();
      addTearDown(tester.view.reset);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(466, 678);
      // Reserve the full banner slot, without querying the native store.
      final free = PremiumController(supported: false);
      addTearDown(free.dispose);
      await tester.pumpWidget(CalculatorApp(premiumController: free));
      await tester.pumpAndSettle();

      final keys = find.byType(CalculatorKey);
      Future<void> press(String symbol) async {
        await tester.tap(
          find.descendant(of: keys, matching: find.text(symbol)),
        );
        await tester.pumpAndSettle();
      }

      for (final symbol in ['1', '2', '+', '3']) {
        await press(symbol);
      }
      for (final (size, left, right) in const [
        (Size(678, 466), 44.0, 0.0),
        (Size(844, 390), 47.0, 47.0),
        (Size(951, 669), 0.0, 44.0),
        (Size(669, 951), 44.0, 0.0),
        (Size(320, 669), 0.0, 44.0),
        (Size(320, 669), 44.0, 0.0),
        (Size(466, 678), 0.0, 44.0),
      ]) {
        tester.view.physicalSize = size;
        final insets = FakeViewPadding(left: left, right: right, bottom: 21);
        tester.view.padding = insets;
        tester.view.viewPadding = insets;
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'Window size $size');
        expect(tester.widget<Display>(find.byType(Display)).preview, '15');
        final panel = tester.getRect(
          find.byKey(const ValueKey('display-panel')),
        );
        expect(panel.height, greaterThanOrEqualTo(100));
        expect(keys.hitTestable(), findsNWidgets(20));
        for (final box in tester.renderObjectList<RenderBox>(keys)) {
          final rect = box.localToGlobal(Offset.zero) & box.size;
          expect(rect.left, greaterThanOrEqualTo(left));
          expect(rect.right, lessThanOrEqualTo(size.width - right));
          expect(rect.bottom, lessThanOrEqualTo(size.height - 21));
          expect(rect.shortestSide, greaterThanOrEqualTo(44));
          expect(rect.overlaps(panel), isFalse);
        }
      }
      await press('=');
      expect(tester.widget<Display>(find.byType(Display)).current, '15');
    },
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
  );
}
