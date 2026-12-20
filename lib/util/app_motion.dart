import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

/// Shared motion tokens, route transitions, and reusable micro-interaction
/// primitives. Every transition respects [MediaQuery.disableAnimationsOf].
abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 140);
  static const Duration medium = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 300);
  static const Duration theme = Duration(milliseconds: 240);

  static const Curve curve = Curves.easeOutCubic;
  static const Curve emphasized = Cubic(0.2, 0.9, 0.2, 1.0);
  static const Curve exitCurve = Curves.easeInCubic;

  static bool reduceMotion(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);

  static Duration duration(BuildContext context, Duration base) =>
      reduceMotion(context) ? Duration.zero : base;

  /// Smooth bottom-sheet motion tuned for quick open/close while honoring
  /// system reduced-motion preferences.
  static AnimationStyle sheetAnimationStyle(BuildContext context) {
    if (reduceMotion(context)) return AnimationStyle.noAnimation;
    return const AnimationStyle(
      duration: slow,
      reverseDuration: medium,
      curve: emphasized,
      reverseCurve: exitCurve,
    );
  }

  /// Unified page transitions across platforms: native swipe-back on iOS/macOS
  /// and a crisp fade + horizontal glide on Android and other desktop targets.
  static const PageTransitionsTheme pageTransitionsTheme = PageTransitionsTheme(
    builders: {
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.android: _FadeSlidePageTransitionsBuilder(),
      TargetPlatform.fuchsia: _FadeSlidePageTransitionsBuilder(),
      TargetPlatform.linux: _FadeSlidePageTransitionsBuilder(),
      TargetPlatform.windows: _FadeSlidePageTransitionsBuilder(),
    },
  );

  /// Presents a dialog with a subtle scale + fade entrance and exit.
  static Future<T?> showDialog<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    bool useRootNavigator = true,
  }) {
    final reduce = reduceMotion(context);
    final barrierLabel = MaterialLocalizations.of(
      context,
    ).modalBarrierDismissLabel;
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: barrierLabel,
      barrierColor: Colors.black54,
      useRootNavigator: useRootNavigator,
      transitionDuration: reduce ? Duration.zero : medium,
      pageBuilder: (dialogContext, _, _) => builder(dialogContext),
      transitionBuilder: (dialogContext, animation, _, child) {
        if (reduce || reduceMotion(dialogContext)) return child;
        final curved = animation.drive(CurveTween(curve: emphasized));
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: curved.drive(Tween<double>(begin: 0.93, end: 1.0)),
            child: child,
          ),
        );
      },
    );
  }

  /// Fade + subtle vertical slide transition for [AnimatedSwitcher].
  static Widget fadeSlideTransition(
    Widget child,
    Animation<double> animation, {
    Offset beginOffset = const Offset(0, 0.14),
    bool scale = false,
  }) {
    final isEntering = animation.status != AnimationStatus.reverse;
    final offsetTween = Tween<Offset>(
      begin: isEntering ? beginOffset : -beginOffset * 0.5,
      end: Offset.zero,
    );
    Widget result = FadeTransition(opacity: animation, child: child);
    if (scale) {
      result = ScaleTransition(
        scale: animation.drive(Tween<double>(begin: 0.96, end: 1.0)),
        child: result,
      );
    }
    return SlideTransition(
      position: animation.drive(offsetTween),
      child: result,
    );
  }
}

class _FadeSlidePageTransitionsBuilder extends PageTransitionsBuilder {
  const _FadeSlidePageTransitionsBuilder();

  static final Animatable<Offset> _enterSlide = Tween<Offset>(
    begin: const Offset(0.06, 0),
    end: Offset.zero,
  ).chain(CurveTween(curve: AppMotion.emphasized));

  static final Animatable<double> _enterFade = CurveTween(
    curve: const Interval(0.0, 0.75, curve: Curves.easeOut),
  );

  static final Animatable<Offset> _exitSlide = Tween<Offset>(
    begin: Offset.zero,
    end: const Offset(-0.04, 0),
  ).chain(CurveTween(curve: AppMotion.curve));

