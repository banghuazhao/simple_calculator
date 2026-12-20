import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:open_store/open_store.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/help_page.dart';
import 'package:simple_calculator/premium/custom_theme_page.dart';
import 'package:simple_calculator/premium/premium_controller.dart';
import 'package:simple_calculator/premium/premium_page.dart';
import 'package:simple_calculator/util/backup_manager.dart';
import 'package:simple_calculator/util/clipboard_helper.dart';
import 'package:simple_calculator/util/desktop_window_helper.dart';
import 'package:simple_calculator/util/theme_model.dart';
import 'package:simple_calculator/util/ads_manager.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/input_settings.dart';

import 'generated/l10n.dart';

const int maxFailedLoadAttempts = 3;

class MorePage extends StatefulWidget {
  const MorePage({super.key});

  @override
  State<MorePage> createState() => _MorePageState();
}

enum _ThemeFilter { all, light, dark }

class _MorePageState extends State<MorePage> {
  final Map<_ThemeFilter, ScrollController> _themeScrollControllers = {
    for (final filter in _ThemeFilter.values) filter: ScrollController(),
  };
  InterstitialAd? _interstitialAd;
  int _interstitialLoadAttempts = 0;
  bool _interstitialLoading = false;
  bool _themeChanged = false;
  _ThemeFilter _themeFilter = _ThemeFilter.all;
  PremiumController? _premium;

  bool get _allowsAds =>
      (Platform.isIOS || Platform.isAndroid) && (_premium?.allowsAds ?? true);

  void _syncInterstitial() {
    if (_allowsAds) {
      unawaited(_createInterstitialAd());
      return;
    }
    final ad = _interstitialAd;
    _interstitialAd = null;
    unawaited(AdsManager.disposeAd(ad));
  }

