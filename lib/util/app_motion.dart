import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Shared motion tokens, route transitions, and reusable micro-interaction
/// primitives. Every transition respects [MediaQuery.disableAnimationsOf].
abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 140);
  static const Duration medium = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 300);
  static const Duration theme = Duration(milliseconds: 240);
  static const Duration spread = Duration(milliseconds: 460);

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

  /// The pace of what moves from one page to the next: that of the page on iOS,
  /// a little behind it where the pages just fade.
  static Curve heroCurve(BuildContext context) =>
      switch (Theme.of(context).platform) {
        TargetPlatform.iOS ||
        TargetPlatform.macOS => Curves.fastEaseInToSlowEaseOut,
        _ => Curves.fastOutSlowIn,
      };

  /// Presents a dialog with a subtle scale + fade entrance and exit.
  static Future<T?> showDialog<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    bool useRootNavigator = true,
  }) {
    final reduce = reduceMotion(context);
    final barrierLabel = MaterialLocalizations.of(context)
        .modalBarrierDismissLabel;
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
        return EasedAnimation(
          parent: animation,
          child: child,
          builder: (_, eased, child) => FadeTransition(
            opacity: eased,
            child: ScaleTransition(
              scale: eased.drive(Tween<double>(begin: 0.93, end: 1.0)),
              child: child,
            ),
          ),
        );
      },
    );
  }

  /// Fade + subtle vertical slide transition for [AnimatedSwitcher]. New
  /// content glides in from [beginOffset], old content leaves the other way.
  static Widget fadeSlideTransition(
    Widget child,
    Animation<double> animation, {
    Offset beginOffset = const Offset(0, 0.14),
    bool scale = false,
  }) => _FadeSlideTransition(
    animation: animation,
    beginOffset: beginOffset,
    scale: scale,
    child: child,
  );
}

/// Eases [parent] with [AppMotion.emphasized] on the way in and
/// [AppMotion.exitCurve] on the way out. Both start moving at once: an ease-out
/// played backwards would hold still first and then vanish.
class EasedAnimation extends StatefulWidget {
  const EasedAnimation({
    super.key,
    required this.parent,
    required this.builder,
    this.child,
  });

  final Animation<double> parent;
  final Widget Function(BuildContext, Animation<double>, Widget?) builder;
  final Widget? child;

  @override
  State<EasedAnimation> createState() => _EasedAnimationState();
}

class _EasedAnimationState extends State<EasedAnimation> {
  late CurvedAnimation _eased = _ease();

  CurvedAnimation _ease() => CurvedAnimation(
    parent: widget.parent,
    curve: AppMotion.emphasized,
    reverseCurve: AppMotion.exitCurve,
  );

  @override
  void didUpdateWidget(EasedAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.parent == widget.parent) return;
    _eased.dispose();
    _eased = _ease();
  }

  @override
  void dispose() {
    _eased.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, _eased, widget.child);
}

class _FadeSlideTransition extends StatefulWidget {
  const _FadeSlideTransition({
    required this.animation,
    required this.beginOffset,
    required this.scale,
    required this.child,
  });

  final Animation<double> animation;
  final Offset beginOffset;
  final bool scale;
  final Widget child;

  @override
  State<_FadeSlideTransition> createState() => _FadeSlideTransitionState();
}

class _FadeSlideTransitionState extends State<_FadeSlideTransition> {
  /// Content that is replaced before it has arrived goes back the way it came;
  /// changing direction halfway would make it jump.
  late bool _arrived = widget.animation.isCompleted;

  @override
  void initState() {
    super.initState();
    widget.animation.addStatusListener(_onStatus);
  }

  @override
  void didUpdateWidget(_FadeSlideTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animation == widget.animation) return;
    oldWidget.animation.removeStatusListener(_onStatus);
    widget.animation.addStatusListener(_onStatus);
  }

  @override
  void dispose() {
    widget.animation.removeStatusListener(_onStatus);
    super.dispose();
  }

  void _onStatus(AnimationStatus status) {
    if (status.isCompleted) _arrived = true;
  }

  @override
  Widget build(BuildContext context) {
    Widget result = FadeTransition(
      opacity: widget.animation,
      child: widget.child,
    );
    if (widget.scale) {
      result = ScaleTransition(
        scale: widget.animation.drive(Tween<double>(begin: 0.96, end: 1.0)),
        child: result,
      );
    }
    return AnimatedBuilder(
      animation: widget.animation,
      child: result,
      builder: (context, child) => FractionalTranslation(
        translation:
            widget.beginOffset *
            ((_arrived ? -0.5 : 1.0) * (1 - widget.animation.value)),
        child: child,
      ),
    );
  }
}

/// The old page is gone before the new one shows, so that their texts do not
/// run through each other.
class _FadeSlidePageTransitionsBuilder extends PageTransitionsBuilder {
  const _FadeSlidePageTransitionsBuilder();

