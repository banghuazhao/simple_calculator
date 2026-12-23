import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:simple_calculator/util/storage_manager.dart';

class CurrencyInfo {
  const CurrencyInfo({
    required this.code,
    required this.symbol,
    required this.name,
  });

  final String code;
  final String symbol;
  final String name;
}

/// How much of a currency one US dollar buys, and the day that rate is for.
typedef CurrencyQuote = ({double perUsd, DateTime date});

class CurrencyConverterStore extends ChangeNotifier {
  CurrencyConverterStore._();

  static final CurrencyConverterStore instance = CurrencyConverterStore._();

  static const _ratesKey = 'currency_rates_v2';
  static const _customRatesKey = 'currency_custom_rates_v1';
  static const _fromKey = 'currency_last_from_v1';
  static const _toKey = 'currency_last_to_v1';
  static const pinnedPairsKey = 'currency_pinned_pairs_v1';
  static const int _maxPinnedPairs = 10;

  static const List<(String, String)> defaultPinnedPairs = [
    ('USD', 'EUR'),
    ('USD', 'GBP'),
    ('USD', 'JPY'),
    ('AUD', 'NZD'),
  ];

  static const List<CurrencyInfo> currencies = [
    CurrencyInfo(code: 'USD', symbol: r'$', name: 'US Dollar'),
    CurrencyInfo(code: 'EUR', symbol: '€', name: 'Euro'),
    CurrencyInfo(code: 'GBP', symbol: '£', name: 'British Pound'),
    CurrencyInfo(code: 'JPY', symbol: '¥', name: 'Japanese Yen'),
    CurrencyInfo(code: 'CNY', symbol: '¥', name: 'Chinese Yuan'),
    CurrencyInfo(code: 'HKD', symbol: r'HK$', name: 'Hong Kong Dollar'),
    CurrencyInfo(code: 'TWD', symbol: r'NT$', name: 'New Taiwan Dollar'),
    CurrencyInfo(code: 'AUD', symbol: r'A$', name: 'Australian Dollar'),
    CurrencyInfo(code: 'NZD', symbol: r'NZ$', name: 'New Zealand Dollar'),
    CurrencyInfo(code: 'CAD', symbol: r'C$', name: 'Canadian Dollar'),
    CurrencyInfo(code: 'CHF', symbol: 'CHF', name: 'Swiss Franc'),
    CurrencyInfo(code: 'SGD', symbol: r'S$', name: 'Singapore Dollar'),
    CurrencyInfo(code: 'KRW', symbol: '₩', name: 'South Korean Won'),
    CurrencyInfo(code: 'INR', symbol: '₹', name: 'Indian Rupee'),
    CurrencyInfo(code: 'MXN', symbol: r'MX$', name: 'Mexican Peso'),
    CurrencyInfo(code: 'BRL', symbol: r'R$', name: 'Brazilian Real'),
    CurrencyInfo(code: 'SEK', symbol: 'kr', name: 'Swedish Krona'),
    CurrencyInfo(code: 'NOK', symbol: 'kr', name: 'Norwegian Krone'),
    CurrencyInfo(code: 'AED', symbol: 'AED', name: 'UAE Dirham'),
    CurrencyInfo(code: 'THB', symbol: '฿', name: 'Thai Baht'),
  ];

  /// Built-in reference rates (units per 1 USD), used until newer ones have
  /// been downloaded.
  static const Map<String, double> defaultRatesPerUsd = {
    'USD': 1.0,
    'EUR': 0.93463,
    'GBP': 0.78203,
    'JPY': 161.73,
    'CNY': 6.701,
    'HKD': 7.838,
    'TWD': 33.084,
    'AUD': 1.5421,
    'NZD': 1.8617,
    'CAD': 1.4385,
    'CHF': 0.86615,
    'SGD': 1.301,
    'KRW': 1337.32,
    'INR': 92.4,
    'MXN': 19.9924,
    'BRL': 5.6674,
    'SEK': 10.5158,
    'NOK': 9.953,
    'AED': 3.6725,
    'THB': 34.139,
  };
  static final DateTime defaultRatesDate = DateTime(2026, 12, 22);

  /// Central banks publish their rates once or a few times a day.
  static const _refreshInterval = Duration(hours: 6);

  /// Downloaded rates that are at least as recent as the built-in ones.
  final Map<String, CurrencyQuote> _quotes = {};
  DateTime? _checkedAt;
  Future<bool>? _refresh;

  @visibleForTesting
  Future<Object?> Function() download = downloadRates;

