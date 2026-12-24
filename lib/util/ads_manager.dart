import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_consent.dart';

/// Centralised AdMob configuration and helpers.
///
/// ## Ad unit ID injection
///
/// IDs are resolved per build mode so production IDs never live in source:
///
///  * **Debug / profile builds** use Google's official sample ("test") unit IDs.
///    These are hardcoded below and are safe to commit — they never generate
///    real impressions and won't get the AdMob account flagged.
///  * **Release builds** use the real production unit IDs. They are *not* stored
///    in source. Instead they are injected at build time from a git-ignored
///    file via `--dart-define-from-file`:
///
///    ```
///    # debug (test ids, nothing to pass)
///    flutter run
///
///    # release / production (real ids injected from the git-ignored file)
///    flutter build apk    --dart-define-from-file=ad_ids.release.json
///    flutter build ipa    --dart-define-from-file=ad_ids.release.json
///    ```
///
///    See `ad_ids.release.example.json` for the expected keys, and
///    `scripts/build_release.sh` for a convenience wrapper.
class AdsManager {
  AdsManager._();

  static Future<bool>? _initialization;

  /// Ad services are optional and never gate the calculator's first frame.
  /// They start only once the user's consent allows it, see [AdConsent].
  static Future<bool> initialize() async {
    if (disableAllAdsForScreenshot ||
        (!Platform.isAndroid && !Platform.isIOS) ||
        !await AdConsent.instance.obtain()) {
      return false;
    }
    return _initialization ??= _initialize();
  }

  /// GMA native code can abort on an empty unit id; skip those requests.
  static bool isUsableAdUnit(String unitId) => unitId.trim().isNotEmpty;

  static Future<bool> _initialize() async {
    try {
      await MobileAds.instance
          .initialize()
          .timeout(const Duration(seconds: 15));
      return true;
    } catch (error) {
      debugPrint('Ads unavailable: $error');
      return false;
    }
  }

  static Future<void> disposeAd(Ad? ad) async {
    try {
      await ad?.dispose();
    } catch (error) {
      debugPrint('Ad cleanup unavailable: $error');
    }
  }

  /// Set to true before capturing App Store / Play Store screenshots so no
  /// ads are loaded or displayed.
  static bool disableAllAdsForScreenshot = false;

  // --- Google official sample/"test" unit IDs (safe to commit) -------------
  // https://developers.google.com/admob/flutter/test-ads
  static const String _testBannerAndroid =
      'ca-app-pub-3940256099942544/6300978111';
  static const String _testBannerIOS = 'ca-app-pub-3940256099942544/2934735716';
  static const String _testInterstitialAndroid =
      'ca-app-pub-3940256099942544/1033173712';
  static const String _testInterstitialIOS =
      'ca-app-pub-3940256099942544/4411468910';
  static const String _testAppOpenAndroid =
      'ca-app-pub-3940256099942544/9257395921';
  static const String _testAppOpenIOS =
      'ca-app-pub-3940256099942544/5575463023';

  // --- Production unit IDs, injected from the git-ignored release file ------
  // Empty by default so the app still compiles without the file; an empty ad
  // unit simply fails to load instead of showing a (test) ad in production.
  static const String _releaseBannerAndroid =
      String.fromEnvironment('BANNER_ANDROID');
  static const String _releaseBannerIOS = String.fromEnvironment('BANNER_IOS');
  static const String _releaseInterstitialAndroid =
      String.fromEnvironment('INTERSTITIAL_ANDROID');
  static const String _releaseInterstitialIOS =
      String.fromEnvironment('INTERSTITIAL_IOS');
  static const String _releaseAppOpenAndroid =
      String.fromEnvironment('APP_OPEN_ANDROID');
  static const String _releaseAppOpenIOS =
      String.fromEnvironment('APP_OPEN_IOS');

  static String _resolve({
    required String testAndroid,
    required String testIOS,
    required String releaseAndroid,
    required String releaseIOS,
  }) {
    if (disableAllAdsForScreenshot) return '';
    if (!Platform.isAndroid && !Platform.isIOS) {
      throw UnsupportedError('Ads are only supported on Android and iOS');
    }
    final bool android = Platform.isAndroid;
    if (kReleaseMode) {
      return android ? releaseAndroid : releaseIOS;
    }
    return android ? testAndroid : testIOS;
  }

