import 'dart:async';

import 'package:flutter/material.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/clipboard_helper.dart';

/// The icon of a copy button. It is a check mark for a moment once its [source]
/// has been copied, see [ClipboardHelper.copy].
class CopyIcon extends StatefulWidget {
  const CopyIcon(
    this.source, {
    super.key,
    this.icon = Icons.copy_outlined,
    this.size,
    this.color,
  });

  final Object source;
  final IconData icon;
  final double? size;
  final Color? color;

  @override
  State<CopyIcon> createState() => _CopyIconState();
}

class _CopyIconState extends State<CopyIcon> {
  /// Runs while the check mark is there.
  Timer? _copied;

  @override
  void initState() {
    super.initState();
    ClipboardHelper.copied.addListener(_onCopied);
  }

  @override
  void didUpdateWidget(CopyIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Something else is there to be copied now.
    if (oldWidget.source != widget.source) _reset();
  }

  @override
  void dispose() {
    ClipboardHelper.copied.removeListener(_onCopied);
    _copied?.cancel();
    super.dispose();
  }

  void _reset() {
    _copied?.cancel();
    _copied = null;
  }

  void _onCopied() {
    if (ClipboardHelper.copied.source != widget.source) return;
    // Another page may show the same number.
    if (ModalRoute.of(context)?.isCurrent == false) return;
    _copied?.cancel();
    setState(
      () => _copied = Timer(
        ClipboardHelper.messageDuration,
        () => setState(_reset),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final icon = _copied == null ? widget.icon : Icons.check;
    return AnimatedIconSwap(
      rotate: false,
      child: Icon(
        icon,
        key: ValueKey(icon),
        size: widget.size,
        color: widget.color,
      ),
    );
  }
}
