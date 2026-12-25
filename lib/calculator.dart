import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:simple_calculator/calculator_key.dart';
import 'package:simple_calculator/calculator_shortcuts.dart';
import 'package:simple_calculator/display.dart';
import 'package:simple_calculator/everyday_tools_page.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/history_sheet.dart';
import 'package:simple_calculator/key_controller.dart' as input;
import 'package:simple_calculator/key_pad.dart';
import 'package:simple_calculator/more_page.dart';
import 'package:simple_calculator/premium/premium_controller.dart';
import 'package:simple_calculator/premium/premium_page.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/unit_converter_page.dart';
import 'package:simple_calculator/util/desktop_window_helper.dart';
import 'package:simple_calculator/util/quick_actions_service.dart';
import 'package:simple_calculator/util/theme_model.dart';
import 'package:simple_calculator/util/ads_manager.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/shake_listener.dart';
import 'package:simple_calculator/util/clipboard_helper.dart';
import 'package:simple_calculator/util/input_feedback.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/page_heroes.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  static const double _sidebarBreakpoint = 960;

  final _calcState = ValueNotifier(Processor.state);
  bool _showHistorySidebar = true;

  BannerAd? _ad;
  bool _isAdLoaded = false;
  bool _bannerLoading = false;
  PremiumController? _premium;
  AppLifecycleListener? _premiumLifecycle;

  bool get _allowsAds => _premium?.allowsAds ?? true;

  // Shake detection
  ShakeListener? _shakeListener;
  StreamSubscription<input.KeyEvent>? _keySubscription;
  StreamSubscription<CalcState>? _processorSubscription;
  StreamSubscription<String>? _quickActionSubscription;

  @override
  void initState() {
    super.initState();
    _keySubscription = input.KeyController.listen(Processor.process);
    _processorSubscription = Processor.listen((state) {
      if (mounted) _calcState.value = state;
    });
    _quickActionSubscription = QuickActionsService.instance.listen(
      _handleQuickAction,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(QuickActionsService.instance.checkInitialAction());
    });
    Processor.refresh();

    final premium = context.read<PremiumController?>();
    if (defaultTargetPlatform == TargetPlatform.macOS && premium != null) {
      _premiumLifecycle = AppLifecycleListener(
        onResume: () => unawaited(premium.refreshEntitlement()),
      );
    }

    if (Platform.isAndroid || Platform.isIOS) {
      _premium = premium;
      _premium?.addListener(_syncBanner);
      // Plugin and sensor failures must not prevent the first calculator frame.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _syncBanner();
      });
      try {
        _shakeListener = ShakeListener(
          isEnabled: () => InputSettings.instance.shakeToUndoEnabled,
          onShake: () {
            if (!mounted ||
                ModalRoute.of(context)?.isCurrent != true ||
                !Processor.canUndo) {
              return;
            }
            Processor.undo();
            unawaited(InputFeedback.mediumImpact());
          },
        )..listen(accelerometerEventStream());
      } catch (error) {
        debugPrint('Shake-to-undo unavailable: $error');
      }
    }
  }

  void _syncBanner() {
    if (!mounted) return;
    if (_allowsAds) {
      unawaited(_loadBanner());
      return;
    }
    final ad = _ad;
    if (ad == null) return;
    setState(() {
      _ad = null;
      _isAdLoaded = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(AdsManager.disposeAd(ad));
    });
  }

  Future<void> _loadBanner() async {
    if (!_allowsAds || _bannerLoading || _ad != null) return;
    _bannerLoading = true;
    try {
      if (!await AdsManager.initialize() || !mounted || !_allowsAds) return;
      if (!AdsManager.isUsableAdUnit(AdsManager.bannerAdUnitId)) return;
      final ad = BannerAd(
        adUnitId: AdsManager.bannerAdUnitId,
        size: AdSize.banner,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            if (mounted && _allowsAds && identical(_ad, ad)) {
              setState(() => _isAdLoaded = true);
            }
          },
          onAdFailedToLoad: (ad, _) {
            if (!identical(_ad, ad)) return;
            _ad = null;
            unawaited(AdsManager.disposeAd(ad));
          },
        ),
      );
      _ad = ad;
      await ad.load();
    } catch (error) {
      debugPrint('Banner unavailable: $error');
      final ad = _ad;
      _ad = null;
      unawaited(AdsManager.disposeAd(ad));
    } finally {
      _bannerLoading = false;
    }
  }

  @override
  void dispose() {
    _premiumLifecycle?.dispose();
    _premium?.removeListener(_syncBanner);
    unawaited(_keySubscription?.cancel());
    unawaited(_processorSubscription?.cancel());
    unawaited(_quickActionSubscription?.cancel());
    _calcState.dispose();
    final ad = _ad;
    _ad = null;
    unawaited(AdsManager.disposeAd(ad));
    unawaited(_shakeListener?.dispose());
    super.dispose();
  }

  void _handleHistoryAction() {
    final wide = MediaQuery.sizeOf(context).width >= _sidebarBreakpoint;
    if (wide) {
      setState(() => _showHistorySidebar = !_showHistorySidebar);
      return;
    }
    _showHistoryModal();
  }

  void _showHistoryModal() {
    final model = Provider.of<ThemeModel>(context, listen: false);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      clipBehavior: Clip.antiAlias,
      backgroundColor: model.backgroundColor,
      sheetAnimationStyle: AppMotion.sheetAnimationStyle(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const HistorySheet(),
    );
  }

  void _openEverydayTools() {
    Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => const EverydayToolsPage()),
    );
  }

  void _handleQuickAction(String action) {
    if (!mounted) return;
    final navigator = Navigator.of(context);
    navigator.popUntil((route) => route.isFirst);
    switch (action) {
      case QuickActionsService.actionUnitConverter:
        navigator.push<void>(
          MaterialPageRoute(builder: (_) => const UnitConverterPage()),
        );
      case QuickActionsService.actionEverydayTools:
        _openEverydayTools();
      case QuickActionsService.actionHistory:
        _handleHistoryAction();
      case QuickActionsService.actionScientific:
        unawaited(_openScientific());
    }
  }

  Future<void> _openScientific() async {
    final premium = context.read<PremiumController?>();
    // The shortcut may have just started the app, before the purchase is known.
    await premium?.initialize();
    if (!mounted) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => premium != null && premium.isPremium
            ? PremiumTool.scientific.page(premium)
            : const PremiumPage(),
      ),
    );
  }

  void _correctOperand(OperandEdit operand) {
    AppMotion.showDialog<void>(
      context: context,
      builder: (_) => _CorrectOperandDialog(
        operand: operand,
        percent:
            operand.position == OperandPosition.right &&
            _calcState.value.rightOperandIsPercent,
      ),
    );
  }

  Widget _buildInputArea(BuildContext context, BoxConstraints constraints) {
    // Short windows have room for two 260-point panes, but little room
    // for a readable display above five rows of keys.
    final sideBySide =
        constraints.maxWidth >= 520 && constraints.maxHeight < 360;
    return ValueListenableBuilder<CalcState>(
      valueListenable: _calcState,
      builder: (context, state, _) {
        final display = Display(
          current: state.current,
          history: state.history,
          isResult: state.isResult,
          preview: state.preview,
          error: state.error,
          leftOperand: state.leftOperand,
          rightOperand: state.rightOperand,
          binaryOperator: state.binaryOperator,
          rightOperandIsPercent: state.rightOperandIsPercent,
          onCorrectOperand: _correctOperand,
          onBackspace: () => input.KeyController.fire(
            input.KeyEvent(const CalculatorKey(symbol: Keys.back)),
          ),
          onPaste: () => ClipboardHelper.paste(context),
        );
        final keypad = KeyPad(
          activeOperator: state.isResult ? null : state.binaryOperator,
          clearShowsAllClear: state.clearShowsAllClear,
          canClearEntry: state.canClearEntry,
        );
        if (sideBySide) {
          return Row(
            children: [
              Expanded(child: display),
              Expanded(child: Center(child: keypad)),
            ],
          );
        }
        final keypadHeight = constraints.maxHeight * 2 / 3;
        const margins = KeyPad.margin * 2;
        final keypadWidth = KeyPad.sizeWithin(
          math.max(0, constraints.maxWidth - margins),
          keypadHeight,
        ).width;
        return Column(
          children: [
            Expanded(
              // Keep the display and the keypad equally wide in low windows.
              child: SizedBox(width: keypadWidth + margins, child: display),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: keypadHeight),
              child: keypad,
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ThemeModel>(context);
    final allowsAds = context.select<PremiumController?, bool>(
      (premium) => premium?.allowsAds ?? true,
    );
    final showPremiumTools = context.select<PremiumController?, bool>(
      (premium) => premium?.isPremium ?? false,
    );
    final screenSize = MediaQuery.sizeOf(context);
    final screenHeight = screenSize.height;
    final isWide = screenSize.width >= _sidebarBreakpoint;
    final showSidebar = isWide && _showHistorySidebar;
    final strings = S.of(context);
    final toolbarColor = model.readableTextColor;
    final themeDuration = AppMotion.duration(context, AppMotion.theme);

    final isMacOS = defaultTargetPlatform == TargetPlatform.macOS;
    final safeWidth =
        screenSize.width - MediaQuery.paddingOf(context).horizontal;
    final compactToolbar = safeWidth < 380;
    // Keep all six Premium actions reachable in a 276-point safe area.
    final toolbarButtonStyle = IconButton.styleFrom(
      minimumSize: compactToolbar ? const Size.square(44) : const Size(44, 48),
      padding: EdgeInsets.all(compactToolbar ? 6 : 8),
      tapTargetSize: compactToolbar ? MaterialTapTargetSize.shrinkWrap : null,
    );

    final calculatorColumn = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: compactToolbar ? 6 : 12,
              ),
              child: Row(
                children: [
                  IconButton(
                    tooltip: strings.settings,
                    style: toolbarButtonStyle,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MorePage()),
                    ),
                    icon: Icon(
                      Icons.settings_outlined,
                      color: toolbarColor,
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: AnimatedDefaultTextStyle(
                          duration: themeDuration,
                          curve: AppMotion.curve,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: toolbarColor,
                                fontWeight: FontWeight.w700,
                              ) ??
                              TextStyle(
                                color: toolbarColor,
                                fontWeight: FontWeight.w700,
                              ),
                          child: const Text('SwiftSum'),
                        ),
                      ),
                    ),
                  ),
                  if (isMacOS)
                    ListenableBuilder(
                      listenable: DesktopWindowHelper.instance,
                      builder: (_, _) {
                        final pinned = DesktopWindowHelper.instance.alwaysOnTop;
                        return IconButton(
                          key: const ValueKey('toolbar-pin-window-button'),
                          tooltip: strings.alwaysOnTop,
                          style: toolbarButtonStyle,
                          onPressed: () => unawaited(
                            DesktopWindowHelper.instance.toggleAlwaysOnTop(),
                          ),
                          icon: AnimatedIconSwap(
                            child: Icon(
                              pinned ? Icons.push_pin : Icons.push_pin_outlined,
                              key: ValueKey(pinned),
                              color: toolbarColor,
                            ),
                          ),
                        );
                      },
                    ),
                  if (showPremiumTools)
                    IconButton(
                      tooltip: strings.premiumTools,
                      style: toolbarButtonStyle,
                      onPressed: () => Navigator.of(context).push<void>(
                        MaterialPageRoute(
                          builder: (_) => const PremiumPage(),
                        ),
                      ),
                      icon: IconTheme.merge(
                        data: IconThemeData(color: toolbarColor),
                        child: const ToolIcon.plain(PremiumPage.icon),
                      ),
                    ),
                  IconButton(
                    tooltip: strings.everydayTools,
                    style: toolbarButtonStyle,
                    onPressed: _openEverydayTools,
                    icon: Icon(
                      Icons.grid_view_rounded,
                      color: toolbarColor,
                    ),
                  ),
                  ValueListenableBuilder<CalcState>(
                    valueListenable: _calcState,
                    builder: (_, state, _) => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TurnOnTap(
                          turns: -0.1,
                          enabled: state.canUndo,
                          child: IconButton(
                            tooltip: strings.undo,
                            style: toolbarButtonStyle,
                            onPressed: state.canUndo ? Processor.undo : null,
                            color: toolbarColor,
                            disabledColor: toolbarColor.withValues(alpha: 0.35),
                            icon: const Icon(Icons.undo),
                          ),
                        ),
                        TurnOnTap(
                          turns: 0.1,
                          enabled: state.canRedo,
                          child: IconButton(
                            key: const ValueKey('toolbar-redo-button'),
                            tooltip: strings.redo,
                            style: toolbarButtonStyle,
                            onPressed: state.canRedo ? Processor.redo : null,
                            color: toolbarColor,
                            disabledColor: toolbarColor.withValues(alpha: 0.35),
                            icon: const Icon(Icons.redo),
                          ),
                        ),
                      ],
                    ),
                  ),
                  AnimatedContainer(
                    duration: AppMotion.duration(context, AppMotion.fast),
                    curve: AppMotion.curve,
                    decoration: BoxDecoration(
                      color: showSidebar
                          ? toolbarColor.withValues(
                              alpha: model.highContrastEnabled ? 0.22 : 0.12,
                            )
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      tooltip: strings.history,
                      style: toolbarButtonStyle,
                      onPressed: _handleHistoryAction,
                      icon: Icon(Icons.history, color: toolbarColor),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(child: LayoutBuilder(builder: _buildInputArea)),
            SizedBox(height: screenHeight <= 740 ? 8 : 24),
            // Banner ad
            if (!isMacOS && allowsAds && safeWidth >= AdSize.banner.width)
              SizedBox(
                width: AdSize.banner.width.toDouble(),
                height: AdSize.banner.height.toDouble(),
                child: _isAdLoaded && _ad != null
                    ? AdWidget(key: ObjectKey(_ad), ad: _ad!)
                    : const SizedBox.shrink(),
              )
            else
              // Keep the bottom keys tappable while clipboard feedback is visible.
              const SizedBox(height: 24),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );

    return CalculatorShortcuts(
      onKey: (symbol) => input.KeyController.fire(
        input.KeyEvent(CalculatorKey(symbol: symbol)),
      ),
      onUndo: Processor.undo,
      onRedo: Processor.redo,
      onCopy: () =>
          ClipboardHelper.copyNumber(context, _calcState.value.current),
      onPaste: () => ClipboardHelper.paste(context),
      onHistory: _handleHistoryAction,
      onTools: _openEverydayTools,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: model.backgroundColor,
        body: SafeArea(
          child: isWide
              ? Row(
                  children: [
                    Expanded(child: calculatorColumn),
                    _AnimatedHistorySidebar(
                      visible: _showHistorySidebar,
                      dividerColor: model.panelBorderColor,
                    ),
                  ],
                )
              : calculatorColumn,
        ),
      ),
    );
  }
}