  Future<void> _createInterstitialAd() async {
    if (!mounted ||
        !_allowsAds ||
        _interstitialLoading ||
        _interstitialAd != null ||
        _interstitialLoadAttempts > maxFailedLoadAttempts) {
      return;
    }
    _interstitialLoading = true;
    try {
      if (!await AdsManager.initialize() || !mounted || !_allowsAds) {
        _interstitialLoading = false;
        return;
      }
      await InterstitialAd.load(
        adUnitId: AdsManager.interstitialAdUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            _interstitialLoading = false;
            if (!mounted || !_allowsAds) {
              unawaited(AdsManager.disposeAd(ad));
              return;
            }
            _interstitialAd = ad;
            _interstitialLoadAttempts = 0;
          },
          onAdFailedToLoad: (_) {
            _interstitialLoading = false;
            _interstitialLoadAttempts++;
            unawaited(_createInterstitialAd());
          },
        ),
      );
    } catch (error) {
      _interstitialLoading = false;
      debugPrint('Interstitial unavailable: $error');
    }
  }

  /// Shown once when leaving Settings after a theme change, never while the
  /// user is still browsing themes.
  void _showInterstitialAd() {
    final ad = _interstitialAd;
    if (ad == null ||
        !_allowsAds ||
        (_premium?.isBusy ?? false) ||
        AdState.isShowingFullScreenAd ||
        !AdsManager.canShowInterstitial) {
      return;
    }
    // The ad now owns its own disposal; this page may already be gone.
    _interstitialAd = null;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (InterstitialAd ad) {
        AdState.isShowingFullScreenAd = true;
        AdsManager.markInterstitialShown();
      },
      onAdDismissedFullScreenContent: (InterstitialAd ad) {
        AdState.isShowingFullScreenAd = false;
        ad.dispose();
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        AdState.isShowingFullScreenAd = false;
        ad.dispose();
      },
    );
    ad.show();
  }

  @override
  void initState() {
    super.initState();
    _premium = context.read<PremiumController?>();
    _premium?.addListener(_syncInterstitial);
    _syncInterstitial();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = _themeScrollControllers[_ThemeFilter.all]!;
      if (!mounted || !controller.hasClients) return;
      final index = context.read<ThemeModel>().activeThemeIndex;
      if (index <= 0) return;
      final target = (index * 90.0).clamp(
        0.0,
        controller.position.maxScrollExtent,
      );
      controller.jumpTo(target);
    });
  }

  @override
  void dispose() {
    for (final controller in _themeScrollControllers.values) {
      controller.dispose();
    }
    _premium?.removeListener(_syncInterstitial);
    unawaited(AdsManager.disposeAd(_interstitialAd));
    super.dispose();
  }

  Widget _themeIndexPicker({
    required String label,
    required int value,
    required ValueChanged<int> onChanged,
    required ThemeModel model,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Text(label),
      trailing: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: value,
          dropdownColor: model.backgroundColor,
          style: TextStyle(color: model.panelTextColor, fontSize: 14),
          onChanged: (selected) {
            if (selected != null) {
              onChanged(selected);
              _themeChanged = true;
            }
          },
          items: [
            for (var i = 0; i < ThemeModel.themeCount; i++)
              DropdownMenuItem(
                value: i,
                child: Text(ThemeModel.themeName(i)),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final premiumSupported = context.select<PremiumController?, bool>(
      (premium) => premium?.isSupported ?? false,
    );
    final isPremium = context.select<PremiumController?, bool>(
      (premium) => premium?.isPremium ?? false,
    );
    final showMoreApps = !Platform.isMacOS &&
        context.select<PremiumController?, bool>(
          (premium) => premium?.allowsAds ?? true,
        );
    List<MoreAppItem> items = [];

    var classicMemoryGame = MoreAppItem(
      Image.asset("assets/app_icons/classic_memory_game.png"),
      S.of(context).Classic_Memory_Game,
      () {
        OpenStore.instance.open(
          appStoreId: "1617593078",
          androidAppBundleId: "com.appsbay.classic_memory_game",
        );
      },
    );

    var imageGuru = MoreAppItem(
      Image.asset("assets/app_icons/image_guru.png"),
      S.of(context).Image_Guru,
      () {
        OpenStore.instance.open(
          appStoreId: "1625021625",
          androidAppBundleId: "",
        );
      },
    );

    var yesHabit = MoreAppItem(
      Image.asset("assets/app_icons/yes_habit.png"),
      S.of(context).Yes_Habit,
      () {
        OpenStore.instance.open(
          appStoreId: "1637643734",
          androidAppBundleId: "",
        );
      },
    );

    var tripMark = MoreAppItem(
      Image.asset("assets/app_icons/tripmark.png"),
      S.of(context).TripMark,
      () {
        OpenStore.instance.open(
          appStoreId: "6464474080",
          androidAppBundleId: "",
        );
      },
    );

    var shows = MoreAppItem(
      Image.asset("assets/app_icons/shows.png"),
      S.of(context).Shows,
      () {
        OpenStore.instance.open(
          appStoreId: "1624910011",
          androidAppBundleId: "com.appsbay.shows",
        );
      },
    );

    var relaxingUp = MoreAppItem(
      Image.asset("assets/app_icons/relaxing_up.png"),
      S.of(context).Relaxing_Up,
      () {
        OpenStore.instance.open(
          appStoreId: "1618712178",
          androidAppBundleId: "com.appsbay.relaxing_up",
        );
      },
    );

    var easyUnit = MoreAppItem(
      Image.asset("assets/app_icons/easy_unit.png"),
      S.of(context).Easy_Unit,
      () {
        OpenStore.instance.open(
          appStoreId: "1643640909",
          androidAppBundleId: "",
        );
      },
    );

    var fallingBlockPuzzle = MoreAppItem(
      Image.asset("assets/app_icons/falling_block_puzzle.png"),
      S.of(context).Falling_Block_Puzzle,
      () {
        OpenStore.instance.open(
          appStoreId: "1609440799",
          androidAppBundleId: "",
        );
      },
    );

    var simpleEnglishDictionary = MoreAppItem(
      Image.asset("assets/app_icons/simple_english_dictionary.png"),
      S.of(context).Simple_English_Dictionary,
      () {
        OpenStore.instance.open(
          appStoreId: "1611258200",
          androidAppBundleId: "com.appsbay.simple_english_dictionary",
        );
      },
    );

    var classicReversi = MoreAppItem(
      Image.asset("assets/app_icons/classic_reversi.png"),
      S.of(context).Classic_Reversi,
      () {
        OpenStore.instance.open(
          appStoreId: "1616580829",
          androidAppBundleId: "com.appsbay.classic_reversi",
        );
      },
    );

    var onlynote = MoreAppItem(
      Image.asset("assets/app_icons/onlynote.png"),
      S.of(context).Onlynote,
      () {
        OpenStore.instance.open(
          appStoreId: "1616516732",
          androidAppBundleId: "com.appsbay.onlynote",
        );
      },
    );

    var worldWeatherLive = MoreAppItem(
      Image.asset("assets/app_icons/world_weather_live.png"),
      S.of(context).World_Weather_Live,
      () {
        OpenStore.instance.open(
          appStoreId: "1612773646",
          androidAppBundleId: "com.appsbay.world_weather_live",
        );
      },
    );

    var wePlayPiano = MoreAppItem(
      Image.asset("assets/app_icons/we_play_piano.png"),
      S.of(context).We_Play_Piano,
      () {
        OpenStore.instance.open(
          appStoreId: "1625018611",
          androidAppBundleId: "com.appsbay.we_play_piano",
        );
      },
    );

    var sudokuLovers = MoreAppItem(
      Image.asset("assets/app_icons/sudoku_lovers.png"),
      S.of(context).Sudoku_Lovers,
      () {
        OpenStore.instance.open(
          appStoreId: "1620749798",
          androidAppBundleId: "com.appsbay.sudoku_lovers",
        );
      },
    );

    var instantFace = MoreAppItem(
      Image.asset("assets/app_icons/instant_face.png"),
      S.of(context).Instant_Face,
      () {
        OpenStore.instance.open(
          appStoreId: "1638563222",
          androidAppBundleId: "com.appsbay.instant_face",
        );
      },
    );

    var minesweeperGo = MoreAppItem(
      Image.asset("assets/app_icons/minesweeper_go.png"),
      S.of(context).Minesweeper_Go,
      () {
        OpenStore.instance.open(
          appStoreId: "1621899572",
          androidAppBundleId: "com.appsbay.classic_minesweeper",
        );
      },
    );

    if (Platform.isIOS) {
      items = [
        tripMark,
        fallingBlockPuzzle,
        yesHabit,
        relaxingUp,
        easyUnit,
        classicMemoryGame,
        sudokuLovers,
        imageGuru,
        wePlayPiano,
        minesweeperGo,
        shows,
        simpleEnglishDictionary,
        onlynote,
        instantFace,
        worldWeatherLive,
        classicReversi,
      ];
    } else {
      items = [
        sudokuLovers,
        relaxingUp,
        instantFace,
        minesweeperGo,
        classicMemoryGame,
        wePlayPiano,
        shows,
        simpleEnglishDictionary,
        onlynote,
        worldWeatherLive,
        classicReversi,
      ];
    }
    final model = context.watch<ThemeModel>();
    final strings = S.of(context);
    final canUseCustomTheme = isPremium || !premiumSupported;

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop && _themeChanged && !Platform.isMacOS) {
          _showInterstitialAd();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
          title: Text(strings.settings),
          leading: IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          backgroundColor: model.backgroundColor,
          foregroundColor: model.readableTextColor,
        ),
        backgroundColor: model.backgroundColor,
        body: SafeArea(
          top: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _SettingsGroup(
                      child: Column(
                        children: [
                          if (premiumSupported) ...[
                            ListTile(
                              leading: const Icon(
                                Icons.workspace_premium_outlined,
                              ),
                              title: Text(strings.premium),
                              trailing: const Icon(Icons.chevron_right_rounded),
                              onTap: () => Navigator.push<void>(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const PremiumPage(),
                                ),
                              ),
                            ),
                            Divider(
                              height: 1,
                              indent: 16,
                              endIndent: 16,
                              color: model.panelBorderColor,
                            ),
                          ],
                          ListTile(
                            leading: const Icon(Icons.help_outline),
                            title: Text(strings.helpAndShortcuts),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            onTap: () => Navigator.push<void>(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const HelpPage(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      children: [
                        _SettingsHeading(strings.theme),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8, right: 4),
                          child: AnimatedValueSwitcher(
                            valueKey: model.useCustomTheme
                                ? 'custom'
                                : model.activeThemeIndex,
                            alignment: AlignmentDirectional.centerEnd,
                            child: Text(
                              strings.themeActiveLabel(
                                model.useCustomTheme
                                    ? strings.customTheme
                                    : ThemeModel.themeName(
                                        model.activeThemeIndex,
                                      ),
                              ),
                              key: const ValueKey('active-theme-badge'),
                              style: Theme.of(context).textTheme.labelMedium
                                  ?.copyWith(
                                    color: model.mutedTextColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    _SettingsGroup(
                      child: Column(
                        children: [
                          const HighContrastSetting(),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  for (final (filter, label) in [
                                    (_ThemeFilter.all, strings.themeFilterAll),
                                    (
                                      _ThemeFilter.light,
                                      strings.themeFilterLight,
                                    ),
                                    (
                                      _ThemeFilter.dark,
                                      strings.themeFilterDark,
                                    ),
                                  ])
                                    ChoiceChip(
                                      key: ValueKey(
                                        'theme-filter-${filter.name}',
                                      ),
                                      label: Text(label),
                                      selected: _themeFilter == filter,
                                      visualDensity: VisualDensity.compact,
                                      onSelected: (_) {
                                        if (_themeFilter == filter) return;
                                        setState(() => _themeFilter = filter);
                                        final controller =
                                            _themeScrollControllers[filter]!;
                                        if (controller.hasClients) {
                                          final scrollDuration =
                                              AppMotion.duration(
                                                context,
                                                AppMotion.medium,
                                              );
                                          if (scrollDuration == Duration.zero) {
                                            controller.jumpTo(0);
                                          } else {
                                            unawaited(
                                              controller.animateTo(
                                                0,
                                                duration: scrollDuration,
                                                curve: AppMotion.emphasized,
                                              ),
                                            );
                                          }
                                        }
                                      },
                                    ),
                                ],
                              ),
                            ),
                          ),
                          Builder(
                            builder: (context) {
                              final visibleIndices = switch (_themeFilter) {
                                _ThemeFilter.all => List<int>.generate(
                                  ThemeModel.themeCount,
                                  (i) => i,
                                ),
                                _ThemeFilter.light =>
                                  ThemeModel.lightThemeIndices,
                                _ThemeFilter.dark =>
                                  ThemeModel.darkThemeIndices,
                              };
                              return SizedBox(
                                height: 204,
                                child: AnimatedSwitcher(
                                  duration: AppMotion.duration(
                                    context,
                                    AppMotion.medium,
                                  ),
                                  switchInCurve: AppMotion.emphasized,
                                  switchOutCurve: AppMotion.exitCurve,
                                  child: ListView.separated(
                                    key: ValueKey(_themeFilter),
                                    controller:
                                        _themeScrollControllers[_themeFilter],
                                    scrollDirection: Axis.horizontal,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 4,
                                    ),
                                    itemCount: visibleIndices.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(width: 8),
                                    itemBuilder: (context, pos) {
                                      final index = visibleIndices[pos];
                                      return _ThemePreview(
                                        number: index + 1,
                                        name: ThemeModel.themeName(index),
                                        selected:
                                            !model.useCustomTheme &&
                                            index == model.activeThemeIndex,
                                        onTap: () {
                                          if (!model.useCustomTheme &&
                                              !model.followSystemTheme &&
                                              index == model.themeColor) {
                                            return;
                                          }
                                          model.switchTheme(index);
                                          _themeChanged = true;
                                        },
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 8),
                          Divider(
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                            color: model.panelBorderColor,
                          ),
                          SwitchListTile.adaptive(
                            key: const ValueKey('follow-system-theme-setting'),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                            title: Text(strings.followSystemTheme),
                            subtitle: Text(
                              strings.followSystemThemeDescription,
                            ),
                            value: model.followSystemTheme,
                            onChanged: (enabled) {
                              model.setFollowSystemTheme(enabled);
                              _themeChanged = true;
                            },
                            activeThumbColor: model.highContrastEnabled
                                ? Colors.black
                                : null,
                            activeTrackColor: model.highContrastEnabled
                                ? Colors.white
                                : null,
                            inactiveThumbColor: model.highContrastEnabled
                                ? Colors.white
                                : null,
                            inactiveTrackColor: model.highContrastEnabled
                                ? const Color(0xff444444)
                                : null,
                          ),
                          AnimatedReveal(
                            visible: model.followSystemTheme,
                            child: Column(
                              children: [
                                _themeIndexPicker(
                                  label: strings.lightTheme,
                                  value: model.lightThemeIndex,
                                  onChanged: model.setLightThemeIndex,
                                  model: model,
                                ),
                                _themeIndexPicker(
                                  label: strings.darkTheme,
                                  value: model.darkThemeIndex,
                                  onChanged: model.setDarkThemeIndex,
                                  model: model,
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                            color: model.panelBorderColor,
                          ),
                          ListTile(
                            leading: const Icon(Icons.palette_outlined),
                            title: Text(strings.customTheme),
                            subtitle: Text(strings.customThemeDescription),
                            trailing: Icon(
                              canUseCustomTheme
                                  ? Icons.chevron_right_rounded
                                  : Icons.workspace_premium_outlined,
                            ),
                            onTap: () => Navigator.push<void>(
                              context,
                              MaterialPageRoute(
                                builder: (_) => canUseCustomTheme
                                    ? const CustomThemePage()
                                    : const PremiumPage(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const InputSettingsSection(),
                    const SizedBox(height: 16),
                    const _BackupSection(),
                    if (showMoreApps) ...[
                      const SizedBox(height: 24),
                      _SettingsHeading(strings.MoreApps),
                      for (final item in items) MoreAppsRow.factory(item),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsHeading extends StatelessWidget {
  const _SettingsHeading(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Semantics(
        header: true,
        child: AnimatedDefaultTextStyle(
          duration: AppMotion.duration(context, AppMotion.theme),
          curve: AppMotion.curve,
          style:
              Theme.of(context).textTheme.titleMedium?.copyWith(
                color: model.readableTextColor,
                fontWeight: FontWeight.w600,
              ) ??
              TextStyle(
                color: model.readableTextColor,
                fontWeight: FontWeight.w600,
              ),
          child: Text(title),
        ),
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    return Material(
      animationDuration: AppMotion.duration(context, AppMotion.theme),
      color: model.panelColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: model.panelBorderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTileTheme(
        iconColor: model.panelTextColor,
        textColor: model.panelTextColor,
        child: child,
      ),
    );
  }
}

class _ThemePreview extends StatelessWidget {
  const _ThemePreview({
    required this.number,
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final int number;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    final radius = BorderRadius.circular(12);
    final selectionColor = model.panelTextColor;
    final motionDuration = AppMotion.duration(context, AppMotion.medium);

    return Semantics(
      label: '${S.of(context).theme} $number',
      hint: name,
      selected: selected,
      button: true,
      onTap: onTap,
      excludeSemantics: true,
      child: PressScale(
        pressedScale: 0.94,
        hoverScale: 1.03,
        child: SizedBox(
          width: 82,
          child: Column(
            children: [
              Expanded(
                child: AnimatedScale(
                  scale: selected ? 1.03 : 1.0,
                  duration: motionDuration,
                  curve: AppMotion.emphasized,
                  child: AnimatedContainer(
                    duration: motionDuration,
                    curve: AppMotion.curve,
                    decoration: BoxDecoration(
                      borderRadius: radius,
                      border: Border.all(
                        color: selected
                            ? selectionColor
                            : model.panelBorderColor,
                        width: selected ? 2.2 : 1,
                      ),
                      boxShadow: selected && !model.highContrastEnabled
                          ? [
                              BoxShadow(
                                color: selectionColor.withValues(alpha: 0.16),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : const [],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Material(
                        color: Colors.transparent,
                        child: Ink(
                          width: 82,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                'assets/theme/theme$number.png',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: InkWell(
                            onTap: onTap,
                            child: Align(
                              alignment: AlignmentDirectional.topEnd,
                              child: Padding(
                                padding: const EdgeInsets.all(6),
                                child: AnimatedIconSwap(
                                  child: selected
                                      ? DecoratedBox(
                                          key: const ValueKey('selected'),
                                          decoration: BoxDecoration(
                                            color: selectionColor,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(4),
                                            child: Icon(
                                              Icons.check_rounded,
                                              size: 16,
                                              color: ThemeModel.readableOn(
                                                selectionColor,
                                                model.panelColor,
                                              ),
                                            ),
                                          ),
                                        )
                                      : const SizedBox.shrink(
                                          key: ValueKey('unselected'),
                                        ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onTap,
                child: AnimatedDefaultTextStyle(
                  duration: motionDuration,
                  curve: AppMotion.curve,
                  style: TextStyle(
                    color: model.panelTextColor,
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HighContrastSetting extends StatelessWidget {
  const HighContrastSetting({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ThemeModel>(context);
    final strings = S.of(context);
    return SwitchListTile.adaptive(
      key: const ValueKey('high-contrast-setting'),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Text(strings.highContrast),
      subtitle: Text(strings.highContrastDescription),
      value: model.highContrastEnabled,
      onChanged: model.setHighContrastEnabled,
      activeThumbColor: model.highContrastEnabled ? Colors.black : null,
      activeTrackColor: model.highContrastEnabled ? Colors.white : null,
      inactiveThumbColor: model.highContrastEnabled ? Colors.white : null,
      inactiveTrackColor: model.highContrastEnabled
          ? const Color(0xff444444)
          : null,
    );
  }
}

class InputSettingsSection extends StatelessWidget {
  const InputSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ThemeModel>(context);
    final strings = S.of(context);
    final settings = InputSettings.instance;

    Widget switchRow({
      required Key key,
      required String title,
      required String subtitle,
      required bool value,
      required ValueChanged<bool> onChanged,
    }) => SwitchListTile.adaptive(
      key: key,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Text(title),
      subtitle: Text(subtitle),
      value: value,
      onChanged: onChanged,
      activeThumbColor: model.highContrastEnabled ? Colors.black : null,
      activeTrackColor: model.highContrastEnabled ? Colors.white : null,
      inactiveThumbColor: model.highContrastEnabled ? Colors.white : null,
      inactiveTrackColor: model.highContrastEnabled
          ? const Color(0xff444444)
          : null,
    );

    Widget divider() => Divider(
      height: 1,
      indent: 16,
      endIndent: 16,
      color: model.panelBorderColor,
    );

    return AnimatedBuilder(
      animation: settings,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SettingsHeading(strings.inputSettings),
          _SettingsGroup(
            child: Column(
              children: [
                switchRow(
                  key: const ValueKey('haptics-setting'),
                  title: strings.hapticFeedback,
                  subtitle: strings.hapticFeedbackDescription,
                  value: settings.hapticsEnabled,
                  onChanged: settings.setHapticsEnabled,
                ),
                divider(),
                switchRow(
                  key: const ValueKey('sound-effects-setting'),
                  title: strings.soundEffects,
                  subtitle: strings.soundEffectsDescription,
                  value: settings.soundEffectsEnabled,
                  onChanged: settings.setSoundEffectsEnabled,
                ),
                divider(),
                switchRow(
                  key: const ValueKey('shake-setting'),
                  title: strings.shakeToUndo,
                  subtitle: strings.shakeToUndoDescription,
                  value: settings.shakeToUndoEnabled,
                  onChanged: settings.setShakeToUndoEnabled,
                ),
                divider(),
                switchRow(
                  key: const ValueKey('thousands-separator-setting'),
                  title: strings.thousandsSeparator,
                  subtitle: strings.thousandsSeparatorDescription,
                  value: settings.thousandsSeparatorEnabled,
                  onChanged: settings.setThousandsSeparatorEnabled,
                ),
                divider(),
                switchRow(
                  key: const ValueKey('comma-decimal-setting'),
                  title: strings.commaDecimal,
                  subtitle: strings.commaDecimalDescription,
                  value: settings.commaDecimalEnabled,
                  onChanged: settings.setCommaDecimalEnabled,
                ),
                divider(),
                switchRow(
                  key: const ValueKey('repeat-equals-setting'),
                  title: strings.repeatEquals,
                  subtitle: strings.repeatEqualsDescription,
                  value: settings.repeatEqualsEnabled,
                  onChanged: settings.setRepeatEqualsEnabled,
                ),
                if (defaultTargetPlatform == TargetPlatform.macOS) ...[
                  divider(),
                  ListenableBuilder(
                    listenable: DesktopWindowHelper.instance,
                    builder: (_, _) => switchRow(
                      key: const ValueKey('always-on-top-setting'),
                      title: strings.alwaysOnTop,
                      subtitle: strings.alwaysOnTopDescription,
                      value: DesktopWindowHelper.instance.alwaysOnTop,
                      onChanged: (enabled) => unawaited(
                        DesktopWindowHelper.instance.setAlwaysOnTop(enabled),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BackupSection extends StatelessWidget {
  const _BackupSection();

  Future<void> _exportBackup(BuildContext context) async {
    final model = context.read<ThemeModel>();
    final strings = S.of(context);
    final jsonText = BackupManager.exportJson(model);
    await ClipboardHelper.copy(
      context,
      jsonText,
      confirmation: strings.backupCopied,
    );
  }

  Future<void> _importBackup(BuildContext context) async {
    final jsonText = await AppMotion.showDialog<String>(
      context: context,
      builder: (_) => const _BackupImportDialog(),
    );
    if (!context.mounted || jsonText == null) return;
    final restored = await BackupManager.importJson(
      jsonText,
      context.read<ThemeModel>(),
    );
    if (!context.mounted) return;
    final strings = S.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            restored ? strings.backupImportSuccess : strings.backupImportFailed,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    final strings = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SettingsHeading(strings.backupAndRestore),
        _SettingsGroup(
          child: Column(
            children: [
              ListTile(
                key: const ValueKey('backup-export-tile'),
                leading: const Icon(Icons.upload_file_outlined),
                title: Text(strings.backupExport),
                subtitle: Text(strings.backupExportDescription),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => unawaited(_exportBackup(context)),
              ),
              Divider(
                height: 1,
                indent: 16,
                endIndent: 16,
                color: model.panelBorderColor,
              ),
              ListTile(
                key: const ValueKey('backup-import-tile'),
                leading: const Icon(Icons.download_outlined),
                title: Text(strings.backupImport),
                subtitle: Text(strings.backupImportDescription),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => unawaited(_importBackup(context)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BackupImportDialog extends StatefulWidget {
  const _BackupImportDialog();

  @override
  State<_BackupImportDialog> createState() => _BackupImportDialogState();
}

class _BackupImportDialogState extends State<_BackupImportDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    try {
      final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
      if (mounted && text != null) _controller.text = text;
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    final strings = S.of(context);
    final ink = model.readableTextColor;
    final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: ink),
    );
    return AlertDialog(
      scrollable: true,
      backgroundColor: model.backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: model.panelBorderColor),
      ),
      title: Text(strings.backupImport, style: TextStyle(color: ink)),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              key: const ValueKey('backup-import-field'),
              controller: _controller,
              minLines: 4,
              maxLines: 8,
              style: TextStyle(color: ink, fontSize: 12),
              decoration: InputDecoration(
                hintText: strings.backupPasteHint,
                hintStyle: TextStyle(color: ink.withValues(alpha: 0.6)),
                border: outline,
                enabledBorder: outline,
                focusedBorder: outline.copyWith(
                  borderSide: BorderSide(color: ink, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: _paste,
                icon: Icon(Icons.content_paste_outlined, color: ink),
                label: Text(strings.pasteNumber, style: TextStyle(color: ink)),
              ),
            ),
          ],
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
          onPressed: () => Navigator.of(context).pop(_controller.text),
          child: Text(strings.backupImportAction),
        ),
      ],
    );
  }
}

class MoreAppItem {
  final Image appIcon;
  final String title;
  final void Function() onTap;

  const MoreAppItem(this.appIcon, this.title, this.onTap);
}

class MoreAppsRow extends StatelessWidget {
  final Image appIcon;
  final IconData trailingIcon;
  final String title;
  final void Function() onTap;

  const MoreAppsRow({
    super.key,
    this.trailingIcon = Icons.chevron_right_rounded,
    required this.appIcon,
    required this.title,
    required this.onTap,
  });

  MoreAppsRow.factory(MoreAppItem moreAppItem, {super.key})
    : appIcon = moreAppItem.appIcon,
      trailingIcon = Icons.chevron_right_rounded,
      title = moreAppItem.title,
      onTap = moreAppItem.onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: _SettingsGroup(
        child: ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(height: 40, width: 40, child: appIcon),
          ),
          trailing: Icon(trailingIcon),
          title: Text(title),
          onTap: onTap,
        ),
      ),
    );
  }
}

class MoreRow extends StatelessWidget {
  final IconData leadingIcon;
  final IconData trailingIcon;
  final String title;
  final void Function() onTap;

  const MoreRow({
    super.key,
    this.trailingIcon = Icons.chevron_right_rounded,
    required this.leadingIcon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ListTile(
        leading: Icon(leadingIcon),
        trailing: Icon(trailingIcon),
        title: Text(title),
      ),
    );
  }
}
