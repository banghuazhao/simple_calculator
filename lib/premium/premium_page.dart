import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/page_heroes.dart';
import 'package:simple_calculator/util/page_widgets.dart';
import 'package:simple_calculator/util/theme_model.dart';

import 'custom_theme_page.dart';
import 'formulas_page.dart';
import 'premium_controller.dart';
import 'programmer_page.dart';
import 'scientific_graph_page.dart';
import 'scientific_page.dart';

/// Everything Premium unlocks besides removing ads.
enum PremiumTool {
  scientific(ScientificPage.icon),
  graph(ScientificGraphPage.icon),
  programmer(ProgrammerPage.icon),
  formulas(FormulasPage.icon),
  theme(CustomThemePage.icon);

  const PremiumTool(this.icon);

  final IconData icon;

  String title(S strings) => switch (this) {
    scientific => strings.scientificCalculator,
    graph => strings.scientificGraph,
    programmer => strings.programmerMode,
    formulas => strings.reusableFormulas,
    theme => strings.customTheme,
  };

  String description(S strings) => switch (this) {
    scientific => strings.premiumScientificDescription,
    graph => strings.premiumGraphDescription,
    programmer => strings.premiumProgrammerDescription,
    formulas => strings.premiumFormulasDescription,
    theme => strings.customThemeDescription,
  };

  /// The tool itself. It turns into the offer if Premium is revoked.
  Widget page(PremiumController premium) {
    bool active() => premium.isPremium;
    return _gate(switch (this) {
      scientific => ScientificPage(guard: _gate, canUse: active),
      graph => const ScientificGraphPage(),
      programmer => const ProgrammerPage(),
      formulas => FormulasPage(guard: _gate, canEdit: active),
      theme => const CustomThemePage(),
    });
  }

  /// The same screen with sample values, for the preview.
  Widget get sample => switch (this) {
    scientific => const ScientificPage(initialExpression: 'sin(30) + 2^5'),
    graph => const ScientificGraphPage(
      initialExpression: 'sin(x)',
      degrees: false,
    ),
    programmer => const ProgrammerPage(),
    formulas => const FormulaSamplePage(),
    theme => const CustomThemePage(),
  };
}

Widget _gate(Widget tool) => _PremiumToolGate(tool: tool);

class PremiumPage extends StatefulWidget {
  const PremiumPage({super.key});

  static const icon = Icons.workspace_premium_outlined;

  @override
  State<PremiumPage> createState() => _PremiumPageState();
}

class _PremiumPageState extends State<PremiumPage> {
  PremiumOutcome? _outcome;
  bool _loadingPrice = false;

  Future<void> _run(Future<PremiumOutcome> Function() action) async {
    setState(() => _outcome = null);
    final outcome = await action();
    if (mounted) setState(() => _outcome = outcome);
  }

  Future<void> _loadPrice(PremiumController controller) async {
    setState(() {
      _loadingPrice = true;
      _outcome = null;
    });
    await controller.loadProduct();
    if (!mounted) return;
    setState(() {
      _loadingPrice = false;
      if (controller.price == null) _outcome = PremiumOutcome.unavailable;
    });
  }

  Future<void> _buy(PremiumController controller) => controller.price == null
      ? _loadPrice(controller)
      : _run(controller.purchase);

  Future<void> _open(PremiumTool tool, PremiumController controller) async {
    if (controller.isPremium) {
      await Navigator.of(
        context,
      ).push<void>(MaterialPageRoute(builder: (_) => tool.page(controller)));
      return;
    }
    final buy = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      clipBehavior: Clip.antiAlias,
      backgroundColor: context.read<ThemeModel>().backgroundColor,
      constraints: const BoxConstraints(maxWidth: 640),
      sheetAnimationStyle: AppMotion.sheetAnimationStyle(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _ToolPreviewSheet(tool),
    );
    if (buy == true && mounted) await _buy(controller);
  }

