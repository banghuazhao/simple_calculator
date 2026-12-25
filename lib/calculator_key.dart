import 'dart:async';

import 'package:flutter/gestures.dart' show kPrimaryButton;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/key_controller.dart' as keycontroller;
import 'package:simple_calculator/key_symbol.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/input_feedback.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/theme_model.dart';

abstract class Keys {
  static const KeySymbol clear = KeySymbol('C');
  static const KeySymbol sign = KeySymbol('±');
  static const KeySymbol percent = KeySymbol('%');
  static const KeySymbol divide = KeySymbol('÷');
  static const KeySymbol multiply = KeySymbol('×');
  static const KeySymbol subtract = KeySymbol('-');
  static const KeySymbol add = KeySymbol('+');
  static const KeySymbol equals = KeySymbol('=');
  static const KeySymbol decimal = KeySymbol('.');
  static const KeySymbol back = KeySymbol('⌫');

  static const KeySymbol zero = KeySymbol('0');
  static const KeySymbol one = KeySymbol('1');
  static const KeySymbol two = KeySymbol('2');
  static const KeySymbol three = KeySymbol('3');
  static const KeySymbol four = KeySymbol('4');
  static const KeySymbol five = KeySymbol('5');
  static const KeySymbol six = KeySymbol('6');
  static const KeySymbol seven = KeySymbol('7');
  static const KeySymbol eight = KeySymbol('8');
  static const KeySymbol nine = KeySymbol('9');
}

/// The height of a key's cell on a typical phone. Larger keys get a larger
/// label and rounder corners, so that they keep the same look on a tablet.
const _designHeight = 84.0;

class CalculatorKey extends StatefulWidget {
  const CalculatorKey({
    super.key,
    required this.symbol,
    this.isActive = false,
    this.labelOverride,
    this.semanticsLabelOverride,
    this.onTapOverride,
    this.onLongPress,
  });

  final KeySymbol symbol;
  final bool isActive;
  final String? labelOverride;
  final String? semanticsLabelOverride;
  final VoidCallback? onTapOverride;
  final VoidCallback? onLongPress;

  @override
  State<CalculatorKey> createState() => _CalculatorKeyState();
}