class _AnimatedHistorySidebar extends StatefulWidget {
  const _AnimatedHistorySidebar({
    required this.visible,
    required this.dividerColor,
  });

  final bool visible;
  final Color dividerColor;

  @override
  State<_AnimatedHistorySidebar> createState() =>
      _AnimatedHistorySidebarState();
}

class _AnimatedHistorySidebarState extends State<_AnimatedHistorySidebar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    value: widget.visible ? 1.0 : 0.0,
    duration: AppMotion.slow,
    reverseDuration: AppMotion.medium,
  );

  @override
  void initState() {
    super.initState();
    _controller.addStatusListener(_onStatusChanged);
  }

  void _onStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.dismissed && mounted) {
      setState(() {});
    }
  }

  @override
  void didUpdateWidget(covariant _AnimatedHistorySidebar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.visible == oldWidget.visible) return;
    if (AppMotion.reduceMotion(context)) {
      _controller.value = widget.visible ? 1.0 : 0.0;
    } else if (widget.visible) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_onStatusChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.visible && _controller.isDismissed) {
      return const SizedBox.shrink();
    }
    return EasedAnimation(
      parent: _controller,
      builder: (context, eased, child) => AnimatedBuilder(
        animation: eased,
        child: child,
        builder: (context, child) {
          final t = eased.value;
          return ClipRect(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: t.clamp(0.0, 1.0),
              child: Opacity(
                opacity: t.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset((1 - t) * 24, 0),
                  child: child,
                ),
              ),
            ),
          );
        },
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          VerticalDivider(
            width: 1,
            thickness: 1,
            color: widget.dividerColor,
          ),
          const SizedBox(width: 340, child: HistorySheet(embedded: true)),
        ],
      ),
    );
  }
}

