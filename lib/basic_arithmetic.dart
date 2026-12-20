import 'package:rational/rational.dart';

/// One binary operation on the basic keypad or in a recalled equation.
abstract final class BasicArithmetic {
  static const significantDigits = 15;
  static final _hundred = Rational.fromInt(100);

  static double evaluate(
    double left,
    String operator,
    double right, {
    bool percent = false,
  }) {
    if (!left.isFinite || !right.isFinite) return double.nan;
    final op = switch (operator) {
      '−' => '-',
      '*' => '×',
      '/' => '÷',
      _ => operator,
    };
    if (op == '÷' && right == 0) return double.nan;
    final relative = percent && (op == '+' || op == '-');

    // Keep decimal inputs exact through the entire operation, including the
    // percentage adjustment. Otherwise 0.1 + 0.2 - 0.3 leaves a tiny balance.
    // A value with extra precision (e.g. a previous 1 / 3) must continue as
    // the original double, not the finite decimal expansion of that double.
    if ((percent || left % 1 != 0 || right % 1 != 0) &&
        _fitsDisplayPrecision(left) &&
        _fitsDisplayPrecision(right)) {
      final a = Rational.parse(left.toString());
      var b = Rational.parse(right.toString());
      if (percent) b = (relative ? a * b : b) / _hundred;
      final result = switch (op) {
        '+' => a + b,
        '-' => a - b,
        '×' => a * b,
        '÷' => a / b,
        _ => throw const FormatException('Unknown operator'),
      };
      // Rational.toDouble divides two doubles. Avoid rounding either integer
      // separately or overflowing it for extreme scientific notation.
      if (result.numerator.abs().bitLength <= 53 &&
          result.denominator.bitLength <= 53) {
        return result.toDouble();
      }
    }

    var operand = percent ? right / 100 : right;
    if (relative) operand *= left;
    return switch (op) {
      '+' => left + operand,
      '-' => left - operand,
      '×' => left * operand,
      '÷' => left / operand,
      _ => throw const FormatException('Unknown operator'),
    };
  }

  static bool _fitsDisplayPrecision(double value) =>
      value == double.parse(value.toStringAsPrecision(significantDigits));
}
