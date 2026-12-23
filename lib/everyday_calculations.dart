import 'dart:math' as math;

import 'package:simple_calculator/processor.dart';

/// A non-negative decimal value retained as a fraction for cent rounding and
/// comparisons between packages measured in different units.
class EverydayNumber {
  const EverydayNumber._(this.numerator, this.denominator);

  final BigInt numerator;
  final BigInt denominator;

  /// Reads what the user typed, following their decimal separator.
  static EverydayNumber? parse(String text) {
    final number = Processor.normalizeNumericInput(text);
    return number == null ? null : _fromStored(number);
  }

  /// Keeps a value the app already knows, such as a unit factor, exact.
  factory EverydayNumber.fromDouble(double value) =>
      _fromStored(value.toString())!;

  static EverydayNumber? _fromStored(String number) {
    final value = double.parse(number);
    if (value < 0) return null;

    final unsigned = number.startsWith('-') ? number.substring(1) : number;
    final parts = unsigned.toLowerCase().split('e');
    final digits = parts.first.split('.');
    final numerator = BigInt.parse(digits.join());
    if (numerator == BigInt.zero) {
      return EverydayNumber._(BigInt.zero, BigInt.one);
    }
    // The shared numeric parser bounds nonzero exponents to finite doubles.
    // Reject a nonzero literal that underflowed to zero before scaling it.
    if (value == 0) return null;
    final exponent = parts.length == 2 ? int.parse(parts.last) : 0;
    final scale = (digits.length == 2 ? digits.last.length : 0) - exponent;
    final ten = BigInt.from(10);
    return scale < 0
        ? EverydayNumber._(numerator * ten.pow(-scale), BigInt.one)
        : EverydayNumber._(numerator, ten.pow(scale));
  }

  bool get isPositive => numerator > BigInt.zero;

  BigInt? get wholeNumber =>
      numerator % denominator == BigInt.zero ? numerator ~/ denominator : null;

  BigInt? get cents {
    final scaled = numerator * _hundred;
    return scaled % denominator == BigInt.zero ? scaled ~/ denominator : null;
  }

  EverydayNumber multiplyWhole(BigInt factor) =>
      EverydayNumber._(numerator * factor, denominator);
}

final _hundred = BigInt.from(100);

class BillSplit {
  BillSplit({
    required BigInt bill,
    required EverydayNumber tipPercent,
    required this.people,
  }) {
    final divisor = tipPercent.denominator * _hundred;
    tip = (bill * tipPercent.numerator + divisor ~/ BigInt.two) ~/ divisor;
    total = bill + tip;
    baseShare = total ~/ people;
    extraPeople = total % people;

    // Rounded up to the nearest whole currency unit (100 cents) per person.
    final perPersonMin = extraPeople > BigInt.zero
        ? baseShare + BigInt.one
        : baseShare;
    final rem = perPersonMin % _hundred;
    roundedPerPerson = rem == BigInt.zero
        ? perPersonMin
        : perPersonMin + (_hundred - rem);
    roundedTotal = roundedPerPerson * people;
    roundedTip = roundedTotal - bill;
  }

  final BigInt people;
  late final BigInt tip;
  late final BigInt total;
  late final BigInt baseShare;
  late final BigInt extraPeople;
  late final BigInt roundedPerPerson;
  late final BigInt roundedTotal;
  late final BigInt roundedTip;
}

class UnitPrice implements Comparable<UnitPrice> {
  UnitPrice({
    required BigInt price,
    required EverydayNumber size,
    required EverydayNumber baseUnits,
  }) : _numerator = price * size.denominator * baseUnits.denominator,
       _denominator = _hundred * size.numerator * baseUnits.numerator;

  final BigInt _numerator;
  final BigInt _denominator;

  double get asDouble => _numerator.toDouble() / _denominator.toDouble();

  @override
  int compareTo(UnitPrice other) => (_numerator * other._denominator).compareTo(
    other._numerator * _denominator,
  );

