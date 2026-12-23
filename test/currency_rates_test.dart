import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator/currency_converter_page.dart';
import 'package:simple_calculator/util/currency_converter.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/storage_manager.dart';

import 'support/tool_harness.dart';

Map<String, Object?> _row(String code, Object? rate, String date) => {
  'date': date,
  'base': 'USD',
  'quote': code,
  'rate': rate,
};

void main() {
  final store = CurrencyConverterStore.instance;
  final originalDownload = store.download;
  var downloads = 0;

  /// Answers every download with [rows], or fails when it is null.
  void answer(List<Object?>? rows) {
    store.download = () async {
      downloads++;
      return rows == null ? null : jsonDecode(jsonEncode(rows));
    };
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageManager.init();
    InputSettings.instance.load();
    store.load();
    downloads = 0;
    answer(null);
  });
  tearDown(() => store.download = originalDownload);

  test('every currency has a built-in rate with a date', () {
    for (final currency in CurrencyConverterStore.currencies) {
      expect(
        CurrencyConverterStore.defaultRatesPerUsd,
        contains(currency.code),
      );
    }
    expect(store.usesBuiltInRate('USD', 'TWD'), isTrue);
    expect(store.rateDate('USD', 'TWD'), DateTime(2026, 12, 22));
    expect(store.needsRefresh, isTrue);
  });

  test('downloaded rates and their dates survive a restart', () async {
    answer([
      _row('EUR', 0.9, '2027-01-08'),
      _row('TWD', 33, '2027-01-07'),
      _row('AED', 3.6725, '2027-01-08'),
    ]);
    expect(await store.refreshOnline(), isTrue);
    for (var restarted = 0; restarted < 2; restarted++) {
      expect(store.convert(100, 'USD', 'EUR'), closeTo(90, 1e-9));
      expect(store.convert(90, 'EUR', 'TWD'), closeTo(3300, 1e-9));
      expect(store.rateDate('USD', 'EUR'), DateTime(2027, 1, 8));
      expect(store.rateDate('EUR', 'USD'), DateTime(2027, 1, 8));
      // A pair is only as recent as its older rate.
      expect(store.rateDate('EUR', 'TWD'), DateTime(2027, 1, 7));
      expect(store.usesBuiltInRate('EUR', 'TWD'), isFalse);
      // Currencies missing from the answer keep their built-in rate and date.
      expect(store.usesBuiltInRate('EUR', 'JPY'), isTrue);
      expect(store.rateDate('EUR', 'JPY'), DateTime(2026, 12, 22));
      expect(store.needsRefresh, isFalse);
      store.load();
    }

    answer(null);
    expect(await store.refreshOnline(), isFalse);
    expect(store.convert(100, 'USD', 'EUR'), closeTo(90, 1e-9));
  });

  test('damaged answers and rates older than the built-in ones are skipped', () async {
    final builtIn = store.rateBetween('USD', 'EUR');
    for (final rows in <List<Object?>>[
      [],
      ['EUR', 1, null],
      [_row('EUR', 0, '2027-01-08')],
      [_row('EUR', -1, '2027-01-08')],
      [_row('EUR', '0.9', '2027-01-08')],
      [_row('EUR', 0.9, 'soon')],
      [_row('XYZ', 0.9, '2027-01-08'), _row('USD', 2, '2027-01-08')],
    ]) {
      answer(rows);
      expect(await store.refreshOnline(), isFalse, reason: '$rows');
      expect(store.rateBetween('USD', 'EUR'), builtIn, reason: '$rows');
      expect(store.needsRefresh, isTrue, reason: '$rows');
    }

    answer([_row('EUR', 0.5, '2026-12-21'), _row('GBP', 0.75, '2026-12-22')]);
    expect(await store.refreshOnline(), isTrue);
    expect(store.rateBetween('USD', 'EUR'), builtIn);
    expect(store.usesBuiltInRate('USD', 'EUR'), isTrue);
    expect(store.rateBetween('USD', 'GBP'), 0.75);

    await StorageManager.sharedPreferences!.setString(
      'currency_rates_v2',
      '{"checkedAt": 7, "rates": "none"}',
    );
    store.load();
    expect(store.rateBetween('USD', 'EUR'), builtIn);
    expect(store.needsRefresh, isTrue);
  });

  test('rates are checked again after some hours, once at a time', () async {
    answer([_row('EUR', 0.9, '2027-01-08')]);
    expect(
      await Future.wait([store.refreshOnline(), store.refreshOnline()]),
      [true, true],
    );
    expect(downloads, 1);

    final prefs = StorageManager.sharedPreferences!;
    final saved =
        jsonDecode(prefs.getString('currency_rates_v2')!)
            as Map<String, dynamic>;
    for (final (age, stale) in [
      (const Duration(hours: 5), false),
      (const Duration(hours: 7), true),
      // The clock was set back.
      (const Duration(days: -3), true),
    ]) {
      saved['checkedAt'] = DateTime.now().subtract(age).toIso8601String();
      await prefs.setString('currency_rates_v2', jsonEncode(saved));
      store.load();
      expect(store.needsRefresh, stale, reason: '$age');
    }
  });

  testWidgets('opening the page refreshes quietly and shows the real date', (
    tester,
  ) async {
    await pumpPage(tester, const CurrencyConverterPage());
    expect(downloads, 1);
    expect(find.byType(SnackBar), findsNothing);
    expect(
      find.text('1 USD = 0.93463 EUR · Built-in rates from Dec 22, 2026'),
      findsOneWidget,
    );

    answer([_row('EUR', 0.9, '2027-01-08')]);
    await pumpPage(tester, const CurrencyConverterPage());
    expect(downloads, 2);
    expect(find.byType(SnackBar), findsNothing);
    expect(
      find.text('1 USD = 0.9 EUR · Rates from Jan 8, 2027'),
      findsOneWidget,
    );
    expect(find.text('€90.00 EUR'), findsOneWidget);
    expect(
      tester
          .widget<EditableText>(
            find.descendant(
              of: find.byKey(const ValueKey('currency-custom-rate')),
              matching: find.byType(EditableText),
            ),
          )
          .controller
          .text,
      '0.9',
    );

    // The rates are fresh now, so only the button downloads them again.
    await pumpPage(tester, const CurrencyConverterPage());
    expect(downloads, 2);
    await tester.tap(find.byKey(const ValueKey('currency-refresh-button')));
    await tester.pumpAndSettle();
    expect(downloads, 3);
    expect(find.text('Exchange rates updated.'), findsOneWidget);
  });

  testWidgets('dates follow the language', (tester) async {
    for (final (locale, text) in [
      (const Locale('zh'), '内置汇率（2026年12月22日）'),
      (const Locale('de'), 'Integrierte Kurse vom 22. Dez. 2026'),
    ]) {
      await pumpPage(tester, const CurrencyConverterPage(), locale: locale);
      expect(find.textContaining(text), findsOneWidget);
    }
  });

  testWidgets('a background refresh keeps a rate that is being typed', (
    tester,
  ) async {
    final answered = Completer<Object?>();
    store.download = () => answered.future;
    await pumpPage(tester, const CurrencyConverterPage(), settle: false);
    final field = find.byKey(const ValueKey('currency-custom-rate'));
    await tester.enterText(field, '7.');
    answered.complete([_row('EUR', 0.9, '2027-01-08')]);
    await tester.pumpAndSettle();
    expect(find.descendant(of: field, matching: find.text('7.')), findsOneWidget);
    expect(find.textContaining('Using custom rate'), findsOneWidget);
    expect(store.baseRateBetween('USD', 'EUR'), 0.9);
  });
}