  final Map<String, double> _customRates = {};
  List<(String, String)> _pinnedPairs = List.of(defaultPinnedPairs);
  String _lastFrom = 'USD';
  String _lastTo = 'EUR';
  bool _loaded = false;

  String get lastFrom => _lastFrom;
  String get lastTo => _lastTo;
  List<(String, String)> get pinnedPairs => List.unmodifiable(_pinnedPairs);

  bool isPairPinned(String from, String to) =>
      _pinnedPairs.contains((from, to));

  static CurrencyInfo infoFor(String code) => currencies.firstWhere(
    (c) => c.code == code,
    orElse: () => currencies.first,
  );

  void ensureLoaded() {
    if (_loaded) return;
    load();
  }

  void load() {
    _loaded = true;
    _quotes.clear();
    _checkedAt = null;
    _refresh = null;
    _customRates.clear();
    _pinnedPairs = List.of(defaultPinnedPairs);
    _lastFrom = 'USD';
    _lastTo = 'EUR';

    try {
      final prefs = StorageManager.sharedPreferences;
      if (prefs == null) return;

      final rawPinned = prefs.getString(pinnedPairsKey);
      if (rawPinned != null) {
        final decoded = jsonDecode(rawPinned);
        if (decoded is List) {
          final parsed = <(String, String)>[];
          for (final item in decoded) {
            if (item is List && item.length == 2) {
              final f = item[0];
              final t = item[1];
              if (f is String &&
                  t is String &&
                  f != t &&
                  defaultRatesPerUsd.containsKey(f) &&
                  defaultRatesPerUsd.containsKey(t) &&
                  !parsed.contains((f, t))) {
                parsed.add((f, t));
              }
            }
            if (parsed.length == _maxPinnedPairs) break;
          }
          _pinnedPairs = parsed;
        }
      }

      final rawRates = prefs.getString(_ratesKey);
      if (rawRates != null) {
        final decoded = jsonDecode(rawRates);
        if (decoded is Map) {
          _addQuotes(_parseQuotes(decoded['rates']));
          _checkedAt = DateTime.tryParse('${decoded['checkedAt']}');
        }
      }

      final rawCustom = prefs.getString(_customRatesKey);
      if (rawCustom != null) {
        final decoded = jsonDecode(rawCustom);
        if (decoded is Map) {
          for (final entry in decoded.entries) {
            final key = entry.key;
            final val = entry.value;
            if (key is String && val is num && val.isFinite && val > 0) {
              _customRates[key] = val.toDouble();
            }
          }
        }
      }

      final savedFrom = prefs.getString(_fromKey);
      if (savedFrom != null && defaultRatesPerUsd.containsKey(savedFrom)) {
        _lastFrom = savedFrom;
      }
      final savedTo = prefs.getString(_toKey);
      if (savedTo != null && defaultRatesPerUsd.containsKey(savedTo)) {
        _lastTo = savedTo;
      }
    } catch (error) {
      debugPrint('Currency settings unavailable: $error');
    }
    notifyListeners();
  }

  String _pairKey(String from, String to) => '${from}_$to';

  bool hasCustomRate(String from, String to) =>
      from != to && _customRates.containsKey(_pairKey(from, to));

  double baseRateBetween(String from, String to) {
    if (from == to) return 1.0;
    return _perUsd(to) / _perUsd(from);
  }

  double _perUsd(String code) =>
      _quotes[code]?.perUsd ?? defaultRatesPerUsd[code] ?? 1.0;

  bool usesBuiltInRate(String from, String to) =>
      [from, to].any((code) => code != 'USD' && !_quotes.containsKey(code));

  /// The day the rate between two currencies is for: the older of the two.
  DateTime rateDate(String from, String to) {
    // All rates are per US dollar, so the dollar itself has no date.
    final dates = [
      for (final code in [from, to])
        if (code != 'USD') _quotes[code]?.date ?? defaultRatesDate,
    ];
    if (dates.isEmpty) return defaultRatesDate;
    return dates.reduce((a, b) => b.isBefore(a) ? b : a);
  }

  double rateBetween(String from, String to) {
    if (from == to) return 1.0;
    return _customRates[_pairKey(from, to)] ?? baseRateBetween(from, to);
  }

  double convert(double amount, String from, String to) =>
      amount * rateBetween(from, to);

  void setPair(String from, String to) {
    if (!defaultRatesPerUsd.containsKey(from) ||
        !defaultRatesPerUsd.containsKey(to)) {
      return;
    }
    _lastFrom = from;
    _lastTo = to;
    final prefs = StorageManager.sharedPreferences;
    if (prefs != null) {
      unawaited(prefs.setString(_fromKey, from));
      unawaited(prefs.setString(_toKey, to));
    }
    notifyListeners();
  }