class _CorrectOperandDialog extends StatefulWidget {
  const _CorrectOperandDialog({required this.operand, required this.percent});

  final OperandEdit operand;
  final bool percent;

  @override
  State<_CorrectOperandDialog> createState() => _CorrectOperandDialogState();
}

class _CorrectOperandDialogState extends State<_CorrectOperandDialog> {
  late final _input = TextEditingController.fromValue(
    TextEditingValue(
      text: InputSettings.instance.localizeNumber(widget.operand.input),
      selection: TextSelection(
        baseOffset: 0,
        extentOffset: widget.operand.input.length,
      ),
    ),
  );
  OperandCorrection? _failure;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _save() {
    if (ModalRoute.of(context)?.isCurrent != true) return;
    final outcome = Processor.correctOperand(widget.operand, _input.text);
    if (outcome == OperandCorrection.applied) {
      Navigator.of(context).pop();
    } else {
      setState(() => _failure = outcome);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = context.watch<ThemeModel>();
    final ink = model.readableTextColor;
    final stale = _failure == OperandCorrection.stale;
    return AlertDialog(
      key: const ValueKey('correct-operand-dialog'),
      scrollable: true,
      backgroundColor: model.backgroundColor,
      title: Text(
        widget.operand.position == OperandPosition.left
            ? strings.editFirstOperand
            : strings.editSecondOperand,
        style: TextStyle(color: ink),
      ),
      content: ValueListenableBuilder<TextEditingValue>(
        valueListenable: _input,
        builder: (_, value, _) => TextField(
          controller: _input,
          autofocus: true,
          enabled: !stale,
          style: TextStyle(
            color: ink,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
          cursorColor: ink,
          keyboardType: const TextInputType.numberWithOptions(
            signed: true,
            decimal: true,
          ),
          textInputAction: TextInputAction.done,
          onChanged: (_) {
            if (_failure != null) setState(() => _failure = null);
          },
          onSubmitted: (_) => _save(),
          decoration: InputDecoration(
            labelText: strings.converterAmount,
            labelStyle: TextStyle(color: ink),
            suffixText: widget.percent ? '%' : null,
            suffixStyle: TextStyle(color: ink),
            suffixIcon: value.text.isEmpty || stale
                ? null
                : IconButton(
                    tooltip: strings.clearInput,
                    color: ink,
                    icon: const Icon(Icons.clear, size: 18),
                    onPressed: () {
                      _input.clear();
                      if (_failure != null) setState(() => _failure = null);
                    },
                  ),
            errorText: switch (_failure) {
              OperandCorrection.invalid => strings.formulaInvalidInput,
              OperandCorrection.stale => strings.operandChanged,
              _ => null,
            },
            errorStyle: TextStyle(color: ink),
            errorMaxLines: 3,
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel, style: TextStyle(color: ink)),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: ink,
            foregroundColor: model.backgroundColor,
          ),
          onPressed: stale ? null : _save,
          child: Text(strings.formulaSave),
        ),
      ],
    );
  }
}
