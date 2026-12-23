import 'package:flutter/material.dart';
import 'package:simple_calculator/util/theme_model.dart';

/// A small drawing of the calculator in one of the built-in themes, with the
/// proportions of the real screen on a phone 393 points wide.
class ThemeThumbnail extends StatelessWidget {
  const ThemeThumbnail({super.key, required this.index, this.child});

  final int index;
  final Widget? child;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _CalculatorPainter(
      index,
      Theme.of(context).textTheme.headlineSmall ?? const TextStyle(),
    ),
    child: child,
  );
}

class _CalculatorPainter extends CustomPainter {
  _CalculatorPainter(this.index, this.style)
    : theme = ThemeModel.preview(index);

  final int index;
  final TextStyle style;
  final ThemeModel theme;

  static const _width = 393.0;
  static const _keys = ['C±%÷', '789×', '456-', '123+', '0.⌫='];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = theme.backgroundColor);
    canvas.scale(size.width / _width);

    final ink = theme.readableTextColor;
    for (final x in const [36.0, 213.0, 261.0, 309.0, 357.0]) {
      canvas.drawCircle(Offset(x, 83), 10, Paint()..color = ink);
    }

    final display = RRect.fromLTRBR(
      24,
      121,
      369,
      308,
      const Radius.circular(20),
    );
    canvas.drawRRect(display, Paint()..color = theme.panelColor);
    canvas.drawRRect(
      display,
      Paint()
        ..color = theme.panelBorderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
    _drawText(canvas, '25', const Offset(316, 210), 72, theme.panelTextColor);
    _drawText(
      canvas,
      '= 100',
      const Offset(306, 278),
      28,
      theme.mutedTextColor,
    );

    for (final (row, keys) in _keys.indexed) {
      for (final (column, key) in keys.split('').indexed) {
        final face = RRect.fromRectAndRadius(
          Rect.fromLTWH(32.5 + column * 84, 320.5 + row * 84, 76, 76),
          const Radius.circular(16),
        );
        final color = switch (key) {
          '÷' || '×' || '-' || '+' || '=' => theme.buttonColor2,
          'C' || '±' || '%' || '⌫' => theme.buttonColor3,
          _ => theme.buttonColor1,
        };
        canvas.drawRRect(face, Paint()..color = color);
        _drawText(
          canvas,
          key,
          face.center,
          30,
          ThemeModel.readableOn(color, theme.textColor2),
        );
      }
    }
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset center,
    double size,
    Color color,
  ) {
    const icon = Icons.backspace_outlined;
    final isIcon = text == '⌫';
    final painter = TextPainter(
      text: TextSpan(
        text: isIcon ? String.fromCharCode(icon.codePoint) : text,
        style: isIcon
            ? TextStyle(
                fontFamily: icon.fontFamily,
                fontSize: size,
                color: color,
              )
            : style.copyWith(
                fontSize: size,
                height: 1,
                color: color,
                fontWeight: FontWeight.w600,
              ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      center - Offset(painter.width / 2, painter.height / 2),
    );
    painter.dispose();
  }

  @override
  bool shouldRepaint(_CalculatorPainter old) =>
      old.index != index || old.style != style;
}