  static String get bannerAdUnitId => _resolve(
        testAndroid: _testBannerAndroid,
        testIOS: _testBannerIOS,
        releaseAndroid: _releaseBannerAndroid,
        releaseIOS: _releaseBannerIOS,
      );

  static String get interstitialAdUnitId => _resolve(
        testAndroid: _testInterstitialAndroid,
        testIOS: _testInterstitialIOS,
        releaseAndroid: _releaseInterstitialAndroid,
        releaseIOS: _releaseInterstitialIOS,
      );

  static String get appOpenAdUnitId => _resolve(
        testAndroid: _testAppOpenAndroid,
        testIOS: _testAppOpenIOS,
        releaseAndroid: _releaseAppOpenAndroid,
        releaseIOS: _releaseAppOpenIOS,
      );

  // --- Interstitial frequency cap (user-friendly) --------------------------
  // Don't interrupt with an interstitial this soon after the last full-screen
  // ad, no matter how often the trigger (e.g. theme switching) fires.
  static const Duration interstitialMinInterval = Duration(seconds: 45);

  static bool get canShowInterstitial =>
      !disableAllAdsForScreenshot &&
      !AdState.closedFullScreenAdWithin(interstitialMinInterval);

  static void debugPrintID() {
    if (!kDebugMode) {
      // Loud warning if a production build forgot the injected release file.
      if (bannerAdUnitId.isEmpty) {
        debugPrint('⚠️  AdsManager: release ad unit IDs are EMPTY. '
            'Did you build with --dart-define-from-file=ad_ids.release.json?');
      }
      return;
    }
    debugPrint('AdsManager bannerAdUnitId: $bannerAdUnitId');
    debugPrint('AdsManager interstitialAdUnitId: $interstitialAdUnitId');
    debugPrint('AdsManager appOpenAdUnitId: $appOpenAdUnitId');
  }
}

/// Shared guard so two full-screen formats (interstitial / app open) never try
/// to show at the same time, or one right after the other.
class AdState {
  AdState._();
  static bool isShowingFullScreenAd = false;

  /// When the last full-screen ad of either format closed. Closing one resumes
  /// the app just like reopening it does, so each format has to keep its
  /// distance from the other one's ads too, not only from its own.
  @visibleForTesting
  static DateTime? lastFullScreenAdClosed;

  static void fullScreenAdClosed() {
    isShowingFullScreenAd = false;
    lastFullScreenAdClosed = DateTime.now();
  }

  static bool closedFullScreenAdWithin(Duration gap) {
    final last = lastFullScreenAdClosed;
    return last != null && DateTime.now().difference(last) < gap;
  }

  /// Set when the app itself opens a web page or another app. The next resume
  /// is then the user coming back from there, not reopening the calculator, and
  /// shows no app open ad.
  static bool openedLink = false;
}

/// Loads and shows App Open ads on app foreground, with a cooldown so a user
/// flipping in and out of the app isn't bombarded.
class AppOpenAdManager {
  AppOpenAdManager({
    bool Function()? adsAllowed,
    DateTime? processStartedAt,
  })  : _adsAllowed = adsAllowed,
        _processStartedAt = processStartedAt ?? DateTime.now();

  final bool Function()? _adsAllowed;
  final DateTime _processStartedAt;
  AppOpenAd? _appOpenAd;
  bool _isLoadingAd = false;
  bool _isShowingAd = false;
  DateTime? _appOpenLoadTime;

  /// Full-screen ads during the first seconds after process start coincide
  /// with Flutter/GMA setup and show up as launch crashes in Play vitals.
  static const Duration minProcessAgeBeforeShow = Duration(seconds: 8);

  /// Maximum time a loaded ad stays fresh before we reload (Google guidance).
  final Duration maxCacheDuration = const Duration(hours: 4);

  /// Minimum gap since the last full-screen ad — keeps it non-annoying.
  final Duration minShowInterval = const Duration(minutes: 1);

  bool get isAdAvailable => _appOpenAd != null;

  bool get _canLoadOrShow =>
      !AdsManager.disableAllAdsForScreenshot && (_adsAllowed?.call() ?? true);