class _CalculatorKeyState extends State<CalculatorKey>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 75),
        reverseDuration: const Duration(milliseconds: 165),
      )..addStatusListener((status) {
        if (status.isCompleted && !_held) _release();
      });
  late final Animation<double> _scale = Tween<double>(begin: 1.0, end: 0.935)
      .animate(
        CurvedAnimation(
          parent: _controller,
          curve: Curves.easeOutCubic,
          // Flipped, because a curve runs backwards on the way out.
          reverseCurve: const Cubic(0.18, 1.12, 0.36, 1.0).flipped,
        ),
      );

  Timer? _holdDelay;
  Timer? _repeatTimer;
  bool _repeated = false;
  bool _held = false;
  bool _pressed = false;
  bool _hovered = false;

  @override
  void dispose() {
    _cancelRepeat();
    _controller.dispose();
    super.dispose();
  }

  void _cancelRepeat() {
    _holdDelay?.cancel();
    _holdDelay = null;
    _repeatTimer?.cancel();
    _repeatTimer = null;
  }

  void _setPressed(bool value) {
    if (_pressed != value && mounted) {
      setState(() => _pressed = value);
    }
  }

  /// Reacts to the touch itself. A key that also has a long press only learns
  /// of a tap once it is over, too late to look or feel pressed.
  void _onPointerDown(PointerDownEvent event) {
    if (event.buttons != kPrimaryButton) return;
    _held = true;
    _setPressed(true);
    unawaited(InputFeedback.keyClick());
    if (!AppMotion.reduceMotion(context)) _controller.forward();
  }

  void _release() {
    _held = false;
    // Goes all the way down first: a tap on a trackpad can be over before the
    // next frame, and would not show at all.
    if (_controller.status == AnimationStatus.forward) return;
    _setPressed(false);
    _controller.reverse();
  }

  void _onTapDown(TapDownDetails _) {
    _repeated = false;
    if (widget.symbol == Keys.back) {
      _cancelRepeat();
      _holdDelay = Timer(const Duration(milliseconds: 380), () {
        if (!mounted) return;
        _repeated = true;
        _fireKey();
        _repeatTimer = Timer.periodic(const Duration(milliseconds: 75), (_) {
          if (!mounted) {
            _cancelRepeat();
            return;
          }
          unawaited(InputFeedback.lightImpact());
          _fireKey();
        });
      });
    }
  }

  void _onTapUp(TapUpDetails _) {
    _cancelRepeat();
    _release();
    if (!_repeated) {
      _fireKey();
    }
    _repeated = false;
  }

  void _fireKey() {
    if (widget.onTapOverride != null) {
      widget.onTapOverride!();
      return;
    }
    keycontroller.KeyController.fire(keycontroller.KeyEvent(widget));
  }

  void _onSemanticTap() {
    unawaited(InputFeedback.keyClick());
    _release();
    _fireKey();
  }

  void _onTapCancel() {
    _cancelRepeat();
    _repeated = false;
    _release();
  }

  void _onLongPress() {
    _cancelRepeat();
    _repeated = false;
    _release();
    unawaited(InputFeedback.mediumImpact());
    widget.onLongPress?.call();
  }

  String _accessibilityLabel(S strings) {
    if (widget.semanticsLabelOverride != null) {
      return widget.semanticsLabelOverride!;
    }
    switch (widget.symbol) {
      case Keys.clear:
        return strings.clearInput;
      case Keys.sign:
        return strings.changeSign;
      case Keys.percent:
        return strings.percent;
      case Keys.divide:
        return strings.divide;
      case Keys.multiply:
        return strings.multiply;
      case Keys.subtract:
        return strings.subtract;
      case Keys.add:
        return strings.add;
      case Keys.equals:
        return strings.equals;
      case Keys.decimal:
        return strings.decimalPoint;
      case Keys.back:
        return strings.backspace;
      default:
        return widget.symbol.value;
    }
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ThemeModel>(context);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    final Color baseColor;
    switch (widget.symbol.type) {
      case KeyType.function:
        baseColor = model.buttonColor3;
        break;
      case KeyType.operator:
        baseColor = model.buttonColor2;
        break;
      case KeyType.integer:
        baseColor = model.buttonColor1;
    }

    final isActive = widget.isActive && widget.symbol.type == KeyType.operator;
    final baseForeground = ThemeModel.readableOn(baseColor, model.textColor2);
    final Color rawColor = isActive ? baseForeground : baseColor;
    final Color foreground = isActive
        ? ThemeModel.readableOn(rawColor, baseColor)
        : baseForeground;
    final Color color = model.highContrastEnabled
        ? rawColor
        : _pressed
        ? Color.alphaBlend(foreground.withValues(alpha: 0.14), rawColor)
        : _hovered
        ? Color.alphaBlend(foreground.withValues(alpha: 0.08), rawColor)
        : rawColor;

    final isEquals = widget.symbol == Keys.equals;
    final style =
        Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: foreground,
          fontWeight: isEquals || isActive ? FontWeight.w700 : FontWeight.w500,
        ) ??
        const TextStyle();
    final surfaceDuration = AppMotion.duration(
      context,
      _pressed ? const Duration(milliseconds: 70) : AppMotion.theme,
    );
    final labelDuration = AppMotion.duration(context, AppMotion.fast);

    return ListenableBuilder(
      listenable: InputSettings.instance,
      builder: (context, _) {
        final displayLabel =
            widget.labelOverride ??
            switch (widget.symbol) {
              Keys.decimal => InputSettings.instance.decimalSeparator,
              _ => InputSettings.typesetOperators(widget.symbol.value),
            };

        Widget face(double scale) => Padding(
          padding: const EdgeInsets.all(4),
          child: AnimatedContainer(
            duration: surfaceDuration,
            curve: AppMotion.curve,
            decoration: BoxDecoration(
              color: color,
              border: model.highContrastEnabled
                  ? Border.all(
                      color: isActive ? Colors.yellowAccent : Colors.white,
                      width: isActive ? 2.5 : 1.5,
                    )
                  : isActive
                  ? Border.all(color: baseColor, width: 2.5)
                  : isEquals
                  ? Border.all(
                      color: foreground.withValues(alpha: 0.5),
                      width: 2,
                    )
                  : null,
              borderRadius: BorderRadius.circular(
                (!reduceMotion && _pressed ? 22 : 16) * scale,
              ),
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: widget.symbol == Keys.back
                    // The ⌫ character looks different on every platform.
                    ? Icon(
                        Icons.backspace_outlined,
                        size: 24 * scale,
                        color: foreground,
                      )
                    : AnimatedDefaultTextStyle(
                        duration: surfaceDuration,
                        curve: AppMotion.curve,
                        style: style.copyWith(
                          fontSize: (style.fontSize ?? 24) * scale,
                        ),
                        child: labelDuration == Duration.zero
                            ? Text(displayLabel)
                            : AnimatedSwitcher(
                                duration: labelDuration,
                                switchInCurve: AppMotion.emphasized,
                                switchOutCurve: AppMotion.exitCurve,
                                transitionBuilder: (child, animation) =>
                                    FadeTransition(
                                      opacity: animation,
                                      child: ScaleTransition(
                                        scale: animation.drive(
                                          Tween<double>(begin: 0.82, end: 1.0),
                                        ),
                                        child: child,
                                      ),
                                    ),
                                child: Text(
                                  displayLabel,
                                  key: ValueKey(displayLabel),
                                ),
                              ),
                      ),
              ),
            ),
          ),
        );
        final keyFace = SizedBox.square(
          dimension: kMinInteractiveDimension,
          child: LayoutBuilder(
            builder: (_, constraints) =>
                face((constraints.maxHeight / _designHeight).clamp(1.0, 1.7)),
          ),
        );

        final interactiveFace = reduceMotion
            ? keyFace
            : AnimatedScale(
                scale: _hovered && !_pressed ? 1.02 : 1.0,
                duration: AppMotion.fast,
                curve: AppMotion.emphasized,
                child: ScaleTransition(scale: _scale, child: keyFace),
              );

        return Semantics(
          label: _accessibilityLabel(S.of(context)),
          button: true,
          selected: isActive ? true : null,
          onTap: _onSemanticTap,
          excludeSemantics: true,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: Listener(
              onPointerDown: _onPointerDown,
              onPointerUp: (_) => _release(),
              onPointerCancel: (_) => _release(),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                excludeFromSemantics: true,
                onTapDown: _onTapDown,
                onTapUp: _onTapUp,
                onTapCancel: _onTapCancel,
                onLongPress: widget.onLongPress == null ? null : _onLongPress,
                child: interactiveFace,
              ),
            ),
          ),
        );
      },
    );
  }
}
