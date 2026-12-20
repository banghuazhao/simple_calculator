import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/main.dart';
import 'package:simple_calculator/util/backup_manager.dart';
import 'package:simple_calculator/util/storage_manager.dart';
import 'package:simple_calculator/util/theme_model.dart';

Future<Finder> _openBackupWithKeyboard(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  await StorageManager.init();
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(466, 678);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const CalculatorApp());
  await tester.pumpAndSettle();

  await tester.tap(find.byTooltip(S.current.settings));
  await tester.pumpAndSettle();
  final tile = find.byKey(const ValueKey('backup-import-tile'));
  await tester.ensureVisible(tile);
  await tester.pumpAndSettle();
  await tester.tap(tile);
  await tester.pumpAndSettle();
  final field = find.byKey(const ValueKey('backup-import-field'));
  await tester.tap(field);
  tester.view.viewInsets = const FakeViewPadding(bottom: 336);
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
  return field;
}

void main() {
  final ios = TargetPlatformVariant.only(TargetPlatform.iOS);
  testWidgets(
    'canceling with a focused backup field does not report an import failure',
    (tester) async {
      final field = await _openBackupWithKeyboard(tester);
      await tester.tap(find.text(S.current.cancel));
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
      expect(field, findsNothing);
      expect(find.byType(SnackBar), findsNothing);
    },
    variant: ios,
  );

  testWidgets(
    'backup import stays usable with the keyboard open across rotation',
    (tester) async {
      final field = await _openBackupWithKeyboard(tester);
      final backup = BackupManager.exportJson(ThemeModel());
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.getData') return {'text': backup};
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      final paste = find.text(S.current.pasteNumber);
      await tester.ensureVisible(paste);
      await tester.pumpAndSettle();
      await tester.tap(paste);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      tester.view.physicalSize = const Size(678, 466);
      tester.view.viewInsets = const FakeViewPadding(bottom: 220);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(tester.widget<TextField>(field).controller!.text, backup);
      expect(find.text(S.current.cancel).hitTestable(), findsOneWidget);
      final restore = find.text(S.current.backupImportAction);
      expect(restore.hitTestable(), findsOneWidget);
      await tester.tap(restore);
      await tester.pumpAndSettle();
      expect(find.text(S.current.backupImportSuccess), findsOneWidget);
    },
    variant: ios,
  );
}