  void discardCachedAd() {
    if (_isShowingAd) return;
    final ad = _appOpenAd;
    _appOpenAd = null;
    _appOpenLoadTime = null;
    unawaited(AdsManager.disposeAd(ad));
  }

  bool get _isExpired {
    final loaded = _appOpenLoadTime;
    return loaded == null ||
        DateTime.now().subtract(maxCacheDuration).isAfter(loaded);
  }

  Future<void> loadAd() async {
    if (!_canLoadOrShow ||
        _isLoadingAd ||
        isAdAvailable ||
        !AdsManager.isUsableAdUnit(AdsManager.appOpenAdUnitId)) {
      return;
    }
    _isLoadingAd = true;
    try {
      if (!await AdsManager.initialize() || !_canLoadOrShow) {
        _isLoadingAd = false;
        return;
      }
      await AppOpenAd.load(
        adUnitId: AdsManager.appOpenAdUnitId,
        request: const AdRequest(),
        adLoadCallback: AppOpenAdLoadCallback(
          onAdLoaded: onAdLoaded,
          onAdFailedToLoad: (error) {
            _isLoadingAd = false;
            debugPrint('AppOpenAd failed to load: $error');
          },
        ),
      );
    } catch (error) {
      _isLoadingAd = false;
      debugPrint('App open ad unavailable: $error');
    }
  }

  @visibleForTesting
  void onAdLoaded(AppOpenAd ad) {
    _isLoadingAd = false;
    if (!_canLoadOrShow) {
      unawaited(AdsManager.disposeAd(ad));
      return;
    }
    _appOpenLoadTime = DateTime.now();
    _appOpenAd = ad;
  }

  /// Shows the ad if one is ready, not on cooldown, and nothing else is on
  /// screen. Otherwise (re)loads one for next time.
  Future<void> showAdIfAvailable() async {
    if (!_canLoadOrShow) return;
    if (_isShowingAd || AdState.isShowingFullScreenAd) return;
    if (DateTime.now().difference(_processStartedAt) <
        minProcessAgeBeforeShow) {
      return;
    }

    if (!isAdAvailable || _isExpired) {
      discardCachedAd();
      loadAd();
      return;
    }

    if (AdState.closedFullScreenAdWithin(minShowInterval)) {
      return; // still on cooldown; keep the cached ad for later
    }

    _appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        _isShowingAd = true;
        AdState.isShowingFullScreenAd = true;
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingAd = false;
        AdState.isShowingFullScreenAd = false;
        unawaited(AdsManager.disposeAd(ad));
        _appOpenAd = null;
        loadAd();
      },
      onAdDismissedFullScreenContent: (ad) {
        _isShowingAd = false;
        AdState.fullScreenAdClosed();
        unawaited(AdsManager.disposeAd(ad));
        _appOpenAd = null;
        loadAd();
      },
    );
    // Reserve the full-screen slot before the asynchronous platform call, so
    // another foreground event cannot try to show the same ad twice.
    _isShowingAd = true;
    AdState.isShowingFullScreenAd = true;
    final ad = _appOpenAd!;
    try {
      await ad.show();
    } catch (error) {
      _isShowingAd = false;
      AdState.isShowingFullScreenAd = false;
      if (identical(_appOpenAd, ad)) _appOpenAd = null;
      unawaited(AdsManager.disposeAd(ad));
      debugPrint('App open ad could not be shown: $error');
    }
  }
}

/// Listens for app foreground events and shows an App Open ad when the user
/// returns to the app.
class AppLifecycleReactor with WidgetsBindingObserver {
  AppLifecycleReactor({
    required this.appOpenAdManager,
    this.refreshEntitlement,
  });

  final AppOpenAdManager appOpenAdManager;
  final Future<void> Function()? refreshEntitlement;

  void listen() => WidgetsBinding.instance.addObserver(this);

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final fromLink = AdState.openedLink;
      AdState.openedLink = false;
      unawaited(_onResume(showAd: !fromLink));
    }
  }

  Future<void> _onResume({required bool showAd}) async {
    await refreshEntitlement?.call();
    if (showAd &&
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) {
      await appOpenAdManager.showAdIfAvailable();
    }
  }
}