  Widget _panel(BuildContext context, ThemeModel model, Widget child) =>
      Material(
        animationDuration: AppMotion.duration(context, AppMotion.theme),
        color: model.panelColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: model.panelBorderColor),
        ),
        clipBehavior: Clip.antiAlias,
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    final premium = context.watch<PremiumController>();
    final model = context.watch<ThemeModel>();
    final strings = S.of(context);
    final textTheme = Theme.of(context).textTheme;
    final textColor = model.panelTextColor;
    final isPremium = premium.isPremium;
    final busy = premium.isChecking || premium.isBusy || _loadingPrice;
    final googlePlay = defaultTargetPlatform == TargetPlatform.android;
    final status = switch (_outcome) {
      PremiumOutcome.restored when isPremium => strings.premiumRestored,
      PremiumOutcome.pending when !isPremium => strings.premiumPending,
      PremiumOutcome.notPurchased when !isPremium =>
        googlePlay
            ? strings.premiumNotPurchasedGooglePlay
            : strings.premiumNotPurchased,
      PremiumOutcome.unavailable => strings.premiumUnavailable,
      PremiumOutcome.failed =>
        googlePlay ? strings.premiumFailedGooglePlay : strings.premiumFailed,
      _ => null,
    };

    Widget purchaseActions(Color foreground) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!isPremium)
          _BuyButton(
            ink: textColor,
            paper: model.panelColor,
            onPressed: busy ? null : () => _buy(premium),
          ),
        TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: foreground),
          onPressed: busy ? null : () => _run(premium.restore),
          icon: busy && isPremium ? const _Spinner() : null,
          label: Text(strings.premiumRestore, textAlign: TextAlign.center),
        ),
        AnimatedReveal(
          visible: status != null,
          child: status == null
              ? const SizedBox.shrink()
              : Semantics(
                  liveRegion: true,
                  child: Text(
                    status,
                    style: textTheme.bodyMedium?.copyWith(color: foreground),
                    textAlign: TextAlign.center,
                  ),
                ),
        ),
      ],
    );

    Widget toolTile(PremiumTool tool) => ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      iconColor: textColor,
      textColor: textColor,
      leading: ToolIcon.plain(tool.icon),
      title: Text(tool.title(strings)),
      subtitle: Text(tool.description(strings)),
      trailing: AnimatedIconSwap(
        rotate: false,
        child: isPremium
            ? const Icon(Icons.chevron_right_rounded, key: ValueKey('open'))
            : Icon(
                Icons.visibility_outlined,
                key: const ValueKey('preview'),
                semanticLabel: strings.premiumPreview,
              ),
      ),
      onTap: () => _open(tool, premium),
    );

    return Scaffold(
      backgroundColor: model.backgroundColor,
      appBar: AppBar(
        backgroundColor: model.backgroundColor,
        foregroundColor: model.readableTextColor,
        title: PageTitle(strings.premium),
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: pagePadding(context, top: 16),
              children: [
                StaggeredEntrance(
                  index: 0,
                  child: _panel(
                    context,
                    model,
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              IconTheme.merge(
                                data: IconThemeData(color: textColor),
                                child: ToolIcon.plain(
                                  isPremium
                                      ? Icons.verified_outlined
                                      : PremiumPage.icon,
                                  tag: PremiumPage.icon,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: AnimatedValueSwitcher(
                                  valueKey: isPremium,
                                  duration: AppMotion.medium,
                                  child: Text(
                                    isPremium
                                        ? strings.premiumActive
                                        : premium.offersAdRemoval
                                        ? strings.premiumOffer
                                        : strings.premiumOfferToolsOnly,
                                    style: textTheme.titleMedium?.copyWith(
                                      color: textColor,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (premium.offersAdRemoval) ...[
                            const SizedBox(height: 12),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.block_outlined, color: textColor),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    strings.premiumAdFree,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: textColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                          AnimatedReveal(
                            visible: !isPremium,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 16),
                              child: purchaseActions(textColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                StaggeredEntrance(
                  index: 1,
                  child: _panel(
                    context,
                    model,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedReveal(
                          visible: !isPremium,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                            child: Text(
                              strings.premiumPreviewHint,
                              style: textTheme.bodyMedium?.copyWith(
                                color: textColor,
                              ),
                            ),
                          ),
                        ),
                        for (final tool in PremiumTool.values) ...[
                          if (tool != PremiumTool.values.first)
                            Divider(
                              color: model.panelBorderColor,
                              height: 1,
                              indent: 16,
                              endIndent: 16,
                            ),
                          toolTile(tool),
                        ],
                      ],
                    ),
                  ),
                ),
                if (isPremium) ...[
                  const SizedBox(height: 16),
                  StaggeredEntrance(
                    index: 2,
                    child: purchaseActions(model.readableTextColor),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Buys Premium, or first looks up the price when it is not known yet.
class _BuyButton extends StatelessWidget {
  const _BuyButton({
    required this.ink,
    required this.paper,
    required this.onPressed,
  });

  final Color ink;
  final Color paper;

  /// Null while the store is busy.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final price = context.select<PremiumController, String?>(
      (premium) => premium.price,
    );
    if (price != null) {
      return FilledButton.icon(
        style: FilledButton.styleFrom(
          foregroundColor: paper,
          backgroundColor: ink,
          minimumSize: const Size(0, 48),
        ),
        onPressed: onPressed,
        icon: onPressed == null ? const _Spinner() : null,
        label: Text(
          '${strings.premiumBuy} · $price',
          textAlign: TextAlign.center,
        ),
      );
    }
    // As tall as the button, so that nothing moves when it arrives.
    if (onPressed == null) {
      return const SizedBox(height: 48, child: Center(child: _Spinner()));
    }
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        foregroundColor: ink,
        side: BorderSide(color: context.watch<ThemeModel>().panelBorderColor),
        minimumSize: const Size(0, 48),
      ),
      onPressed: onPressed,
      child: Text(
        defaultTargetPlatform == TargetPlatform.android
            ? strings.premiumCheckPriceGooglePlay
            : strings.premiumCheckPrice,
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _Spinner extends StatelessWidget {
  const _Spinner();

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: 18,
    child: CircularProgressIndicator(strokeWidth: 2),
  );
}

/// Shows what a tool looks like. Closes with true to buy Premium.
class _ToolPreviewSheet extends StatelessWidget {
  const _ToolPreviewSheet(this.tool);

  static const _screen = Size(390, 720);

  final PremiumTool tool;

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    final premium = context.watch<PremiumController>();
    final strings = S.of(context);
    final textTheme = Theme.of(context).textTheme;
    final ink = model.readableTextColor;
    final media = MediaQuery.of(context);
    const corners = BorderRadius.all(Radius.circular(28));

    // The real screen, scaled down to a picture.
    final picture = Semantics(
      image: true,
      label: strings.premiumPreview,
      child: ExcludeSemantics(
        child: ExcludeFocus(
          child: IgnorePointer(
            child: FittedBox(
              child: Container(
                foregroundDecoration: BoxDecoration(
                  border: Border.all(color: model.panelBorderColor, width: 2),
                  borderRadius: corners,
                ),
                child: ClipRRect(
                  borderRadius: corners,
                  child: SizedBox.fromSize(
                    size: _screen,
                    child: MediaQuery(
                      data: media.copyWith(
                        size: _screen,
                        padding: EdgeInsets.zero,
                        viewPadding: EdgeInsets.zero,
                        viewInsets: EdgeInsets.zero,
                        textScaler: TextScaler.noScaling,
                      ),
                      child: tool.sample,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                tool.title(strings),
                style: textTheme.titleLarge?.copyWith(color: ink),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tool.description(strings),
              style: textTheme.bodyMedium?.copyWith(color: ink),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: (media.size.height * 0.52).clamp(240.0, 520.0),
              child: picture,
            ),
            const SizedBox(height: 16),
            if (!premium.isPremium)
              _BuyButton(
                ink: ink,
                paper: model.backgroundColor,
                onPressed: premium.isChecking || premium.isBusy
                    ? null
                    : () => Navigator.pop(context, true),
              ),
          ],
        ),
      ),
    );
  }
}

class _PremiumToolGate extends StatefulWidget {
  const _PremiumToolGate({required this.tool});

  final Widget tool;

  @override
  State<_PremiumToolGate> createState() => _PremiumToolGateState();
}

class _PremiumToolGateState extends State<_PremiumToolGate> {
  bool _revoked = false;

  @override
  Widget build(BuildContext context) {
    final active = context.select<PremiumController, bool>(
      (premium) => premium.isPremium,
    );
    // A re-purchase opens a fresh tool, including any nested editor routes.
    if (!active) _revoked = true;
    return _revoked ? const PremiumPage() : widget.tool;
  }
}