  /// Percentage saved by choosing `this` instead of a more expensive [other].
  double? percentSavingsOver(UnitPrice other) {
    if (other._numerator == BigInt.zero || compareTo(other) >= 0) return null;
    final diffNum =
        other._numerator * _denominator - _numerator * other._denominator;
    final denom = other._numerator * _denominator;
    if (denom == BigInt.zero) return null;
    final scaled = diffNum * BigInt.from(10000);
    return ((scaled + denom ~/ BigInt.two) ~/ denom).toDouble() / 100.0;
  }

  /// Formatted savings per base unit compared to a more expensive [other].
  String? formattedSavingsOver(UnitPrice other) {
    if (compareTo(other) >= 0) return null;
    final diffNum =
        other._numerator * _denominator - _numerator * other._denominator;
    final diffDen = _denominator * other._denominator;
    final scaled = BigInt.from(10000) * diffNum;
    final tenThousandths = (scaled + diffDen ~/ BigInt.two) ~/ diffDen;
    if (tenThousandths == BigInt.zero && diffNum > BigInt.zero) {
      return '< 0.0001';
    }
    return _fixed(tenThousandths, 4).replaceFirst(RegExp(r'0{1,2}$'), '');
  }

  String get formatted {
    final scaled = BigInt.from(10000) * _numerator;
    final tenThousandths =
        (scaled + _denominator ~/ BigInt.two) ~/ _denominator;
    if (tenThousandths == BigInt.zero && _numerator > BigInt.zero) {
      return '< 0.0001';
    }
    return _fixed(tenThousandths, 4).replaceFirst(RegExp(r'0{1,2}$'), '');
  }
}

class DiscountCalculation {
  DiscountCalculation({
    required this.originalPrice,
    required this.discountPercent,
    required this.extraDiscountPercent,
    required this.taxPercent,
    this.taxInclusive = false,
  }) {
    final afterFirst = originalPrice * (1 - discountPercent / 100);
    discountedSubtotal = afterFirst * (1 - extraDiscountPercent / 100);
    totalSavings = originalPrice - discountedSubtotal;
    if (taxInclusive) {
      finalPrice = discountedSubtotal;
      preTaxPrice = taxPercent > 0
          ? discountedSubtotal / (1 + taxPercent / 100)
          : discountedSubtotal;
      taxAmount = finalPrice - preTaxPrice;
    } else {
      preTaxPrice = discountedSubtotal;
      taxAmount = discountedSubtotal * (taxPercent / 100);
      finalPrice = discountedSubtotal + taxAmount;
    }
  }

  final double originalPrice;
  final double discountPercent;
  final double extraDiscountPercent;
  final double taxPercent;
  final bool taxInclusive;
  late final double discountedSubtotal;
  late final double preTaxPrice;
  late final double totalSavings;
  late final double taxAmount;
  late final double finalPrice;
}

class PercentChangeCalculation {
  PercentChangeCalculation({required this.from, required this.to})
    : difference = to - from,
      percentChange = from == 0 ? null : ((to - from) / from.abs()) * 100;

  final double from;
  final double to;
  final double difference;
  final double? percentChange;
}

class MarginCalculation {
  MarginCalculation({required this.cost, required this.sellingPrice})
    : profit = sellingPrice - cost,
      markupPercent = cost == 0 ? null : ((sellingPrice - cost) / cost) * 100,
      marginPercent = sellingPrice == 0
          ? null
          : ((sellingPrice - cost) / sellingPrice) * 100;

  final double cost;
  final double sellingPrice;
  final double profit;
  final double? markupPercent;
  final double? marginPercent;
}

class DateDifference {
  DateDifference({required DateTime start, required DateTime end}) {
    // Use UTC midnight so DST spring-forward/fall-back transitions never
    // shorten or lengthen calendar days.
    final a = DateTime.utc(start.year, start.month, start.day);
    final b = DateTime.utc(end.year, end.month, end.day);
    final earlier = a.isBefore(b) ? a : b;
    final later = a.isBefore(b) ? b : a;
    signedDays = b.difference(a).inDays;
    totalDays = later.difference(earlier).inDays;
    weeks = totalDays ~/ 7;
    remainingDays = totalDays % 7;

    // Count Monday–Friday weekdays in [earlier, later) in O(1) time.
    final fullWeeks = totalDays ~/ 7;
    var weekdays = fullWeeks * 5;
    for (var i = 0; i < totalDays % 7; i++) {
      final day = earlier.add(Duration(days: fullWeeks * 7 + i));
      if (day.weekday >= DateTime.monday && day.weekday <= DateTime.friday) {
        weekdays++;
      }
    }
    businessDays = weekdays;
  }

