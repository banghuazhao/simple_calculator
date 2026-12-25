import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:simple_calculator/util/app_motion.dart';

/// Takes the whole app from one theme to the next. A theme that is chosen with
/// a tap spreads from that spot, otherwise the old one fades.
///
/// Widgets take on a new theme at different speeds: backgrounds at once, most
/// text over 200 ms. That alone would leave dark text on a dark page for a
/// moment, so a picture of the old theme goes away on top.
class ThemeCrossFade extends StatefulWidget {
  const ThemeCrossFade({super.key, required this.theme, required this.child});

  /// Differs whenever the colors do.
  final Object theme;
  final Widget child;

  @override
  State<ThemeCrossFade> createState() => _ThemeCrossFadeState();
}

class _ThemeCrossFadeState extends State<ThemeCrossFade>
    with SingleTickerProviderStateMixin {
  final _app = GlobalKey();
  late final AnimationController _controller = AnimationController(vsync: this)
    ..addStatusListener((status) {
      if (status.isCompleted) setState(() => _setPicture(null));
    });
  // Halfway between a light and a dark theme everything is gray, so that part
  // passes quickly.
  late final Animation<double> _opacity = _controller.drive(
    Tween(begin: 1.0, end: 0.0).chain(CurveTween(curve: Curves.easeInOutCubic)),
  );
  late final Animation<double> _spread = _controller.drive(
    CurveTween(curve: Curves.fastOutSlowIn),
  );
  ui.Image? _picture;

  /// Where the finger was just lifted, for as long as that can be what changed
  /// the theme.
  Offset? _tap;

  /// The spot the new theme spreads from.
  Offset? _source;

  void _onTap(PointerUpEvent event) {
    _tap = event.localPosition;
    WidgetsBinding.instance
      ..addPostFrameCallback((_) => _tap = null)
      ..ensureVisualUpdate();
  }

  void _setPicture(ui.Image? picture) {
    _picture?.dispose();
    _picture = picture;
  }

  @override
  void didUpdateWidget(ThemeCrossFade oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The system takes its light and dark previews right after the app is left.
    // They must not catch a half-finished fade.
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (oldWidget.theme == widget.theme ||
        AppMotion.reduceMotion(context) ||
        (lifecycle != null && lifecycle != AppLifecycleState.resumed)) {
      return;
    }
    final app = _app.currentContext?.findRenderObject();
    if (app is! RenderRepaintBoundary || !_isPainted(app)) return;
    _setPicture(
      app.toImageSync(pixelRatio: MediaQuery.devicePixelRatioOf(context)),
    );
    _source = _tap;
    _controller
      ..duration = _source == null ? AppMotion.theme : AppMotion.spread
      ..forward(from: 0);
  }

  /// Whether there is an up-to-date frame to take a picture of.
  static bool _isPainted(RenderRepaintBoundary app) {
    var painted = app.hasSize && !app.size.isEmpty;
    assert(() {
      painted = painted && !app.debugNeedsPaint;
      return true;
    }());
    return painted;
  }

  @override
  void dispose() {
    _setPicture(null);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      key: _app,
      child: Listener(
        onPointerUp: _onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            widget.child,
            if (_picture case final picture?)
              IgnorePointer(
                child: switch (_source) {
                  null => RawImage(
                    image: picture,
                    fit: BoxFit.fill,
                    opacity: _opacity,
                  ),
                  final source => ClipPath(
                    clipper: _Around(source, _spread),
                    child: RawImage(image: picture, fit: BoxFit.fill),
                  ),
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// Leaves out a circle that grows from [center] until nothing is left.
class _Around extends CustomClipper<Path> {
  const _Around(this.center, this.progress) : super(reclip: progress);

  final Offset center;
  final Animation<double> progress;

  @override
  Path getClip(Size size) {
    final farthest = Offset(
      math.max(center.dx, size.width - center.dx),
      math.max(center.dy, size.height - center.dy),
    ).distance;
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addOval(
        Rect.fromCircle(center: center, radius: farthest * progress.value),
      );
  }

  @override
  bool shouldReclip(_Around oldClipper) =>
      oldClipper.center != center || oldClipper.progress != progress;
}
