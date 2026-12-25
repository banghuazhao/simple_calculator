import 'dart:math' as math;

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/page_heroes.dart';
import 'package:simple_calculator/util/text_size.dart';
import 'package:simple_calculator/util/theme_model.dart';

/// The margins of a page's scrollable content. It runs on behind the home
/// indicator, but can always be scrolled clear of it.
EdgeInsets pagePadding(
  BuildContext context, {
  double side = 16,
  double top = 12,
}) => EdgeInsets.fromLTRB(
  side,
  top,
  side,
  24 + MediaQuery.paddingOf(context).bottom,
);

/// A page's name in its app bar. A long name gets smaller, then wraps.
class PageTitle extends StatelessWidget {
  const PageTitle(this.text, {super.key, this.icon});

  static const _minFontSize = 17.0;
  static const _iconSize = 28.0;
  static const _gap = 10.0;

  final String text;

  /// The tool's icon. A name that needs all the room does without it.
  final IconData? icon;

  bool _hasRoomForIcon(BuildContext context, double width) {
    final style = DefaultTextStyle.of(context).style;
    final name = textSize(
      context,
      text,
      style.copyWith(fontSize: _minFontSize),
    );
    return name.width.ceil() + _iconSize + _gap <= width;
  }

  @override
  Widget build(BuildContext context) {
    final name = AutoSizeText(
      text,
      maxLines: 1,
      minFontSize: _minFontSize,
      overflowReplacement: AutoSizeText(
        text,
        maxLines: 2,
        minFontSize: 12,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 16, height: 1.2),
      ),
    );
    final icon = this.icon;
    if (icon == null) return name;
    return LayoutBuilder(
      builder: (context, constraints) =>
          !_hasRoomForIcon(context, constraints.maxWidth)
          ? name
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ToolIcon.tile(icon, size: _iconSize),
                const SizedBox(width: _gap),
                Flexible(child: name),
              ],
            ),
    );
  }
}

/// Chips with the same gap between them in both directions.
class ChipGroup extends StatelessWidget {
  const ChipGroup({super.key, required this.children});

  static const _gap = 8.0;

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var invisible = 0.0;
    if (theme.materialTapTargetSize == MaterialTapTargetSize.padded) {
      // Touch screens add space around a chip to make it easier to hit.
      final label = theme.textTheme.labelLarge!;
      const paddingAndBorder = 2 * (8 + 1);
      final chip =
          MediaQuery.textScalerOf(context).scale(label.fontSize!) *
              label.height! +
          paddingAndBorder;
      invisible = math.max(0, kMinInteractiveDimension - chip);
    }
    return Wrap(
      spacing: _gap,
      runSpacing: _gap - invisible,
      children: [
        for (final child in children)
          if (child case SelectableChipAttributes(:final selected))
            SmoothChip(selected: selected, child: child)
          else
            child,
      ],
    );
  }
}

/// Lets a [ChoiceChip] or [FilterChip] change its colors smoothly. On its own,
/// one that is not selected anymore would turn white for a moment.
class SmoothChip extends StatelessWidget {
  const SmoothChip({super.key, required this.selected, required this.child});

  final bool selected;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = ChipTheme.of(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: selected ? 1 : 0),
      duration: AppMotion.duration(context, AppMotion.fast),
      curve: AppMotion.curve,
      child: child,
      builder: (_, value, child) {
        final color = Color.lerp(
          theme.backgroundColor,
          theme.selectedColor,
          value,
        );
        final label = TextStyle.lerp(
          theme.labelStyle,
          theme.secondaryLabelStyle,
          value,
        );
        return ChipTheme(
          data: theme.copyWith(
            color: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.disabled)
                  ? theme.disabledColor
                  : color,
            ),
            iconTheme: theme.iconTheme?.copyWith(color: label?.color),
            labelStyle: label,
            secondaryLabelStyle: label,
          ),
          child: child!,
        );
      },
    );
  }
}

/// A menu of choices that looks like the text fields next to it.
class PickerField<T> extends StatefulWidget {
  const PickerField({
    super.key,
    required this.label,
    required this.value,
    required this.values,
    required this.textOf,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<T> values;
  final String Function(T value) textOf;
  final ValueChanged<T> onChanged;

  @override
  State<PickerField<T>> createState() => _PickerFieldState<T>();
}

class _PickerFieldState<T> extends State<PickerField<T>> {
  @override
  void initState() {
    super.initState();
    FocusManager.instance.addHighlightModeListener(_onHighlightMode);
  }

  @override
  void dispose() {
    FocusManager.instance.removeHighlightModeListener(_onHighlightMode);
    super.dispose();
  }

  void _onHighlightMode(FocusHighlightMode mode) => setState(() {});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    final theme = Theme.of(context);
    // After a tap, focus stays here although there is nothing left to do.
    final touch =
        FocusManager.instance.highlightMode == FocusHighlightMode.touch;
    return DropdownButtonFormField<T>(
      initialValue: widget.value,
      isExpanded: true,
      borderRadius: BorderRadius.circular(14),
      dropdownColor: model.panelColor,
      iconEnabledColor: model.panelTextColor,
      style: theme.textTheme.titleMedium?.copyWith(color: model.panelTextColor),
      decoration: InputDecoration(
        labelText: widget.label,
        focusedBorder: touch ? theme.inputDecorationTheme.enabledBorder : null,
      ),
      onChanged: (value) {
        if (value is T) widget.onChanged(value);
      },
      items: [
        for (final value in widget.values)
          DropdownMenuItem(
            value: value,
            child: Text(
              widget.textOf(value),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
    );
  }
}

/// The buttons below a tool's results: stacked on phones with the main one on
/// top, side by side with the main one last where there is room.
class ResultActions extends StatelessWidget {
  const ResultActions({
    super.key,
    required this.primary,
    this.secondary = const [],
  });

  final Widget primary;
  final List<Widget> secondary;

  @override
  Widget build(BuildContext context) {
    Widget button(Widget child) => ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: child,
    );
    return LayoutBuilder(
      builder: (context, constraints) => constraints.maxWidth >= 440
          ? Row(
              spacing: 8,
              children: [
                for (final child in [...secondary, primary])
                  Expanded(child: button(child)),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                for (final child in [primary, ...secondary.reversed])
                  button(child),
              ],
            ),
    );
  }
}