  late final int signedDays;
  late final int totalDays;
  late final int weeks;
  late final int remainingDays;
  late final int businessDays;
}

String formatCents(BigInt cents) => _fixed(cents, 2);

class LoanCalculation {
  LoanCalculation({
    required this.principal,
    required this.annualRatePercent,
    required this.termYears,
    this.extraMonthlyPayment = 0,
  }) : months = (termYears * 12).round() {
    if (months <= 0 || principal <= 0) {
      monthlyPayment = principal > 0 ? principal : 0;
      totalPayment = monthlyPayment;
      totalInterest = 0;
      acceleratedMonths = 0;
      monthsSaved = 0;
      interestSaved = 0;
      return;
    }
    final monthlyRate = annualRatePercent / 100 / 12;
    if (annualRatePercent == 0) {
      monthlyPayment = principal / months;
    } else {
      // Use 1 - (1 + r)^(-n) so large rates/terms never overflow to Infinity/Infinity = NaN.
      final discount = math.pow(1 + monthlyRate, -months).toDouble();
      final denom = 1.0 - discount;
      monthlyPayment = denom > 0
          ? principal * monthlyRate / denom
          : principal / months;
    }
    totalPayment = monthlyPayment * months;
    totalInterest = totalPayment - principal;

    if (extraMonthlyPayment <= 0 || !monthlyPayment.isFinite) {
      acceleratedMonths = months;
      monthsSaved = 0;
      interestSaved = 0;
      return;
    }

    final scheduled = monthlyPayment + extraMonthlyPayment;
    var balance = principal;
    var paidInterest = 0.0;
    var m = 0;
    while (balance > 1e-6 && m < months) {
      final interest = balance * monthlyRate;
      paidInterest += interest;
      final principalPaid = scheduled - interest;
      if (principalPaid <= 0) break;
      if (principalPaid >= balance) {
        balance = 0;
      } else {
        balance -= principalPaid;
      }
      m++;
    }
    if (balance > 1e-6) {
      acceleratedMonths = months;
      monthsSaved = 0;
      interestSaved = 0;
    } else {
      acceleratedMonths = m;
      monthsSaved = math.max(0, months - m);
      interestSaved = math.max(0, totalInterest - paidInterest);
    }
  }

  final double principal;
  final double annualRatePercent;
  final double termYears;
  final double extraMonthlyPayment;
  final int months;
  late final double monthlyPayment;
  late final double totalPayment;
  late final double totalInterest;
  late final int acceleratedMonths;
  late final int monthsSaved;
  late final double interestSaved;
}

enum CompoundFrequency {
  monthly(12),
  quarterly(4),
  yearly(1);

  const CompoundFrequency(this.periodsPerYear);

  final int periodsPerYear;
}

class CompoundInterestCalculation {
  CompoundInterestCalculation({
    required this.principal,
    required this.monthlyContribution,
    required this.annualRatePercent,
    required this.years,
    required this.frequency,
  }) : months = (years * 12).round() {
    totalContributions = principal + monthlyContribution * months;
    if (years <= 0) {
      finalBalance = principal;
      interestEarned = 0;
      return;
    }
    if (annualRatePercent == 0) {
      finalBalance = totalContributions;
      interestEarned = 0;
      return;
    }
    final rate = annualRatePercent / 100;
    final n = frequency.periodsPerYear;
    final principalGrowth =
        principal * math.pow(1 + rate / n, n * years).toDouble();
    final effectiveMonthlyRate = math.pow(1 + rate / n, n / 12).toDouble() - 1;
    final contributionGrowth = monthlyContribution == 0 || months <= 0
        ? 0.0
        : monthlyContribution *
              (math.pow(1 + effectiveMonthlyRate, months).toDouble() - 1) /
              effectiveMonthlyRate;
    finalBalance = principalGrowth + contributionGrowth;
    interestEarned = finalBalance - totalContributions;
  }

