import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/text_size.dart';
import 'package:simple_calculator/util/theme_model.dart';

/// Something that two pages have in common. It moves from its place on one to
/// its place on the other, also while a page is swiped back.
class PageHero extends StatelessWidget {
  const PageHero({
    super.key,
    required this.tag,
    required this.child,
    this.enabled = true,
    this.shuttle,
  });

  final Object tag;
  final bool enabled;

  /// What is shown on the way. By default that is what arrives.
  final HeroFlightShuttleBuilder? shuttle;
  final Widget child;

  @override
  Widget build(BuildContext context) => HeroMode(
    enabled: enabled && !AppMotion.reduceMotion(context),
    child: Hero(
      tag: tag,
      transitionOnUserGestures: true,
      curve: AppMotion.heroCurve(context),
      createRectTween: (begin, end) => RectTween(begin: begin, end: end),
      flightShuttleBuilder: shuttle,
      child: child,
    ),
  );
}

/// The icon of a tool. It moves from the list, or the button, that opens the
/// tool to the title of its page.
class ToolIcon extends StatelessWidget {
  /// On a tinted tile.
  const ToolIcon.tile(this.icon, {super.key, this.size = 40})
    : tag = null,
      tile = 1;

  /// Just the icon, in the color and size of the icons around it.
  const ToolIcon.plain(this.icon, {super.key, this.tag})
    : size = null,
      tile = 0;

  final IconData icon;

  /// The icon this tool has on the other pages, if it is not the same one.
  final IconData? tag;
  final double? size;

  /// How much there is of the tile behind the icon.
  final double tile;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final size = this.size ?? theme.size ?? 24;
    return PageHero(
      tag: tag ?? icon,
      shuttle: _shuttle,
      child: _ToolIconFace(icon, size: size, tile: tile, ink: theme.color),
    );
  }

  static Widget _shuttle(
    BuildContext context,
    Animation<double> animation,
    HeroFlightDirection direction,
    BuildContext from,
    BuildContext to,
  ) {
    _ToolIconFace face(BuildContext hero) =>
        (hero.widget as Hero).child as _ToolIconFace;
    final pushed = direction == HeroFlightDirection.push;
    final below = face(pushed ? from : to);
    final above = face(pushed ? to : from);
    return AnimatedBuilder(
      animation: animation,
      builder: (_, _) => _ToolIconFace.lerp(below, above, animation.value),
    );
  }
}

class _ToolIconFace extends StatelessWidget {
  const _ToolIconFace(
    this.icon, {
    required this.size,
    required this.tile,
    required this.ink,
  });

  _ToolIconFace.lerp(_ToolIconFace a, _ToolIconFace b, double t)
    : icon = t < 0.5 ? a.icon : b.icon,
      size = a.size + (b.size - a.size) * t,
      tile = a.tile + (b.tile - a.tile) * t,
      ink = Color.lerp(a.ink, b.ink, t);

  final IconData icon;
  final double size;
  final double tile;