  static final Animatable<double> _exitFade = Tween<double>(
    begin: 1.0,
    end: 0.94,
  ).chain(CurveTween(curve: AppMotion.curve));

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (AppMotion.reduceMotion(context)) return child;
    return SlideTransition(
      position: secondaryAnimation.drive(_exitSlide),
      child: FadeTransition(
        opacity: secondaryAnimation.drive(_exitFade),
        child: SlideTransition(
          position: animation.drive(_enterSlide),
          child: FadeTransition(
            opacity: animation.drive(_enterFade),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Smoothly reveals or collapses conditional content (panels, helper sections,
/// secondary inputs) and unmounts the child when hidden.
class AnimatedReveal extends StatelessWidget {
  const AnimatedReveal({
    super.key,
    required this.visible,
    required this.child,
    this.alignment = Alignment.topCenter,
    this.slideOffset = const Offset(0, -0.05),
    this.duration = AppMotion.medium,
  });

  final bool visible;
  final Widget child;
  final AlignmentGeometry alignment;
  final Offset slideOffset;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final effectiveDuration = AppMotion.duration(context, duration);
    if (effectiveDuration == Duration.zero) {
      return visible ? child : const SizedBox.shrink();
    }
    return ClipRect(
      child: AnimatedSize(
        duration: effectiveDuration,
        reverseDuration: effectiveDuration,
        curve: AppMotion.emphasized,
        alignment: alignment,
        child: AnimatedSwitcher(
          duration: effectiveDuration,
          reverseDuration: AppMotion.fast,
          switchInCurve: AppMotion.emphasized,
          switchOutCurve: AppMotion.exitCurve,
          transitionBuilder: (widget, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: slideOffset,
                end: Offset.zero,
              ).animate(animation),
              child: widget,
            ),
          ),
          layoutBuilder: (currentChild, previousChildren) => Stack(
            alignment: alignment,
            children: [...previousChildren, ?currentChild],
          ),
          child: visible
              ? KeyedSubtree(
                  key: const ValueKey('animated-reveal-visible'),
                  child: child,
                )
              : const SizedBox.shrink(key: ValueKey('animated-reveal-hidden')),
        ),
      ),
    );
  }
}

/// Smoothly swaps icons (e.g. pin/unpin, checkmark, refresh/progress) with a
/// crisp scale + subtle rotation cross-fade.
class AnimatedIconSwap extends StatelessWidget {
  const AnimatedIconSwap({
    super.key,
    required this.child,
    this.duration = AppMotion.fast,
    this.rotate = true,
  });

  final Widget child;
  final Duration duration;
  final bool rotate;

  @override
  Widget build(BuildContext context) {
    final effectiveDuration = AppMotion.duration(context, duration);
    if (effectiveDuration == Duration.zero) return child;
    return AnimatedSwitcher(
      duration: effectiveDuration,
      switchInCurve: AppMotion.emphasized,
      switchOutCurve: AppMotion.exitCurve,
      transitionBuilder: (widget, animation) {
        Widget result = FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.72, end: 1.0).animate(animation),
            child: widget,
          ),
        );
        if (rotate) {
          result = RotationTransition(
            turns: Tween<double>(begin: -0.06, end: 0.0).animate(animation),
            child: result,
          );
        }
        return result;
      },
      child: child,
    );
  }
}

/// Cross-fades and subtly glides updated numeric or status values in place.
class AnimatedValueSwitcher extends StatelessWidget {
  const AnimatedValueSwitcher({
    super.key,
    required this.valueKey,
    required this.child,
    this.alignment = AlignmentDirectional.centerStart,
    this.duration = AppMotion.fast,
    this.slideOffset = const Offset(0, 0.14),
    this.scale = false,
  });

  final Object valueKey;
  final Widget child;
  final AlignmentGeometry alignment;
  final Duration duration;
  final Offset slideOffset;
  final bool scale;