  void setCustomRate(String from, String to, double rate) {
    if (from == to || !rate.isFinite || rate <= 0) return;
    _customRates[_pairKey(from, to)] = rate;
    _persistCustomRates();
    notifyListeners();
  }

  void clearCustomRate(String from, String to) {
    if (_customRates.remove(_pairKey(from, to)) == null) return;
    _persistCustomRates();
    notifyListeners();
  }

  void _persistCustomRates() {
    try {
      final prefs = StorageManager.sharedPreferences;
      if (prefs == null) return;
      unawaited(prefs.setString(_customRatesKey, jsonEncode(_customRates)));
    } catch (_) {}
  }

  void togglePinPair(String from, String to) {
    if (from == to ||
        !defaultRatesPerUsd.containsKey(from) ||
        !defaultRatesPerUsd.containsKey(to)) {
      return;
    }
    final pair = (from, to);
    if (_pinnedPairs.contains(pair)) {
      _pinnedPairs.remove(pair);
    } else {
      if (_pinnedPairs.length >= _maxPinnedPairs) {
        _pinnedPairs.removeLast();
      }
      _pinnedPairs.insert(0, pair);
    }
    try {
      final prefs = StorageManager.sharedPreferences;
      if (prefs != null) {
        unawaited(
          prefs.setString(
            pinnedPairsKey,
            jsonEncode([
              for (final p in _pinnedPairs) [p.$1, p.$2],
            ]),
          ),
        );
      }
    } catch (_) {}
    notifyListeners();
  }

  /// Whether newer rates may have been published since the last check.
  bool get needsRefresh {
    final checkedAt = _checkedAt;
    return checkedAt == null ||
        DateTime.now().difference(checkedAt).abs() >= _refreshInterval;
  }

  /// Downloads the latest reference rates. When that fails, the saved or
  /// built-in ones stay in use.
  Future<bool> refreshOnline() => _refresh ??= _refreshOnline().whenComplete(
    () => _refresh = null,
  );

  Future<bool> _refreshOnline() async {
    try {
      final quotes = _parseQuotes(await download());
      if (quotes.isEmpty) return false;
      _addQuotes(quotes);
      _checkedAt = DateTime.now();
      final prefs = StorageManager.sharedPreferences;
      if (prefs != null) {
        unawaited(
          prefs.setString(
            _ratesKey,
            jsonEncode({
              'checkedAt': _checkedAt!.toIso8601String(),
              'rates': [
                for (final MapEntry(key: code, value: quote) in _quotes.entries)
                  {
                    'quote': code,
                    'rate': quote.perUsd,
                    'date': quote.date.toIso8601String(),
                  },
              ],
            }),
          ),
        );
      }
      notifyListeners();
      return true;
    } catch (error) {
      debugPrint('Currency refresh failed: $error');
      return false;
    }
  }

  void _addQuotes(Map<String, CurrencyQuote> quotes) {
    for (final MapEntry(key: code, value: quote) in quotes.entries) {
      if (!quote.date.isBefore(defaultRatesDate)) _quotes[code] = quote;
    }
  }

  /// Reads rows like `{"quote": "EUR", "rate": 0.93, "date": "2026-12-22"}`,
  /// the format of both the download and the saved copy.
  static Map<String, CurrencyQuote> _parseQuotes(Object? rows) {
    final quotes = <String, CurrencyQuote>{};
    if (rows is! List) return quotes;
    for (final row in rows) {
      if (row case {
        'quote': final String code,
        'rate': final num rate,
        'date': final String day,
      }) {
        final date = DateTime.tryParse(day);
        if (date != null &&
            rate.isFinite &&
            rate > 0 &&
            code != 'USD' &&
            defaultRatesPerUsd.containsKey(code)) {
          quotes[code] = (perUsd: rate.toDouble(), date: date);
        }
      }
    }
    return quotes;
  }

  /// Reference rates from central banks, collected by frankfurter.dev.
  @visibleForTesting
  static Future<Object?> downloadRates() async {
    const timeout = Duration(seconds: 5);
    final codes = defaultRatesPerUsd.keys.where((code) => code != 'USD');
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final request = await client
          .getUrl(
            Uri.https('api.frankfurter.dev', '/v2/rates', {
              'base': 'USD',
              'quotes': codes.join(','),
            }),
          )
          .timeout(timeout);
      final response = await request.close().timeout(timeout);
      if (response.statusCode != HttpStatus.ok) return null;
      return jsonDecode(
        await response.transform(utf8.decoder).join().timeout(timeout),
      );
    } finally {
      client.close(force: true);
    }
  }
}