  final double principal;
  final double monthlyContribution;
  final double annualRatePercent;
  final double years;
  final CompoundFrequency frequency;
  final int months;
  late final double finalBalance;
  late final double totalContributions;
  late final double interestEarned;
}

String _fixed(BigInt value, int fractionDigits) {
  final digits = value.toString().padLeft(fractionDigits + 1, '0');
  final decimal = digits.length - fractionDigits;
  return '${digits.substring(0, decimal)}.${digits.substring(decimal)}';
}

enum FuelEfficiencyUnit {
  litersPer100Km('L/100 km', 'km', 'L'),
  kmPerLiter('km/L', 'km', 'L'),
  mpgUs('MPG (US)', 'mi', 'US gal'),
  mpgUk('MPG (UK)', 'mi', 'UK gal');

  const FuelEfficiencyUnit(this.label, this.distanceSymbol, this.fuelSymbol);

  final String label;
  final String distanceSymbol;
  final String fuelSymbol;
}

class FuelTripCalculation {
  FuelTripCalculation({
    required this.distance,
    required this.efficiency,
    required this.fuelPrice,
    required this.unit,
    this.passengers = 1,
  }) : assert(passengers >= 1) {
    fuelNeeded = switch (unit) {
      FuelEfficiencyUnit.litersPer100Km => (distance / 100.0) * efficiency,
      FuelEfficiencyUnit.kmPerLiter ||
      FuelEfficiencyUnit.mpgUs ||
      FuelEfficiencyUnit.mpgUk => efficiency > 0 ? distance / efficiency : 0,
    };
    totalCost = fuelNeeded * fuelPrice;
    costPerPerson = totalCost / passengers;
  }

  final double distance;
  final double efficiency;
  final double fuelPrice;
  final FuelEfficiencyUnit unit;
  final int passengers;
  late final double fuelNeeded;
  late final double totalCost;
  late final double costPerPerson;
}

class QuickStatsCalculation {
  QuickStatsCalculation(List<double> rawValues)
    : assert(rawValues.isNotEmpty),
      values = List.unmodifiable(rawValues) {
    final sorted = List<double>.of(rawValues)..sort();
    count = sorted.length;
    min = sorted.first;
    max = sorted.last;
    var acc = 0.0;
    for (final v in sorted) {
      acc += v;
    }
    sum = acc;
    mean = sum / count;
    median = count.isOdd
        ? sorted[count ~/ 2]
        : (sorted[count ~/ 2 - 1] + sorted[count ~/ 2]) / 2.0;
    if (!mean.isFinite) {
      stdDev = double.nan;
    } else {
      var maxAbs = 0.0;
      for (final v in sorted) {
        final d = (v - mean).abs();
        if (d > maxAbs) maxAbs = d;
      }
      if (maxAbs == 0) {
        stdDev = 0;
      } else if (!maxAbs.isFinite) {
        stdDev = double.infinity;
      } else {
        var scaledSq = 0.0;
        for (final v in sorted) {
          final r = (v - mean) / maxAbs;
          scaledSq += r * r;
        }
        stdDev = maxAbs * math.sqrt(scaledSq / count);
      }
    }
  }

  final List<double> values;
  late final int count;
  late final double sum;
  late final double mean;
  late final double median;
  late final double min;
  late final double max;
  late final double stdDev;

  static List<double>? parseNumbers(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return const [];
    final results = <double>[];
    for (final rawChunk in trimmed.split(RegExp(r'[\s;]+'))) {
      if (rawChunk.isEmpty) continue;
      final stripped = rawChunk.replaceAll(RegExp(r'^,+|,+$'), '');
      if (stripped.isEmpty) continue;
      final direct = Processor.parseNumericInput(stripped);
      if (direct != null && direct.isFinite) {
        results.add(direct);
        continue;
      }
      if (stripped.contains(',')) {
        for (final sub in stripped.split(',')) {
          if (sub.isEmpty) continue;
          final parsed = Processor.parseNumericInput(sub);
          if (parsed == null || !parsed.isFinite) return null;
          results.add(parsed);
        }
        continue;
      }
      return null;
    }
    return results;
  }
}