  /// The color without a tile. On one, the tile decides.
  final Color? ink;

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    final fill = model.highContrastEnabled
        ? model.buttonColor3
        : Color.alphaBlend(
            model.buttonColor2.withValues(alpha: 0.18),
            model.panelColor,
          );
    // The tile is twice as big as its icon.
    return SizedBox.square(
      dimension: size,
      child: FittedBox(
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: fill.withValues(alpha: tile),
            borderRadius: BorderRadius.circular(12),
            border: model.highContrastEnabled
                ? Border.all(
                    color: model.panelBorderColor.withValues(alpha: tile),
                  )
                : null,
          ),
          child: AnimatedIconSwap(
            child: Icon(
              icon,
              key: ValueKey(icon),
              size: 40 - 20 * tile,
              color: Color.lerp(
                ink,
                ThemeModel.readableOn(fill, model.panelTextColor),
                tile,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Which result is on its way to the calculator, see [useInCalculator].
final _handedOver = ValueNotifier<String?>(null);

/// The calculator's number. It moves along to a page that shows it, and a
/// result that is used in the calculator moves to the display.
class NumberHero extends StatelessWidget {
  const NumberHero({
    super.key,
    required this.text,
    required this.style,
    this.alignment = Alignment.centerRight,
    required this.child,
  }) : name = null;

  /// The result of a tool. It only moves when it is used in the calculator.
  /// The [name] tells apart several results on a page that can be.
  const NumberHero.result({
    super.key,
    required this.text,
    required this.style,
    String this.name = '',
    required this.child,
  }) : alignment = Alignment.centerLeft;

  final String text;
  final TextStyle style;
  final Alignment alignment;
  final String? name;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    Widget hero({required bool enabled}) => PageHero(
      tag: 'calculator-number',
      enabled: enabled,
      shuttle: _shuttle,
      child: _HeroNumber(text, style, alignment, child),
    );
    if (name == null) return hero(enabled: true);
    return ValueListenableBuilder(
      valueListenable: _handedOver,
      builder: (_, handedOver, _) => hero(enabled: handedOver == name),
    );
  }

  static Widget _shuttle(
    BuildContext context,
    Animation<double> animation,
    HeroFlightDirection direction,
    BuildContext from,
    BuildContext to,
  ) {
    final start = _HeroNumber.of(from);
    final end = _HeroNumber.of(to);
    final startStyle = start.fittedStyle(from);
    final endStyle = end.fittedStyle(to);
    final pushed = direction == HeroFlightDirection.push;

    Widget text(String text, double opacity) => Opacity(
      opacity: opacity,
      child: Text(text, maxLines: 1, softWrap: false),
    );

    return AnimatedBuilder(
      animation: animation,
      builder: (_, _) {
        final t = pushed ? animation.value : 1 - animation.value;
        final changed = const Interval(0.05, 0.4).transform(t);
        return DefaultTextStyle(
          style: TextStyle.lerp(startStyle, endStyle, t)!,
          child: OverflowBox(
            minWidth: 0,
            minHeight: 0,
            maxWidth: double.infinity,
            maxHeight: double.infinity,
            alignment: Alignment.lerp(start.alignment, end.alignment, t)!,
            child: start.text == end.text
                ? text(end.text, 1)
                // A unit goes, more decimals come. What both have in common
                // stays put, so that only the rest seems to change.
                : Stack(
                    clipBehavior: Clip.none,
                    children: [
                      text(end.text, changed),
                      Positioned(left: 0, child: text(start.text, 1 - changed)),
                    ],
                  ),
          ),
        );
      },
    );
  }
}

/// Carries what [NumberHero] needs to draw the number on its way.
class _HeroNumber extends StatelessWidget {
  const _HeroNumber(this.text, this.style, this.alignment, this.child);

  static _HeroNumber of(BuildContext hero) =>
      (hero.widget as Hero).child as _HeroNumber;

  final String text;
  final TextStyle style;
  final Alignment alignment;
  final Widget child;

  /// The style with the size that makes the number fit in its place.
  TextStyle fittedStyle(BuildContext hero) {
    final place = hero.findRenderObject();
    if (place is! RenderBox || !place.hasSize) return style;
    final size = textSize(hero, text, style);
    final scale = math.min(
      place.size.width / size.width,
      place.size.height / size.height,
    );
    return scale < 1 ? style.apply(fontSizeFactor: scale) : style;
  }

  @override
  Widget build(BuildContext context) => child;
}

/// Puts a tool's result on the calculator and goes back there. The page's
/// [NumberHero.result] with this [name] moves along.
void useInCalculator(BuildContext context, double value, {String name = ''}) {
  Processor.useResult(value);
  _handedOver.value = name;
  final navigator = Navigator.of(context);
  final pages = navigator.widget.observers.whereType<OpenPages>();
  if (pages.isEmpty) {
    navigator.popUntil((route) => route.isFirst);
  } else {
    pages.first.closeAll();
  }
  // The number is on its way after the next frame.
  WidgetsBinding.instance.addPostFrameCallback((_) => _handedOver.value = null);
}

/// Keeps track of the open pages, which a [Navigator] does not tell.
class OpenPages extends NavigatorObserver {
  final _routes = <Route<dynamic>>[];

  /// Goes back to the first page as if the others had never been in between.
  /// Popping them one by one would show each of them on its way out.
  void closeAll() {
    if (_routes.length < 2) return;
    for (final route in _routes.sublist(1, _routes.length - 1)) {
      navigator!.removeRoute(route);
    }
    navigator!.pop();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _routes.add(route);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _routes.remove(route);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _routes.remove(route);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final index = _routes.indexWhere((route) => route == oldRoute);
    if (index >= 0 && newRoute != null) _routes[index] = newRoute;
  }
}
