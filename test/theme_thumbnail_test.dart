import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/theme_thumbnail.dart';
import 'package:simple_calculator/util/storage_manager.dart';
import 'package:simple_calculator/util/theme_model.dart';

void main() {
  testWidgets('every thumbnail shows the colors its theme really uses', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    final model = ThemeModel();
    addTearDown(model.dispose);
    final boundary = GlobalKey();

    for (var index = 0; index < ThemeModel.themeCount; index++) {
      await tester.pumpWidget(
        Center(
          child: RepaintBoundary(
            key: boundary,
            child: SizedBox(
              width: 393,
              height: 852,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: ThemeThumbnail(index: index),
              ),
            ),
          ),
        ),
      );
      final render =
          boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final pixels = (await tester.runAsync(() async {
        final image = await render.toImage();
        final bytes = await image.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        );
        image.dispose();
        return bytes;
      }))!;
      final width = render.size.width.round();
      Color at(int x, int y) {
        final i = (y * width + x) * 4;
        return Color.fromARGB(
          pixels.getUint8(i + 3),
          pixels.getUint8(i),
          pixels.getUint8(i + 1),
          pixels.getUint8(i + 2),
        );
      }

      model.switchTheme(index);
      final reason = ThemeModel.themeName(index);
      expect(at(5, 5), model.backgroundColor, reason: reason);
      expect(at(60, 140), isSameColorAs(model.panelColor), reason: reason);
      // The top left corner area of C, 7 and ÷, clear of their labels.
      expect(at(44, 332), model.buttonColor3, reason: reason);
      expect(at(44, 416), model.buttonColor1, reason: reason);
      expect(at(296, 332), model.buttonColor2, reason: reason);
    }
  });
}
