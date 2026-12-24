import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/main.dart';
import 'package:simple_calculator/premium/premium_controller.dart';
import 'package:simple_calculator/util/ad_consent.dart';
import 'package:simple_calculator/util/ads_manager.dart';
import 'package:simple_calculator/util/storage_manager.dart';

class _Store extends PremiumController {
  _Store({required this.isPremium}) : super(supported: true);

  @override
  final bool isPremium;

  @override
  bool get allowsAds => !isPremium;
}

class _AppOpenAds extends AppOpenAdManager {
  int requests = 0;

  @override
  Future<void> showAdIfAvailable() async => requests++;
}

const _links = MethodChannel('plugins.flutter.io/url_launcher');
const _review = MethodChannel('dev.britannio.in_app_review');

final _feedback = find.byKey(const ValueKey('feedback-tile'));
final _rate = find.byKey(const ValueKey('rate-tile'));
final _privacy = find.byKey(const ValueKey('privacy-policy-tile'));
final _adPrivacy = find.byKey(const ValueKey('ad-privacy-tile'));
final _moreApps = find.byKey(const ValueKey('more-apps-tile'));

Future<void> _openSettings(WidgetTester tester, {bool premium = false}) async {
  SharedPreferences.setMockInitialValues({});
  await StorageManager.init();
  PackageInfo.setMockInitialValues(
    appName: 'SwiftSum',
    packageName: 'test',
    version: '1.10.0',
    buildNumber: '41',
    buildSignature: '',
  );
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(393, 852);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    CalculatorApp(premiumController: _Store(isPremium: premium)),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.byTooltip(S.current.settings));
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder row) async {
  await tester.ensureVisible(row);
  await tester.pumpAndSettle();
  await tester.tap(row);
  await tester.pumpAndSettle();
}

/// Records what the app asks [channel] to do and answers with [reply].
List<MethodCall> _record(
  WidgetTester tester,
  MethodChannel channel, {
  Object? Function()? reply,
}) {
  final calls = <MethodCall>[];
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(channel, (call) async {
    calls.add(call);
    return reply == null ? true : reply();
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  return calls;
}

String _url(MethodCall call) => (call.arguments as Map)['url'] as String;

/// Covers the app and uncovers it again. iOS reports the same steps for closing
/// a page inside the app as for returning from another app.
Future<void> _leaveAndReturn(WidgetTester tester) async {
  for (final state in [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
  await tester.pumpAndSettle();
}

void main() {
  tearDown(() => AdConsent.instance.canChange.value = false);

  final phones = const TargetPlatformVariant({
    TargetPlatform.iOS,
    TargetPlatform.android,
  });

  testWidgets('settings end with support, privacy and the version', (
    tester,
  ) async {
    await _openSettings(tester);
    for (final row in [_feedback, _rate, _privacy, _moreApps]) {
      expect(row, findsOneWidget);
    }
    expect(find.text('1.10.0 (41)'), findsOneWidget);
    // Google only asks for this one where a privacy message applies.
    expect(_adPrivacy, findsNothing);
    AdConsent.instance.canChange.value = true;
    await tester.pump();
    expect(_adPrivacy, findsOneWidget);
  }, variant: phones);

  testWidgets('Premium has no ad options and no other apps', (tester) async {
    AdConsent.instance.canChange.value = true;
    await _openSettings(tester, premium: true);
    expect(_feedback, findsOneWidget);
    expect(_adPrivacy, findsNothing);
    expect(_moreApps, findsNothing);
  }, variant: phones);

  testWidgets('the Mac app does not link to the iPhone listing', (
    tester,
  ) async {
    await _openSettings(tester);
    expect(_feedback, findsOneWidget);
    expect(_privacy, findsOneWidget);
    expect(_rate, findsNothing);
    expect(_moreApps, findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('feedback opens an email with the app version', (tester) async {
    final opened = _record(tester, _links);
    await _openSettings(tester);
    await _tap(tester, _feedback);

    final mail = Uri.parse(_url(opened.single));
    expect(mail.scheme, 'mailto');
    expect(mail.path, 'appsbayarea@gmail.com');
    expect(mail.queryParameters['subject'], 'SwiftSum 1.10.0 (41)');
    expect(mail.queryParameters['body'], contains('SwiftSum 1.10.0 (41)'));
    // Mail apps show plus signs as they are.
    expect(_url(opened.single), isNot(contains('+')));
  });

  testWidgets('the privacy policy and store page open', (tester) async {
    final opened = _record(tester, _links);
    final reviewed = _record(tester, _review);
    await _openSettings(tester);
    await _tap(tester, _privacy);
    expect(
      _url(opened.single),
      'https://apps-bay.github.io/Apps-Bay-Website/privacy/',
    );
    await _tap(tester, _rate);
    expect(reviewed.single.method, 'openStoreListing');
    expect(reviewed.single.arguments, '1610829871');
  });

  for (final (reason, reply) in <(String, Object? Function())>[
    ('refused', () => false),
    ('failing', () => throw PlatformException(code: 'no_mail_app')),
  ]) {
    testWidgets('a $reason link copies the address instead', (tester) async {
      final platform = _record(tester, SystemChannels.platform);
      _record(tester, _links, reply: reply);
      await _openSettings(tester);
      await _tap(tester, _feedback);

      final copied = platform.lastWhere((c) => c.method == 'Clipboard.setData');
      expect((copied.arguments as Map)['text'], 'appsbayarea@gmail.com');
      expect(
        find.text(S.current.linkCopied('appsbayarea@gmail.com')),
        findsOneWidget,
      );
    });
  }

  for (final (name, row, reply) in <(String, Finder, Object? Function())>[
    ('the feedback email', _feedback, () => true),
    ('the store page', _rate, () => true),
    ('the privacy policy', _privacy, () => true),
    // iOS answers these while its page still covers the app.
    ('a page closed before it loaded', _privacy, () => false),
    (
      'a page that failed to load',
      _privacy,
      () => throw PlatformException(code: 'Error'),
    ),
  ]) {
    testWidgets('coming back from $name shows no app open ad', (tester) async {
      _record(tester, _links, reply: reply);
      _record(tester, _review);
      final ads = _AppOpenAds();
      final reactor = AppLifecycleReactor(appOpenAdManager: ads)..listen();
      addTearDown(() => tester.binding.removeObserver(reactor));
      await _openSettings(tester);
      await _tap(tester, row);
      await _leaveAndReturn(tester);
      expect(ads.requests, 0);

      // Only that one return is exempt.
      await _leaveAndReturn(tester);
      expect(ads.requests, 1);
    });
  }

  testWidgets('other apps are on their own page, with an icon each', (
    tester,
  ) async {
    await _openSettings(tester);
    await _tap(tester, _moreApps);
    expect(find.text(S.current.MoreApps), findsOneWidget);

    final icons = <String>{};
    for (var i = 0; i < 12; i++) {
      for (final image in tester.widgetList<Image>(find.byType(Image))) {
        icons.add((image.image as AssetImage).assetName);
      }
      await tester.drag(find.byType(ListView), const Offset(0, -300));
      await tester.pumpAndSettle();
    }
    expect(
      icons,
      hasLength(defaultTargetPlatform == TargetPlatform.iOS ? 16 : 11),
    );
    for (final icon in icons) {
      expect((await rootBundle.load(icon)).lengthInBytes, greaterThan(0));
    }
    expect(tester.takeException(), isNull);
  }, variant: phones);
}
