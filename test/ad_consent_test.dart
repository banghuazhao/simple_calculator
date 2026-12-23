import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:simple_calculator/util/ad_consent.dart';

/// Stands in for Google's consent service.
class _Google extends ConsentPlatform {
  _Google({this.allowed = false, this.formResult = true});

  /// Whether ads may be requested, as remembered from an earlier launch.
  bool allowed;

  /// Whether the user makes a choice in the form or closes it without one.
  bool formResult;

  bool offline = false;

  /// The AdMob console has no message for the app: Google reports an error, but
  /// allows ads.
  bool unpublished = false;

  bool trackingFails = false;
  Completer<void>? updating;
  Completer<void>? form;
  final calls = <String>[];

  @override
  Future<void> update() async {
    calls.add('update');
    await updating?.future;
    if (offline) throw StateError('offline');
    if (unpublished) {
      allowed = true;
      throw StateError('no form(s) configured for the input app ID');
    }
  }

  @override
  Future<void> showFormIfRequired() async {
    calls.add('form');
    await form?.future;
    allowed = allowed || formResult;
  }

  @override
  Future<bool> canRequestAds() async => allowed;

  @override
  Future<bool> canChange() async => true;

  @override
  Future<void> showOptions() async {
    calls.add('options');
    if (offline) throw StateError('offline');
  }

  @override
  Future<void> requestTracking() async {
    calls.add('tracking');
    if (trackingFails) throw StateError('no tracking prompt');
  }
}

void main() {
  test('ads wait for the form, then for the tracking prompt', () async {
    final google = _Google()..form = Completer<void>();
    final consent = AdConsent(platform: google);
    var answered = false;
    final result = consent.obtain()..then((_) => answered = true);
    await pumpEventQueue();

    expect(google.calls, ['update', 'form']);
    expect(answered, isFalse);
    expect(consent.canChange.value, isTrue);

    google.form!.complete();
    expect(await result, isTrue);
    expect(google.calls, ['update', 'form', 'tracking']);
  });

  test('every ad waits on the same question', () async {
    final google = _Google()..form = Completer<void>();
    final consent = AdConsent(platform: google);
    final results = [for (var i = 0; i < 3; i++) consent.obtain()];
    await pumpEventQueue();
    google.form!.complete();

    expect(await Future.wait(results), [true, true, true]);
    expect(await consent.obtain(), isTrue);
    expect(google.calls, ['update', 'form', 'tracking']);
  });

  test('an earlier choice lets ads start while it is checked again', () async {
    final google = _Google(allowed: true)..updating = Completer<void>();
    final consent = AdConsent(platform: google);

    expect(await consent.obtain(), isTrue);
    expect(google.calls, ['update']);

    google.updating!.complete();
    await pumpEventQueue();
    expect(google.calls, ['update', 'form', 'tracking']);
  });

  test('without a connection there are no ads until it can be asked', () async {
    final google = _Google()..offline = true;
    final consent = AdConsent(platform: google);

    expect(await consent.obtain(), isFalse);
    expect(google.calls, ['update']);
    expect(consent.canChange.value, isFalse);

    google.offline = false;
    expect(await consent.obtain(), isTrue);
    expect(google.calls, ['update', 'update', 'form', 'tracking']);
  });

  test(
    'without a published message ads and the tracking prompt go on',
    () async {
      final google = _Google()..unpublished = true;
      final consent = AdConsent(platform: google);

      expect(await consent.obtain(), isTrue);
      expect(await consent.obtain(), isTrue);
      expect(google.calls, ['update', 'tracking']);
    },
  );

  test('an earlier choice still counts without a connection', () async {
    final google = _Google(allowed: true)..offline = true;
    final consent = AdConsent(platform: google);

    expect(await consent.obtain(), isTrue);
    await pumpEventQueue();
    expect(await consent.obtain(), isTrue);
    expect(google.calls, ['update', 'tracking']);
  });

  test('ads do not depend on the tracking prompt', () async {
    final google = _Google()..trackingFails = true;
    expect(await AdConsent(platform: google).obtain(), isTrue);
    expect(google.calls, ['update', 'form', 'tracking']);
  });

  test(
    'a form closed without a choice is not repeated in this launch',
    () async {
      final google = _Google(formResult: false);
      final consent = AdConsent(platform: google);

      expect(await consent.obtain(), isFalse);
      expect(await consent.obtain(), isFalse);
      expect(google.calls, ['update', 'form']);
    },
  );

  test('changing the choice reports whether the form could open', () async {
    final google = _Google();
    final consent = AdConsent(platform: google);
    expect(await consent.change(), isTrue);
    google.offline = true;
    expect(await consent.change(), isFalse);
  });
}