  static final _enterSlide = Tween<Offset>(
    begin: const Offset(0.06, 0),
    end: Offset.zero,
  );
  static final _enterFade = CurveTween(curve: const Interval(0.3, 1));
  static final _exitSlide = Tween<Offset>(
    begin: Offset.zero,
    end: const Offset(-0.04, 0),
  );
  static final _exitFade = Tween<double>(
    begin: 1,
    end: 0,
  ).chain(CurveTween(curve: const Interval(0, 0.5)));

  @override
  Duration get reverseTransitionDuration => AppMotion.medium;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (AppMotion.reduceMotion(context)) return child;
    return EasedAnimation(
      parent: secondaryAnimation,
      child: EasedAnimation(
        parent: animation,
        child: child,
        builder: (_, eased, child) => SlideTransition(
          position: eased.drive(_enterSlide),
          child: FadeTransition(opacity: eased.drive(_enterFade), child: child),
        ),
      ),
      builder: (context, eased, child) {
        final background = Theme.of(context).scaffoldBackgroundColor;
        return AnimatedBuilder(
          animation: eased,
          // What the page fades into. It must not cover the page below while
          // this one is still coming in.
          builder: (_, child) => ColoredBox(
            color: eased.isDismissed ? Colors.transparent : background,
            child: child,
          ),
          child: SlideTransition(
            position: eased.drive(_exitSlide),
            child: FadeTransition(
              opacity: eased.drive(_exitFade),
              child: child,
            ),
          ),
        );
      },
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
            // The child is as wide as it would be without this around it.
            fit: StackFit.passthrough,
            children: [
              // Take no room, so that closing does not wait for the fade.
              for (final child in previousChildren)
                _Weightless(key: child.key, alignment: alignment, child: child),
              ?currentChild,
            ],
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

/// Paints its child in place without taking up any room in the layout.
class _Weightless extends SingleChildRenderObjectWidget {
  const _Weightless({super.key, required this.alignment, super.child});

  final AlignmentGeometry alignment;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderWeightless(alignment, Directionality.maybeOf(context));

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderWeightless renderObject,
  ) => renderObject
    ..alignment = alignment
    ..textDirection = Directionality.maybeOf(context);
}

class _RenderWeightless extends RenderAligningShiftedBox {
  _RenderWeightless(AlignmentGeometry alignment, TextDirection? textDirection)
    : super(alignment: alignment, textDirection: textDirection);

  @override
  Size computeDryLayout(BoxConstraints constraints) => constraints.smallest;

  @override
  void performLayout() {
    size = constraints.smallest;
    child!.layout(constraints.copyWith(minHeight: 0), parentUsesSize: true);
    alignChild();
  }
}

/// Shows the content of one of two tabs. It comes in from the side its tab is
/// on, and what was there leaves to the other side.
class AnimatedTabContent extends StatelessWidget {
  const AnimatedTabContent({
    super.key,
    required this.second,
    required this.child,
  });

  final bool second;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.duration(context, AppMotion.medium);
    if (duration == Duration.zero) return child;
    return AnimatedSize(
      duration: duration,
      curve: AppMotion.emphasized,
      alignment: Alignment.topCenter,
      clipBehavior: Clip.none,
      child: AnimatedSwitcher(
        duration: duration,
        reverseDuration: AppMotion.fast,
        // As with pages, the old content is gone before the new one shows.
        switchInCurve: const Interval(0.1, 1, curve: AppMotion.emphasized),
        switchOutCurve: AppMotion.exitCurve,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation.drive(CurveTween(curve: const Interval(0.3, 1))),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(
                child.key == const ValueKey(true) ? 0.06 : -0.06,
                0,
              ),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        layoutBuilder: (currentChild, previousChildren) => Stack(
          alignment: Alignment.topCenter,
          fit: StackFit.passthrough,
          children: [
            for (final child in previousChildren)
              _Weightless(
                key: child.key,
                alignment: Alignment.topCenter,
                child: IgnorePointer(child: child),
              ),
            ?currentChild,
          ],
        ),
        child: KeyedSubtree(key: ValueKey(second), child: child),
      ),
    );
  }
}

/// Moves its child from its old place in a [Row] or [Column] to the new one
/// whenever [trigger] changes. It has to be a direct child of that, apart from
/// an [Expanded] or [Flexible].
class SlideToPlace extends StatefulWidget {
  const SlideToPlace({
    super.key,
    required this.trigger,
    this.duration = AppMotion.medium,
    required this.child,
  });

  final Object? trigger;
  final Duration duration;
  final Widget child;

  @override
  State<SlideToPlace> createState() => _SlideToPlaceState();
}

class _SlideToPlaceState extends State<SlideToPlace>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
    value: 1,
  );
  late final _progress = _controller.drive(CurveTween(curve: AppMotion.curve));

  @override
  void didUpdateWidget(SlideToPlace oldWidget) {
    super.didUpdateWidget(oldWidget);
    final box = context.findRenderObject();
    if (oldWidget.trigger == widget.trigger ||
        AppMotion.reduceMotion(context) ||
        box is! _RenderSlideToPlace ||
        !box.hasSize) {
      return;
    }
    box.leave();
    _controller.value = 0;
    // The new place is only known once this frame is laid out.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_controller.forward());
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      _SlideToPlace(progress: _progress, child: widget.child);
}