  @override
  Widget build(BuildContext context) {
    final effectiveDuration = AppMotion.duration(context, duration);
    if (effectiveDuration == Duration.zero) return child;
    return AnimatedSwitcher(
      duration: effectiveDuration,
      reverseDuration: AppMotion.fast,
      switchInCurve: AppMotion.emphasized,
      switchOutCurve: AppMotion.exitCurve,
      transitionBuilder: (widget, animation) => AppMotion.fadeSlideTransition(
        widget,
        animation,
        beginOffset: slideOffset,
        scale: scale,
      ),
      layoutBuilder: (currentChild, previousChildren) => Stack(
        alignment: alignment,
        children: [...previousChildren, ?currentChild],
      ),
      child: KeyedSubtree(key: ValueKey(valueKey), child: child),
    );
  }
}

/// One-shot subtle entrance glide + fade for hub cards and grouped sections.
/// Uses an [AnimationController] with [Interval] (no dangling timers).
class StaggeredEntrance extends StatefulWidget {
  const StaggeredEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.offsetY = 12,
  });

  final Widget child;
  final int index;
  final double offsetY;

  @override
  State<StaggeredEntrance> createState() => _StaggeredEntranceState();
}

class _StaggeredEntranceState extends State<StaggeredEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 340),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (AppMotion.reduceMotion(context)) {
      _controller.value = 1.0;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (AppMotion.reduceMotion(context) || _controller.isCompleted) {
      return widget.child;
    }
    final clampedIndex = math.min(widget.index, 6);
    final start = clampedIndex * 0.07;
    final curve = Interval(start, 1.0, curve: AppMotion.emphasized);
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final t = curve.transform(_controller.value).clamp(0.0, 1.0);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, widget.offsetY * (1 - t)),
            child: child,
          ),
        );
      },
    );
  }
}

/// Subtle tactile press-scale feedback wrapper for buttons and cards.
class PressScale extends StatefulWidget {
  const PressScale({
    super.key,
    required this.child,
    this.pressedScale = 0.96,
    this.hoverScale = 1.0,
    this.enabled = true,
  });

  final Widget child;
  final double pressedScale;
  final double hoverScale;
  final bool enabled;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _pressed = false;
  bool _hovered = false;

  void _setPressed(bool value) {
    if (_pressed != value && mounted) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled || AppMotion.reduceMotion(context)) {
      return widget.child;
    }
    final scale = _pressed
        ? widget.pressedScale
        : _hovered
        ? widget.hoverScale
        : 1.0;
    return MouseRegion(
      onEnter: widget.hoverScale != 1.0
          ? (_) => setState(() => _hovered = true)
          : null,
      onExit: widget.hoverScale != 1.0
          ? (_) => setState(() => _hovered = false)
          : null,
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) => _setPressed(true),
        onPointerUp: (_) => _setPressed(false),
        onPointerCancel: (_) => _setPressed(false),
        child: AnimatedScale(
          scale: scale,
          duration: _pressed
              ? const Duration(milliseconds: 75)
              : AppMotion.fast,
          curve: AppMotion.emphasized,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Subtle horizontal damped shake when [trigger] increments (e.g. on
/// calculation errors such as divide-by-zero or overflow).
class ShakeFeedback extends StatefulWidget {
  const ShakeFeedback({
    super.key,
    required this.trigger,
    required this.child,
    this.amplitude = 7.0,
  });

  final int trigger;
  final Widget child;
  final double amplitude;

  @override
  State<ShakeFeedback> createState() => _ShakeFeedbackState();
}

class _ShakeFeedbackState extends State<ShakeFeedback>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );

  @override
  void didUpdateWidget(covariant ShakeFeedback oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger > oldWidget.trigger &&
        !AppMotion.reduceMotion(context)) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (AppMotion.reduceMotion(context)) return widget.child;
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final t = _controller.value;
        if (t == 0 || t == 1) return child!;
        final damping = 1.0 - t;
        final dx = math.sin(t * math.pi * 4) * widget.amplitude * damping;
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
    );
  }
}
