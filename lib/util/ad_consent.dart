import 'dart:async';
import 'dart:io';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The calls this app makes to Google's User Messaging Platform (UMP) and to
/// Apple's tracking prompt. Tests pass their own.
class ConsentPlatform {
  const ConsentPlatform();

  /// Lets a debug build on a simulator or emulator act as if it were in Europe:
  /// `flutter run --dart-define=CONSENT_TEST_EEA=true`.
  static const _testEea = bool.fromEnvironment('CONSENT_TEST_EEA');

  /// Asks Google which privacy message, if any, applies to this user.
  Future<void> update() {
    final done = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(
        consentDebugSettings: kDebugMode && _testEea
            ? ConsentDebugSettings(
                debugGeography: DebugGeography.debugGeographyEea,
              )
            : null,
      ),
      done.complete,
      (error) => done.completeError(error.message),
    );
    return done.future;
  }

  Future<void> showFormIfRequired() =>
      ConsentForm.loadAndShowConsentFormIfRequired(_throwOnError);

  Future<bool> canRequestAds() => ConsentInformation.instance.canRequestAds();

  Future<bool> canChange() async =>
      await ConsentInformation.instance.getPrivacyOptionsRequirementStatus() ==
      PrivacyOptionsRequirementStatus.required;

  Future<void> showOptions() =>
      ConsentForm.showPrivacyOptionsForm(_throwOnError);

  /// Asks for Apple's tracking permission, unless the user has just refused the
  /// same thing in Google's form.
  Future<void> requestTracking() async {
    if (!Platform.isIOS) return;
    // The form saves its result in the IAB's standard keys: one digit for each
    // purpose, the first of which is access to the device.
    final saved = SharedPreferencesAsync();
    if (await saved.getInt('IABTCF_gdprApplies') == 1) {
      final purposes = await saved.getString('IABTCF_PurposeConsents');
      if (purposes == null || !purposes.startsWith('1')) return;
    }
    await AppTrackingTransparency.requestTrackingAuthorization();
  }

  static void _throwOnError(FormError? error) {
    if (error != null) throw StateError(error.message);
  }
}

/// Gets the user's permission before any ad is requested.
///
/// Google requires a certified consent form in the EEA, the UK and Switzerland.
/// Its text and languages come from the AdMob console (Privacy & messaging);
/// where no message applies, nothing is shown.
class AdConsent {
  AdConsent({this.platform = const ConsentPlatform()});

  static final AdConsent instance = AdConsent();

  final ConsentPlatform platform;

  /// Whether Settings must offer a way to change the choice.
  final ValueNotifier<bool> canChange = ValueNotifier(false);

  Future<void>? _asking;
  bool _asked = false;

  /// Whether ads may be requested, after showing the form if one is due.
  Future<bool> obtain() async {
    try {
      if (!_asked) {
        final asking = _asking ??= _ask().whenComplete(() => _asking = null);
        // A choice made in an earlier launch counts while this one is checked.
        if (await platform.canRequestAds()) return true;
        await asking;
      }
      return await platform.canRequestAds();
    } catch (error) {
      debugPrint('Ad consent unavailable: $error');
      return false;
    }
  }

  /// Runs once per launch, or again on the next ad request while ads are not
  /// allowed because it failed.
  Future<void> _ask() async {
    try {
      await platform.update();
      canChange.value = await platform.canChange();
      await platform.showFormIfRequired();
      _asked = true;
    } catch (error) {
      debugPrint('Ad consent not updated: $error');
    }
    try {
      // Even after a failure, Google allows ads if the user chose earlier or if
      // the AdMob console has no published message.
      if (await platform.canRequestAds()) {
        _asked = true;
        await platform.requestTracking();
      }
    } catch (error) {
      debugPrint('Tracking permission unavailable: $error');
    }
  }

  /// Opens the form again from Settings. Returns whether it could be shown.
  Future<bool> change() async {
    try {
      await platform.showOptions();
      return true;
    } catch (error) {
      debugPrint('Ad privacy options unavailable: $error');
      return false;
    }
  }
}
