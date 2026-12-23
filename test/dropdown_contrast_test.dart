import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/currency_converter_page.dart';
import 'package:simple_calculator/unit_converter_page.dart';
import 'package:simple_calculator/util/storage_manager.dart';
import 'package:simple_calculator/util/theme_model.dart';

import 'support/tool_harness.dart';

void main() {
  for (final (name, open) in <(String, Future<void> Function(WidgetTester))>[
    ('unit converter', (t) => pumpPage(t, const UnitConverterPage())),
    ('currency converter', (t) => pumpPage(t, const CurrencyConverterPage())),
    ('unit price', (t) => openTool(t, 'Unit price comparison')),
  ]) {
    testWidgets('$name menus are readable in every theme', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(393, 1400);
      addTearDown(tester.view.reset);

      for (var index = 0; index < ThemeModel.themeCount; index++) {
        SharedPreferences.setMockInitialValues({
          ThemeModel.kThemeColorIndex: index,
        });
        await StorageManager.init();
        // Start over, or the page would keep the theme it already has.
        await tester.pumpWidget(const SizedBox());
        await open(tester);
        final colors = ThemeModel.preview(index);
        final menu = find.byWidgetPredicate((w) => w is DropdownButton).first;

        void expectReadable(Finder items, Color background, String state) {
          final texts = find.descendant(
            of: items,
            matching: find.byWidgetPredicate(
              // The arrow is drawn as text too, in its own font.
              (w) => w is RichText && w.text.toPlainText().length > 1,
            ),
          );
          expect(texts, findsWidgets);
          for (final text in tester.renderObjectList<RenderParagraph>(texts)) {
            expect(
              ThemeModel.contrastRatio(text.text.style!.color!, background),
              greaterThanOrEqualTo(4.5),
              reason:
                  '${text.text.toPlainText()} $state in '
                  '${ThemeModel.themeName(index)}',
            );
          }
        }

        final button = tester.widget<DropdownButton<dynamic>>(menu);
        expect(button.dropdownColor, colors.panelColor);
        expectReadable(menu, colors.panelColor, 'closed');
        await tester.tap(menu);
        await tester.pumpAndSettle();
        expectReadable(
          find.byWidgetPredicate((w) => w is DropdownMenuItem).last,
          colors.panelColor,
          'open',
        );
        Navigator.of(tester.element(menu)).pop();
        await tester.pumpAndSettle();
      }
    });
  }
}