class _SlideToPlace extends SingleChildRenderObjectWidget {
  const _SlideToPlace({required this.progress, super.child});

  final Animation<double> progress;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderSlideToPlace(progress);
}

class _RenderSlideToPlace extends RenderProxyBox {
  _RenderSlideToPlace(this._progress);

  final Animation<double> _progress;

  /// The place the child leaves, until the new one is known.
  Offset? _from;

  /// Where the child sets off, as seen from its new place.
  Offset _start = Offset.zero;

  Offset get _place => (parentData! as BoxParentData).offset;
  Offset get _shift => _start * (1 - _progress.value);

  /// It may still be on its way from the last time.
  void leave() => _from = _place + _shift;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _progress.addListener(_onProgress);
  }

  @override
  void detach() {
    _progress.removeListener(_onProgress);
    super.detach();
  }

  void _onProgress() {
    markNeedsPaint();
    // Screen readers have to find the child where it is in the end.
    markNeedsSemanticsUpdate();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_from case final from?) {
      _start = from - _place;
      _from = null;
    }
    super.paint(context, offset + _shift);
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) =>
      transform.translateByDouble(_shift.dx, _shift.dy, 0, 1);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      result.addWithPaintOffset(
        offset: _shift,
        position: position,
        hitTest: (result, position) =>
            super.hitTestChildren(result, position: position),
      );
}

/// A [Column] that makes room for a child that is added, and closes the gap
/// when one goes. Its [children] are told apart by their keys.
class AnimatedColumn extends StatefulWidget {
  const AnimatedColumn({super.key, required this.children});

  final List<Widget> children;

  @override
  State<AnimatedColumn> createState() => _AnimatedColumnState();
}

class _AnimatedColumnState extends State<AnimatedColumn>
    with TickerProviderStateMixin {
  late final _rows = [for (final child in widget.children) _row(child, 1)];

  _ColumnRow _row(Widget child, double value) => _ColumnRow(
    child,
    AnimationController(vsync: this, duration: AppMotion.medium, value: value),
  );

  @override
  void didUpdateWidget(AnimatedColumn oldWidget) {
    super.didUpdateWidget(oldWidget);
    final moves = !AppMotion.reduceMotion(context);
    final children = {for (final child in widget.children) child.key!: child};
    for (final row in [..._rows]) {
      if (children.remove(row.child.key) case final child?) {
        row.child = child;
        if (row.leaves) {
          row.leaves = false;
          unawaited(row.controller.forward());
        }
      } else if (!row.leaves) {
        row.leaves = true;
        if (moves) {
          unawaited(row.controller.reverse().whenComplete(() => _remove(row)));
        } else {
          _remove(row);
        }
      }
    }
    // What is left is new.
    for (final (index, child) in widget.children.indexed) {
      if (!children.containsKey(child.key)) continue;
      final before = index == 0 ? null : widget.children[index - 1].key;
      final place = _rows.indexWhere((row) => row.child.key == before) + 1;
      final row = _row(child, moves ? 0 : 1);
      _rows.insert(place, row);
      unawaited(row.controller.forward());
    }
  }

  void _remove(_ColumnRow row) {
    if (!mounted) return;
    setState(() => _rows.remove(row));
    // The row is there until the next frame.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => row.controller.dispose(),
    );
  }

  @override
  void dispose() {
    for (final row in _rows) {
      row.controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final row in _rows)
        EasedAnimation(
          key: ValueKey(row.child.key),
          parent: row.controller,
          child: IgnorePointer(ignoring: row.leaves, child: row.child),
          builder: (_, eased, child) => SizeTransition(
            sizeFactor: eased,
            alignment: Alignment.topCenter,
            child: FadeTransition(opacity: eased, child: child),
          ),
        ),
    ],
  );
}

class _ColumnRow {
  _ColumnRow(this.child, this.controller);

  Widget child;
  final AnimationController controller;
  bool leaves = false;
}

/// Gives an icon a short turn when its button is pressed.
class TurnOnTap extends StatefulWidget {
  const TurnOnTap({
    super.key,
    required this.turns,
    this.enabled = true,
    required this.child,
  });

  /// How far it turns before it comes back, clockwise.
  final double turns;
  final bool enabled;
  final Widget child;

  @override
  State<TurnOnTap> createState() => _TurnOnTapState();
}

class _TurnOnTapState extends State<TurnOnTap>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );
  late final _turns = _controller.drive(
    TweenSequence([
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: widget.turns,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: widget.turns,
          end: 0.0,
        ).chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 2,
      ),
    ]),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerUp: !widget.enabled || AppMotion.reduceMotion(context)
        ? null
        : (event) {
            // A finger that slid off the button has not pressed it.
            if (context.size?.contains(event.localPosition) ?? false) {
              unawaited(_controller.forward(from: 0));
            }
          },
    child: RotationTransition(turns: _turns, child: widget.child),
  );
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
    // The finished entrance keeps this tree: leaving it out would rebuild the
    // child from scratch and cut off any tap on it.
    if (AppMotion.reduceMotion(context)) return widget.child;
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
