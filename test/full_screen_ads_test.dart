import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:simple_calculator/util/ads_manager.dart';

class _AppOpenAd extends Fake implements AppOpenAd {
  int shown = 0;

  @override
  FullScreenContentCallback<AppOpenAd>? fullScreenContentCallback;

  @override
  Future<void> show() async {
    shown++;
    fullScreenContentCallback!.onAdShowedFullScreenContent!(this);
  }

  void close() =>
      fullScreenContentCallback!.onAdDismissedFullScreenContent!(this);

  @override
  Future<void> dispose() async {}
}

void main() {
  setUp(() {
    AdState.isShowingFullScreenAd = false;
    AdState.lastFullScreenAdClosed = null;
  });

  void lastAdClosed(Duration ago) =>
      AdState.lastFullScreenAdClosed = DateTime.now().subtract(ago);

  test('no app open ad right after an interstitial', () async {
    final ad = _AppOpenAd();
    final manager = AppOpenAdManager(processStartedAt: DateTime(2000))
      ..onAdLoaded(ad);

    // The app resumes when the interstitial closes, on some devices just before
    // the ad reports it.
    AdState.isShowingFullScreenAd = true;
    await manager.showAdIfAvailable();
    AdState.fullScreenAdClosed();
    await manager.showAdIfAvailable();
    expect(ad.shown, 0);

    lastAdClosed(manager.minShowInterval);
    await manager.showAdIfAvailable();
    expect(ad.shown, 1);
  });

  test('no interstitial right after an app open ad', () async {
    var allowed = true;
    final ad = _AppOpenAd();
    final manager = AppOpenAdManager(
      adsAllowed: () => allowed,
      processStartedAt: DateTime(2000),
    )..onAdLoaded(ad);
    expect(AdsManager.canShowInterstitial, isTrue);

    await manager.showAdIfAvailable();
    expect(ad.shown, 1);
    expect(AdState.isShowingFullScreenAd, isTrue);

    allowed = false; // keeps the manager from requesting its next ad
    ad.close();
    expect(AdState.isShowingFullScreenAd, isFalse);
    expect(AdsManager.canShowInterstitial, isFalse);

    lastAdClosed(AdsManager.interstitialMinInterval);
    expect(AdsManager.canShowInterstitial, isTrue);
  });
}
