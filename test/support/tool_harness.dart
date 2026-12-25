import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/everyday_tools_page.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/util/theme_model.dart';

/// Shows [page] with the app's theme model and translations.
Future<void> pumpPage(
  WidgetTester tester,
  Widget page, {
  Locale? locale,
  bool settle = true,
}) async {
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => ThemeModel(),
      child: MaterialApp(
        key: UniqueKey(),
        locale: locale,
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        builder: (context, child) => Theme(
          data: context.watch<ThemeModel>().resolvedTheme(Theme.of(context)),
          child: child!,
        ),
        home: page,
      ),
    ),
  );
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
}

/// What a key shows for [symbol].
Finder keyFace(String symbol) => switch (symbol) {
  '⌫' => find.byIcon(Icons.backspace_outlined),
  '-' => find.text('−'),
  _ => find.text(symbol),
};

/// Opens a tool from the everyday tools list, starting the list if needed.
Future<void> openTool(
  WidgetTester tester,
  String tool, {
  bool relaunch = true,
}) async {
  if (relaunch) await pumpPage(tester, const EverydayToolsPage());
  final tile = find.text(tool);
  await tester.scrollUntilVisible(
    tile,
    120,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.ensureVisible(tile);
  await tester.pumpAndSettle();
  await tester.tap(tile);
  await tester.pumpAndSettle();
}

Future<void> closeTool(WidgetTester tester) async {
  tester.state<NavigatorState>(find.byType(Navigator).last).pop();
  await tester.pumpAndSettle();
}

Future<void> enterNumberIn(
  WidgetTester tester,
  Finder field,
  String value,
) async {
  await tester.ensureVisible(field);
  await tester.enterText(field, value);
  await tester.pumpAndSettle();
  await finishEditing(tester);
}

/// Closes the keyboard or the app's own keypad, and with it the copy of the
/// key results that is only shown while editing.
Future<void> finishEditing(WidgetTester tester) async {
  final done = find.byKey(const ValueKey('tool-keypad-done'));
  if (done.evaluate().isEmpty) {
    FocusManager.instance.primaryFocus?.unfocus();
  } else {
    await tester.tap(done);
  }
  await tester.pumpAndSettle();
}

Future<void> enterNumber(WidgetTester tester, String label, String value) =>
    enterNumberIn(tester, find.widgetWithText(TextField, label), value);
