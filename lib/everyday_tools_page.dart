import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/currency_converter_page.dart';
import 'package:simple_calculator/everyday_calculations.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/tool_keypad.dart';
import 'package:simple_calculator/unit_converter_page.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/clipboard_helper.dart';
import 'package:simple_calculator/util/input_settings.dart';
import 'package:simple_calculator/util/measurement_units.dart';
import 'package:simple_calculator/util/theme_model.dart';

/// Money and other fixed two-decimal results, grouped for reading.
String _formatMoney(double value) =>
    InputSettings.instance.formatDisplayNumber(value.toStringAsFixed(2));

String _formatCents(BigInt cents) =>
    InputSettings.instance.formatDisplayNumber(formatCents(cents));

String _formatNumber(double value) =>
    InputSettings.instance.formatDisplayNumber(Processor.formatResult(value));

/// [UnitPrice] writes tiny amounts as "< 0.0001", so only the digits change.
String _formatUnitPrice(String value) =>
    InputSettings.instance.formatDisplayExpression(value);

/// The calculator's current value the way it would be typed into a field.
String _fieldText(double value) =>
    InputSettings.instance.localizeNumber(Processor.formatResult(value));

class EverydayToolsPage extends StatelessWidget {
  const EverydayToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = context.watch<ThemeModel>();
    final showSubtitle = MediaQuery.textScalerOf(context).scale(14) <= 22;
    final displayValue = Processor.currentNumericValue;
    final hasDisplayValue =
        displayValue != null && displayValue != 0 && displayValue.isFinite;
    final formattedDisplay = hasDisplayValue
        ? InputSettings.instance.formatDisplayNumber(
            Processor.formatResult(displayValue),
          )
        : null;

    Widget sectionHeading(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
      child: Semantics(
        header: true,
        child: Text(
          text,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: model.readableTextColor,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );

    Widget tool(
      String label,
      String subtitle,
      IconData icon,
      Widget destination,
    ) {
      final badgeBg = model.highContrastEnabled
          ? model.buttonColor3
          : Color.alphaBlend(
              model.buttonColor2.withValues(alpha: 0.18),
              model.panelColor,
            );
      final badgeFg = ThemeModel.readableOn(badgeBg, model.panelTextColor);
      return PressScale(
        pressedScale: 0.98,
        child: _ToolPanel(
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 2,
            ),
            leading: DecoratedBox(
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(12),
                border: model.highContrastEnabled
                    ? Border.all(color: model.panelBorderColor)
                    : null,
              ),
              child: SizedBox(
                width: 40,
                height: 40,
                child: Icon(icon, size: 20, color: badgeFg),
              ),
            ),
            title: Text(
              label,
              style: TextStyle(
                color: model.panelTextColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: showSubtitle
                ? Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: model.highContrastEnabled
                          ? model.panelTextColor
                          : model.panelTextColor.withValues(alpha: 0.72),
                      fontSize: 12.5,
                    ),
                  )
                : null,
            trailing: Icon(
              Icons.chevron_right_rounded,
              color: model.panelTextColor,
            ),
            onTap: () => Navigator.of(
              context,
            ).push<void>(MaterialPageRoute(builder: (_) => destination)),
          ),
        ),
      );
    }

    Widget gridOrStack(List<Widget> items) => LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 580 && showSubtitle) {
          final rows = <Widget>[];
          for (var i = 0; i < items.length; i += 2) {
            if (i > 0) rows.add(const SizedBox(height: 8));
            rows.add(
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: items[i]),
                  const SizedBox(width: 10),
                  Expanded(
                    child: i + 1 < items.length
                        ? items[i + 1]
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            );
          }
          return Column(children: rows);
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const SizedBox(height: 8),
              items[i],
            ],
          ],
        );
      },
    );

    return _ToolPage(
      title: strings.everydayTools,
      actions: [
        if (formattedDisplay != null)
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Tooltip(
              message:
                  '${strings.everydayCurrentCalculatorValue}: $formattedDisplay',
              child: ActionChip(
                key: const ValueKey('everyday-calculator-value-chip'),
                visualDensity: VisualDensity.compact,
                avatar: Icon(
                  Icons.calculate_outlined,
                  size: 16,
                  color: model.panelTextColor,
                ),
                label: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 110),
                  child: Text(
                    formattedDisplay,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                onPressed: () => ClipboardHelper.copyNumber(
                  context,
                  Processor.formatResult(displayValue!),
                ),
              ),
            ),
          ),
      ],
      children: [
        StaggeredEntrance(
          index: 0,
          child: sectionHeading(strings.everydayCategoryShopping),
        ),
        StaggeredEntrance(
          index: 1,
          child: gridOrStack([
            tool(
              strings.everydayTipSplitter,
              strings.everydayTipSplitterSubtitle,
              Icons.receipt_long_outlined,
              const _BillSplitterPage(),
            ),
            tool(
              strings.everydayUnitPrice,
              strings.everydayUnitPriceSubtitle,
              Icons.price_check,
              const _UnitPricePage(),
            ),
            tool(
              strings.everydayDiscountTax,
              strings.everydayDiscountTaxSubtitle,
              Icons.local_offer_outlined,
              const _DiscountTaxPage(),
            ),
          ]),
        ),
        const SizedBox(height: 18),
        StaggeredEntrance(
          index: 2,
          child: sectionHeading(strings.everydayCategoryFinance),
        ),
        StaggeredEntrance(
          index: 3,
          child: gridOrStack([
            tool(
              strings.everydayPercentTools,
              strings.everydayPercentToolsSubtitle,
              Icons.trending_up,
              const _PercentToolsPage(),
            ),
            tool(
              strings.everydayLoanCompound,
              strings.everydayLoanCompoundSubtitle,
              Icons.account_balance_outlined,
              const _LoanCompoundPage(),
            ),
            tool(
              strings.currencyConverter,
              strings.currencyConverterSubtitle,
              Icons.currency_exchange,
              const CurrencyConverterPage(),
            ),
          ]),
        ),
        const SizedBox(height: 18),
        StaggeredEntrance(
          index: 4,
          child: sectionHeading(strings.everydayCategoryConverters),
        ),
        StaggeredEntrance(
          index: 5,
          child: gridOrStack([
            tool(
              strings.unitConverter,
              strings.unitConverterSubtitle,
              Icons.swap_horiz,
              const UnitConverterPage(),
            ),
            tool(
              strings.everydayFuelTrip,
              strings.everydayFuelTripSubtitle,
              Icons.local_gas_station_outlined,
              const _FuelTripPage(),
            ),
            tool(
              strings.everydayDateCalculator,
              strings.everydayDateCalculatorSubtitle,
              Icons.calendar_today_outlined,
              const _DateCalculatorPage(),
            ),
            tool(
              strings.everydayQuickStats,
              strings.everydayQuickStatsSubtitle,
              Icons.analytics_outlined,
              const _QuickStatsPage(),
            ),
          ]),
        ),
      ],
    );
  }
}

class _BillSplitterPage extends StatefulWidget {
  const _BillSplitterPage();

  @override
  State<_BillSplitterPage> createState() => _BillSplitterPageState();
}

class _BillSplitterPageState extends State<_BillSplitterPage> {
  static const _tipPresets = [10, 15, 18, 20, 25];

  final _bill = TextEditingController();
  final _tip = TextEditingController(text: '0');
  final _people = TextEditingController(text: '1');
  bool _roundUp = false;

  @override
  void dispose() {
    _bill.dispose();
    _tip.dispose();
    _people.dispose();
    super.dispose();
  }

  void _update(String _) => setState(() {});

  void _setControllerText(TextEditingController controller, String text) {
    setState(() {
      controller.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    });
  }

  void _stepPeople(int delta) {
    final current = EverydayNumber.parse(_people.text)?.wholeNumber ?? BigInt.one;
    final next = current + BigInt.from(delta);
    if (next < BigInt.one) return;
    _setControllerText(_people, next.toString());
  }

  void _useInCalculator(double value) {
    Processor.useResult(value);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = context.watch<ThemeModel>();
    final bill = EverydayNumber.parse(_bill.text)?.cents;
    final tip = EverydayNumber.parse(_tip.text);
    final people = EverydayNumber.parse(_people.text)?.wholeNumber;
    final canSplit =
        bill != null && tip != null && people != null && people > BigInt.zero;
    final split = canSplit
        ? BillSplit(bill: bill, tipPercent: tip, people: people)
        : null;
    final displayValue = Processor.currentNumericValue;
    final canPullDisplay =
        displayValue != null && displayValue > 0 && displayValue < 1e12;
    final selectedTip = _tip.text.trim();

    return _ToolPage(
      title: strings.everydayTipSplitter,
      results: [
        ToolResult(
          strings.everydayPerPerson,
          split == null
              ? null
              : _roundUp
              ? _formatCents(split.roundedPerPerson)
              : split.extraPeople == BigInt.zero
              ? _formatCents(split.baseShare)
              : '${_formatCents(split.baseShare)} – '
                    '${_formatCents(split.baseShare + BigInt.one)}',
        ),
        ToolResult(
          strings.everydayBillTotal,
          split == null
              ? null
              : _formatCents(_roundUp ? split.roundedTotal : split.total),
        ),
      ],
      children: [
        _NumberField(
          controller: _bill,
          label: strings.everydayBill,
          error: bill == null ? strings.everydayMoneyError : null,
          onChanged: _update,
        ),
        if (canPullDisplay) ...[
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ActionChip(
              avatar: Icon(
                Icons.calculate_outlined,
                size: 16,
                color: model.panelTextColor,
              ),
              label: Text(
                strings.useCurrentDisplay(_formatMoney(displayValue)),
              ),
              onPressed: () => _setControllerText(
                _bill,
                InputSettings.instance.localizeNumber(
                  displayValue.toStringAsFixed(2),
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 12),
        _NumberField(
          controller: _tip,
          label: strings.everydayTipPercent,
          error: tip == null ? strings.everydayNonnegativeError : null,
          onChanged: _update,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final preset in _tipPresets)
              ChoiceChip(
                label: Text('$preset%'),
                selected: selectedTip == '$preset',
                onSelected: (_) => _setControllerText(_tip, '$preset'),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _NumberField(
                controller: _people,
                label: strings.everydayPeople,
                error: people == null || people <= BigInt.zero
                    ? strings.everydayCountError
                    : null,
                onChanged: _update,
                decimal: false,
                last: true,
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              tooltip: strings.decreasePeople,
              color: model.readableTextColor,
              onPressed: (people != null && people > BigInt.one)
                  ? () => _stepPeople(-1)
                  : null,
              icon: const Icon(Icons.remove_circle_outline),
            ),
            IconButton(
              tooltip: strings.increasePeople,
              color: model.readableTextColor,
              onPressed: () => _stepPeople(1),
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _ToolPanel(
          child: SwitchListTile.adaptive(
            key: const ValueKey('bill-round-up'),
            title: Text(strings.roundUpPerPerson),
            value: _roundUp,
            onChanged: (value) => setState(() => _roundUp = value),
          ),
        ),
        AnimatedReveal(
          visible: split != null,
          child: split == null
              ? const SizedBox.shrink()
              : Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: _ToolPanel(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Semantics(
                        liveRegion: true,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _ResultAmount(
                              label: strings.everydayTipAmount,
                              amount: _formatCents(
                                _roundUp ? split.roundedTip : split.tip,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _ResultAmount(
                              label: strings.everydayBillTotal,
                              amount: _formatCents(
                                _roundUp ? split.roundedTotal : split.total,
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (_roundUp)
                              _ResultAmount(
                                label: strings.everydayPerPerson,
                                amount: _formatCents(split.roundedPerPerson),
                              )
                            else if (split.extraPeople == BigInt.zero)
                              _ResultAmount(
                                label: strings.everydayPerPerson,
                                amount: _formatCents(split.baseShare),
                              )
                            else ...[
                              Text(
                                strings.everydayPerPerson,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _group(
                                  strings,
                                  split.extraPeople,
                                  split.baseShare + BigInt.one,
                                ),
                              ),
                              Text(
                                _group(
                                  strings,
                                  split.people - split.extraPeople,
                                  split.baseShare,
                                ),
                              ),
                            ],
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                OutlinedButton.icon(
                                  onPressed: () {
                                    final tipAmt = _formatCents(
                                      _roundUp ? split.roundedTip : split.tip,
                                    );
                                    final totalAmt = _formatCents(
                                      _roundUp
                                          ? split.roundedTotal
                                          : split.total,
                                    );
                                    final perPersonLine = _roundUp
                                        ? '${strings.everydayPerPerson}: ${_formatCents(split.roundedPerPerson)}'
                                        : split.extraPeople == BigInt.zero
                                        ? '${strings.everydayPerPerson}: ${_formatCents(split.baseShare)}'
                                        : '${strings.everydayPerPerson}:\n'
                                              '${_group(strings, split.extraPeople, split.baseShare + BigInt.one)}\n'
                                              '${_group(strings, split.people - split.extraPeople, split.baseShare)}';
                                    ClipboardHelper.copy(
                                      context,
                                      '${strings.everydayTipAmount}: $tipAmt\n'
                                      '${strings.everydayBillTotal}: $totalAmt\n'
                                      '$perPersonLine',
                                    );
                                  },
                                  icon: const Icon(Icons.copy_outlined),
                                  label: Text(strings.copySummary),
                                ),
                                FilledButton.icon(
                                  onPressed: () {
                                    final targetCents = _roundUp
                                        ? split.roundedPerPerson
                                        : (split.people == BigInt.one
                                              ? split.total
                                              : split.baseShare);
                                    _useInCalculator(
                                      targetCents.toDouble() / 100,
                                    );
                                  },
                                  icon: const Icon(Icons.calculate_outlined),
                                  label: Text(strings.reuseResult),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  String _group(S strings, BigInt count, BigInt cents) {
    final amount = _formatCents(cents);
    return count == BigInt.one
        ? strings.everydayOnePersonPays(amount)
        : strings.everydayPeoplePay(count.toString(), amount);
  }
}

enum _PriceQuantity {
  mass,
  volume,
  count;

  List<MeasurementUnit> get units => switch (this) {
    mass => MeasurementQuantity.mass.units,
    volume => MeasurementQuantity.volume.units,
    count => const [],
  };

  MeasurementUnit? get defaultUnit => switch (this) {
    mass => MeasurementUnit.gram,
    volume => MeasurementUnit.milliliter,
    count => null,
  };

  String label(S strings) => switch (this) {
    mass => strings.converterMass,
    volume => strings.converterVolume,
    count => strings.everydayCount,
  };

  String referenceUnit(S strings) => switch (this) {
    mass => MeasurementUnit.kilogram.symbol,
    volume => MeasurementUnit.liter.symbol,
    count => strings.everydayEach,
  };
}

class _ProductInput {
  _ProductInput({this.unit = MeasurementUnit.gram});

  /// Keeps the field being edited when the cards change places, as they do
  /// when the keypad opens beside them.
  final cardKey = GlobalKey();
  final price = TextEditingController();
  final size = TextEditingController();
  final pack = TextEditingController(text: '1');
  MeasurementUnit? unit;

  void dispose() {
    price.dispose();
    size.dispose();
    pack.dispose();
  }
}

class _UnitPricePage extends StatefulWidget {
  const _UnitPricePage();

  @override
  State<_UnitPricePage> createState() => _UnitPricePageState();
}

class _UnitPricePageState extends State<_UnitPricePage> {
  static const _maxItems = 6;

  _PriceQuantity _quantity = _PriceQuantity.mass;
  final List<_ProductInput> _items = [_ProductInput(), _ProductInput()];

  @override
  void dispose() {
    for (final item in _items) {
      item.dispose();
    }
    super.dispose();
  }

  void _update(String _) => setState(() {});

  void _changeQuantity(_PriceQuantity quantity) {
    if (quantity == _quantity) return;
    setState(() {
      _quantity = quantity;
      for (final item in _items) {
        item.unit = quantity.defaultUnit;
      }
    });
  }

  void _addItem() {
    if (_items.length >= _maxItems) return;
    setState(() {
      _items.add(_ProductInput(unit: _quantity.defaultUnit));
    });
  }

  void _removeItem(int index) {
    if (_items.length <= 2) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      final removed = _items.removeAt(index);
      removed.dispose();
    });
  }

  String _itemLabel(S strings, int index) {
    if (index == 0) return strings.everydayItemA;
    if (index == 1) return strings.everydayItemB;
    final letter = String.fromCharCode(65 + index);
    return strings.everydayItemLabel(letter);
  }

  String _keyPrefix(int index) {
    final letter = String.fromCharCode(97 + index);
    return 'item-$letter';
  }

  BigInt? _validPack(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return BigInt.one;
    final n = EverydayNumber.parse(trimmed)?.wholeNumber;
    return n != null && n > BigInt.zero ? n : null;
  }

  UnitPrice? _unitPrice(_ProductInput product) {
    final price = EverydayNumber.parse(product.price.text)?.cents;
    final size = _validSize(product.size.text);
    final pack = _validPack(product.pack.text);
    if (price == null || size == null || pack == null) return null;
    final totalSize = pack == BigInt.one ? size : size.multiplyWhole(pack);
    final factor = product.unit?.factor ?? 1.0;
    return UnitPrice(
      price: price,
      size: totalSize,
      baseUnits: EverydayNumber.fromDouble(factor),
    );
  }

  EverydayNumber? _validSize(String value) {
    final number = EverydayNumber.parse(value);
    if (number == null || !number.isPositive) return null;
    if (_quantity == _PriceQuantity.count && number.wholeNumber == null) {
      return null;
    }
    return number;
  }

  Widget _product(S strings, int index, _ProductInput product) {
    final label = _itemLabel(strings, index);
    final keyPrefix = _keyPrefix(index);
    final size = _validSize(product.size.text);
    final price = EverydayNumber.parse(product.price.text)?.cents;
    final pack = _validPack(product.pack.text);
    final unit = product.unit;
    return _ToolPanel(
      key: product.cardKey,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      label,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                if (index >= 2)
                  IconButton(
                    tooltip: strings.everydayRemoveItem,
                    visualDensity: VisualDensity.compact,
                    onPressed: () => _removeItem(index),
                    icon: const Icon(Icons.close, size: 18),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            _NumberField(
              key: ValueKey('$keyPrefix-price'),
              controller: product.price,
              label: strings.everydayPrice,
              error: price == null ? strings.everydayMoneyError : null,
              onChanged: _update,
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: _NumberField(
                    key: ValueKey('$keyPrefix-size'),
                    controller: product.size,
                    label: strings.everydayPackageSize,
                    error: size == null
                        ? (_quantity == _PriceQuantity.count
                              ? strings.everydayCountError
                              : strings.everydaySizeError)
                        : null,
                    onChanged: _update,
                    decimal: _quantity != _PriceQuantity.count,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _NumberField(
                    key: ValueKey('$keyPrefix-pack'),
                    controller: product.pack,
                    label: strings.everydayPackCount,
                    error: pack == null ? strings.everydayCountError : null,
                    onChanged: _update,
                    decimal: false,
                    last: true,
                  ),
                ),
              ],
            ),
            if (unit != null) ...[
              const SizedBox(height: 12),
              InputDecorator(
                decoration: InputDecoration(
                  labelText: strings.formulaInputUnit,
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<MeasurementUnit>(
                    key: ValueKey('$keyPrefix-unit'),
                    value: unit,
                    isExpanded: true,
                    // The page's text color, on its own background.
                    dropdownColor: context.watch<ThemeModel>().panelColor,
                    onChanged: (selected) {
                      if (selected != null) {
                        setState(() => product.unit = selected);
                      }
                    },
                    items: [
                      for (final unit in _quantity.units)
                        DropdownMenuItem(
                          value: unit,
                          child: Text(
                            '${unit.label(strings)} (${unit.symbol})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final prices = [for (final item in _items) _unitPrice(item)];
    final allValid = prices.every((p) => p != null);
    final reference = _quantity.referenceUnit(strings);

    String? headline;
    String? savingsDetail;
    if (allValid) {
      final valid = prices.cast<UnitPrice>();
      if (valid.length == 2) {
        final cmp = valid[0].compareTo(valid[1]);
        if (cmp < 0) {
          headline = strings.everydayItemACheaper;
          final pct = valid[0].percentSavingsOver(valid[1]);
          final sav = valid[0].formattedSavingsOver(valid[1]);
          if (pct != null && sav != null) {
            savingsDetail = strings.everydaySavesPercent(
              _formatNumber(pct),
              _formatUnitPrice(sav),
              reference,
            );
          }
        } else if (cmp > 0) {
          headline = strings.everydayItemBCheaper;
          final pct = valid[1].percentSavingsOver(valid[0]);
          final sav = valid[1].formattedSavingsOver(valid[0]);
          if (pct != null && sav != null) {
            savingsDetail = strings.everydaySavesPercent(
              _formatNumber(pct),
              _formatUnitPrice(sav),
              reference,
            );
          }
        } else {
          headline = strings.everydayEqualPrice;
        }
      } else {
        var bestIdx = 0;
        var worstIdx = 0;
        for (var i = 1; i < valid.length; i++) {
          if (valid[i].compareTo(valid[bestIdx]) < 0) bestIdx = i;
          if (valid[i].compareTo(valid[worstIdx]) > 0) worstIdx = i;
        }
        if (valid[bestIdx].compareTo(valid[worstIdx]) == 0) {
          headline = strings.everydayEqualPrice;
        } else {
          headline = strings.everydayBestValue(_itemLabel(strings, bestIdx));
          final pct = valid[bestIdx].percentSavingsOver(valid[worstIdx]);
          final sav = valid[bestIdx].formattedSavingsOver(valid[worstIdx]);
          if (pct != null && sav != null) {
            savingsDetail = strings.everydaySavesPercent(
              _formatNumber(pct),
              _formatUnitPrice(sav),
              reference,
            );
          }
        }
      }
    }

    final best = !allValid
        ? null
        : prices.cast<UnitPrice>().reduce(
            (a, b) => b.compareTo(a) < 0 ? b : a,
          );
    String? unitCost(UnitPrice? price) => price == null
        ? null
        : strings.everydayUnitCost(
            _formatUnitPrice(price.formatted),
            reference,
          );

    return _ToolPage(
      title: strings.everydayUnitPrice,
      results: [
        if (_items.length == 2)
          for (final (index, price) in prices.indexed)
            ToolResult(
              _itemLabel(strings, index),
              unitCost(price),
              isBest:
                  best != null &&
                  price!.compareTo(best) == 0 &&
                  prices[1 - index]!.compareTo(best) != 0,
            )
        else
          ToolResult(headline ?? strings.scientificResult, unitCost(best)),
      ],
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (final quantity in _PriceQuantity.values)
              ChoiceChip(
                label: Text(quantity.label(strings)),
                selected: quantity == _quantity,
                onSelected: (_) => _changeQuantity(quantity),
              ),
          ],
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final cards = [
              for (var i = 0; i < _items.length; i++)
                _product(strings, i, _items[i]),
            ];
            if (constraints.maxWidth >= 540 &&
                MediaQuery.textScalerOf(context).scale(16) <= 24) {
              final rows = <Widget>[];
              for (var i = 0; i < cards.length; i += 2) {
                if (i > 0) rows.add(const SizedBox(height: 12));
                rows.add(
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: cards[i]),
                      const SizedBox(width: 12),
                      Expanded(
                        child: i + 1 < cards.length
                            ? cards[i + 1]
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                );
              }
              return Column(children: rows);
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < cards.length; i++) ...[
                  if (i > 0) const SizedBox(height: 12),
                  cards[i],
                ],
              ],
            );
          },
        ),
        if (_items.length < _maxItems) ...[
          const SizedBox(height: 12),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              key: const ValueKey('unit-price-add-item'),
              onPressed: _addItem,
              icon: const Icon(Icons.add),
              label: Text(strings.everydayAddItem),
            ),
          ),
        ],
        if (allValid && headline != null) ...[
          const SizedBox(height: 16),
          _ToolPanel(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Semantics(
                liveRegion: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      headline,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    if (savingsDetail != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        savingsDetail,
                        key: const ValueKey('unit-price-savings'),
                      ),
                    ],
                    for (var i = 0; i < prices.length; i++) ...[
                      const SizedBox(height: 12),
                      _ResultAmount(
                        label: _itemLabel(strings, i),
                        amount: strings.everydayUnitCost(
                          _formatUnitPrice(prices[i]!.formatted),
                          reference,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _DiscountTaxPage extends StatefulWidget {
  const _DiscountTaxPage();

  @override
  State<_DiscountTaxPage> createState() => _DiscountTaxPageState();
}

class _DiscountTaxPageState extends State<_DiscountTaxPage> {
  static const _discountPresets = [10, 20, 25, 30, 50];
  static const _taxPresets = [5, 8, 10, 15, 20];

  final _price = TextEditingController();
  final _discount = TextEditingController(text: '20');
  final _extraDiscount = TextEditingController(text: '0');
  final _tax = TextEditingController(text: '0');
  bool _taxInclusive = false;

  @override
  void dispose() {
    _price.dispose();
    _discount.dispose();
    _extraDiscount.dispose();
    _tax.dispose();
    super.dispose();
  }

  void _update(String _) => setState(() {});

  void _setField(TextEditingController c, String text) {
    setState(() {
      c.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    });
  }

  double? _parsePercent(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return 0;
    final val = Processor.parseNumericInput(trimmed);
    if (val == null || val < 0 || val > 100) return null;
    return val;
  }

  double? _parseNonNegative(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return 0;
    final val = Processor.parseNumericInput(trimmed);
    if (val == null || val < 0) return null;
    return val;
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = context.watch<ThemeModel>();
    final priceVal = Processor.parseNumericInput(_price.text);
    final validPrice = priceVal != null && priceVal >= 0;
    final discVal = _parsePercent(_discount.text);
    final extraVal = _parsePercent(_extraDiscount.text);
    final taxVal = _parseNonNegative(_tax.text);
    final calc =
        validPrice && discVal != null && extraVal != null && taxVal != null
        ? DiscountCalculation(
            originalPrice: priceVal,
            discountPercent: discVal,
            extraDiscountPercent: extraVal,
            taxPercent: taxVal,
            taxInclusive: _taxInclusive,
          )
        : null;
    final displayValue = Processor.currentNumericValue;
    String? money(double? value) =>
        value == null || !value.isFinite ? null : _formatMoney(value);

    return _ToolPage(
      title: strings.everydayDiscountTax,
      results: [
        if (_taxInclusive) ...[
          ToolResult(strings.everydayPreTaxAmount, money(calc?.preTaxPrice)),
          ToolResult(strings.everydayTaxAmount, money(calc?.taxAmount)),
        ] else ...[
          ToolResult(strings.everydayFinalPrice, money(calc?.finalPrice)),
          ToolResult(strings.everydayYouSave, money(calc?.totalSavings)),
        ],
      ],
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            ChoiceChip(
              key: const ValueKey('discount-tax-add-mode'),
              label: Text(strings.everydayTaxAddMode),
              selected: !_taxInclusive,
              onSelected: (_) => setState(() => _taxInclusive = false),
            ),
            ChoiceChip(
              key: const ValueKey('discount-tax-inclusive-mode'),
              label: Text(strings.everydayTaxInclusiveMode),
              selected: _taxInclusive,
              onSelected: (_) => setState(() => _taxInclusive = true),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _NumberField(
          controller: _price,
          label: strings.everydayOriginalPrice,
          error: !validPrice ? strings.everydayNonnegativeError : null,
          onChanged: _update,
        ),
        if (displayValue != null && displayValue > 0) ...[
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ActionChip(
              avatar: Icon(
                Icons.calculate_outlined,
                size: 16,
                color: model.panelTextColor,
              ),
              label: Text(
                strings.useCurrentDisplay(_formatNumber(displayValue)),
              ),
              onPressed: () => _setField(_price, _fieldText(displayValue)),
            ),
          ),
        ],
        const SizedBox(height: 12),
        _NumberField(
          controller: _discount,
          label: strings.everydayDiscountPercent,
          error: discVal == null ? strings.everydayNonnegativeError : null,
          onChanged: _update,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final preset in _discountPresets)
              ChoiceChip(
                label: Text('$preset%'),
                selected: _discount.text.trim() == '$preset',
                onSelected: (_) => _setField(_discount, '$preset'),
              ),
          ],
        ),
        const SizedBox(height: 12),
        _NumberField(
          controller: _extraDiscount,
          label: strings.everydayExtraDiscountPercent,
          error: extraVal == null ? strings.everydayNonnegativeError : null,
          onChanged: _update,
        ),
        const SizedBox(height: 12),
        _NumberField(
          controller: _tax,
          label: strings.everydayTaxPercent,
          error: taxVal == null ? strings.everydayNonnegativeError : null,
          onChanged: _update,
          last: true,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final preset in _taxPresets)
              ChoiceChip(
                label: Text('$preset%'),
                selected: _tax.text.trim() == '$preset',
                onSelected: (_) => _setField(_tax, '$preset'),
              ),
          ],
        ),
        if (calc != null &&
            calc.finalPrice.isFinite &&
            calc.preTaxPrice.isFinite &&
            calc.taxAmount.isFinite) ...[
          const SizedBox(height: 16),
          _ToolPanel(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Semantics(
                liveRegion: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (calc.totalSavings > 0 || !_taxInclusive) ...[
                      _ResultAmount(
                        label: strings.everydayYouSave,
                        amount: _formatMoney(calc.totalSavings),
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (_taxInclusive) ...[
                      _ResultAmount(
                        label: strings.everydayPreTaxAmount,
                        amount: _formatMoney(calc.preTaxPrice),
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (calc.taxAmount > 0 || _taxInclusive) ...[
                      _ResultAmount(
                        label: strings.everydayTaxAmount,
                        amount: _formatMoney(calc.taxAmount),
                      ),
                      const SizedBox(height: 12),
                    ],
                    _ResultAmount(
                      label: strings.everydayFinalPrice,
                      amount: _formatMoney(calc.finalPrice),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => ClipboardHelper.copy(
                            context,
                            [
                              if (calc.totalSavings > 0 || !_taxInclusive)
                                '${strings.everydayYouSave}: ${_formatMoney(calc.totalSavings)}',
                              if (_taxInclusive)
                                '${strings.everydayPreTaxAmount}: ${_formatMoney(calc.preTaxPrice)}',
                              if (calc.taxAmount > 0 || _taxInclusive)
                                '${strings.everydayTaxAmount}: ${_formatMoney(calc.taxAmount)}',
                              '${strings.everydayFinalPrice}: ${_formatMoney(calc.finalPrice)}',
                            ].join('\n'),
                          ),
                          icon: const Icon(Icons.copy_outlined),
                          label: Text(strings.copySummary),
                        ),
                        FilledButton.icon(
                          onPressed: () {
                            final target = _taxInclusive
                                ? calc.preTaxPrice
                                : calc.finalPrice;
                            Processor.useResult(
                              double.parse(target.toStringAsFixed(2)),
                            );
                            Navigator.of(
                              context,
                            ).popUntil((route) => route.isFirst);
                          },
                          icon: const Icon(Icons.calculate_outlined),
                          label: Text(strings.reuseResult),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _PercentToolsPage extends StatefulWidget {
  const _PercentToolsPage();

  @override
  State<_PercentToolsPage> createState() => _PercentToolsPageState();
}

class _PercentToolsPageState extends State<_PercentToolsPage> {
  bool _marginMode = false;
  final _first = TextEditingController();
  final _second = TextEditingController();

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  void _update(String _) => setState(() {});

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final a = Processor.parseNumericInput(_first.text);
    final b = Processor.parseNumericInput(_second.text);
    final change = !_marginMode && a != null && b != null
        ? PercentChangeCalculation(from: a, to: b)
        : null;
    final margin = _marginMode && a != null && b != null
        ? MarginCalculation(cost: a, sellingPrice: b)
        : null;

    String? percent(double? value, {bool signed = false}) => value == null
        ? null
        : '${signed && value >= 0 ? '+' : ''}${_formatNumber(value)}%';

    return _ToolPage(
      title: strings.everydayPercentTools,
      results: _marginMode
          ? [
              ToolResult(
                strings.everydayProfit,
                margin == null ? null : _formatNumber(margin.profit),
              ),
              ToolResult(strings.everydayMargin, percent(margin?.marginPercent)),
            ]
          : [
              ToolResult(
                strings.everydayPercentChange,
                percent(change?.percentChange, signed: true),
              ),
              ToolResult(
                strings.everydayAbsoluteChange,
                change == null
                    ? null
                    : '${change.difference >= 0 ? '+' : ''}'
                          '${_formatNumber(change.difference)}',
              ),
            ],
      children: [
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: Text(strings.everydayPercentChangeTab),
              selected: !_marginMode,
              onSelected: (_) => setState(() => _marginMode = false),
            ),
            ChoiceChip(
              label: Text(strings.everydayMarginTab),
              selected: _marginMode,
              onSelected: (_) => setState(() => _marginMode = true),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _NumberField(
          controller: _first,
          label: _marginMode ? strings.everydayCost : strings.everydayFromValue,
          error: a == null ? strings.formulaInvalidInput : null,
          onChanged: _update,
          signed: true,
        ),
        const SizedBox(height: 12),
        _NumberField(
          controller: _second,
          label: _marginMode
              ? strings.everydaySellingPrice
              : strings.everydayToValue,
          error: b == null ? strings.formulaInvalidInput : null,
          onChanged: _update,
          signed: true,
          last: true,
        ),
        if (change != null) ...[
          const SizedBox(height: 16),
          _ToolPanel(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Semantics(
                liveRegion: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ResultAmount(
                      label: strings.everydayAbsoluteChange,
                      amount:
                          '${change.difference >= 0 ? '+' : ''}${_formatNumber(change.difference)}',
                    ),
                    const SizedBox(height: 12),
                    _ResultAmount(
                      label: strings.everydayPercentChange,
                      amount: change.percentChange == null
                          ? strings.error
                          : '${change.percentChange! >= 0 ? '+' : ''}${_formatNumber(change.percentChange!)}%',
                    ),
                    if (change.percentChange != null) ...[
                      const SizedBox(height: 12),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: FilledButton.icon(
                          onPressed: () {
                            Processor.useResult(change.percentChange!);
                            Navigator.of(
                              context,
                            ).popUntil((route) => route.isFirst);
                          },
                          icon: const Icon(Icons.calculate_outlined),
                          label: Text(strings.reuseResult),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
        if (margin != null) ...[
          const SizedBox(height: 16),
          _ToolPanel(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Semantics(
                liveRegion: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ResultAmount(
                      label: strings.everydayProfit,
                      amount: _formatNumber(margin.profit),
                    ),
                    const SizedBox(height: 12),
                    _ResultAmount(
                      label: strings.everydayMarkup,
                      amount: margin.markupPercent == null
                          ? strings.error
                          : '${_formatNumber(margin.markupPercent!)}%',
                    ),
                    const SizedBox(height: 12),
                    _ResultAmount(
                      label: strings.everydayMargin,
                      amount: margin.marginPercent == null
                          ? strings.error
                          : '${_formatNumber(margin.marginPercent!)}%',
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FilledButton.icon(
                        onPressed: () {
                          Processor.useResult(margin.profit);
                          Navigator.of(
                            context,
                          ).popUntil((route) => route.isFirst);
                        },
                        icon: const Icon(Icons.calculate_outlined),
                        label: Text(strings.reuseResult),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _DateCalculatorPage extends StatefulWidget {
  const _DateCalculatorPage();

  @override
  State<_DateCalculatorPage> createState() => _DateCalculatorPageState();
}

class _DateCalculatorPageState extends State<_DateCalculatorPage> {
  bool _addMode = false;
  DateTime _start = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );
  late DateTime _end = _start.add(const Duration(days: 30));
  final _offsetDays = TextEditingController(text: '30');

  @override
  void dispose() {
    _offsetDays.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isStart}) async {
    final initial = isStart ? _start : _end;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: DateTime(2200),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (isStart) {
        _start = picked;
      } else {
        _end = picked;
      }
    });
  }

  String _formatDate(BuildContext context, DateTime date) {
    final locale = Localizations.localeOf(context).toString();
    return DateFormat.yMMMEd(locale).format(date);
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final diff = DateDifference(start: _start, end: _end);
    final offsetVal = int.tryParse(_offsetDays.text.trim());
    final targetDate = offsetVal != null && offsetVal.abs() <= 100000
        ? DateTime(_start.year, _start.month, _start.day + offsetVal)
        : null;

    Widget dateTile(String label, DateTime value, VoidCallback onTap) =>
        _ToolPanel(
          child: ListTile(
            title: Text(label),
            subtitle: Text(_formatDate(context, value)),
            trailing: const Icon(Icons.calendar_month_outlined),
            onTap: onTap,
          ),
        );

    return _ToolPage(
      title: strings.everydayDateCalculator,
      results: [
        ToolResult(
          strings.everydayResultDate,
          targetDate == null ? null : _formatDate(context, targetDate),
        ),
      ],
      children: [
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: Text(strings.everydayDateDifferenceTab),
              selected: !_addMode,
              onSelected: (_) => setState(() => _addMode = false),
            ),
            ChoiceChip(
              label: Text(strings.everydayDateAddTab),
              selected: _addMode,
              onSelected: (_) => setState(() => _addMode = true),
            ),
          ],
        ),
        const SizedBox(height: 12),
        dateTile(strings.everydayStartDate, _start, () => _pickDate(isStart: true)),
        const SizedBox(height: 12),
        AnimatedValueSwitcher(
          valueKey: _addMode,
          duration: AppMotion.medium,
          slideOffset: const Offset(0, 0.05),
          alignment: Alignment.topCenter,
          child: !_addMode
              ? Column(
                  key: const ValueKey('date-diff-tab'),
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    dateTile(
                      strings.everydayEndDate,
                      _end,
                      () => _pickDate(isStart: false),
                    ),
                    const SizedBox(height: 16),
                    _ToolPanel(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Semantics(
                          liveRegion: true,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _ResultAmount(
                                label: strings.everydayTotalDays,
                                amount: _formatNumber(
                                  diff.totalDays.toDouble(),
                                ),
                              ),
                              const SizedBox(height: 12),
                              _ResultAmount(
                                label: strings.everydayWeeksAndDays,
                                amount: strings.everydayWeeksDays(
                                  diff.weeks,
                                  diff.remainingDays,
                                ),
                              ),
                              const SizedBox(height: 12),
                              _ResultAmount(
                                label: strings.everydayBusinessDays,
                                amount: _formatNumber(
                                  diff.businessDays.toDouble(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
                  key: const ValueKey('date-add-tab'),
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _NumberField(
                      controller: _offsetDays,
                      label: strings.everydayDaysOffset,
                      error: targetDate == null
                          ? strings.formulaInvalidInput
                          : null,
                      onChanged: (_) => setState(() {}),
                      decimal: false,
                      signed: true,
                      last: true,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final preset in [-30, -7, 7, 30, 90])
                          ChoiceChip(
                            label: Text('${preset > 0 ? '+' : ''}$preset'),
                            selected: _offsetDays.text.trim() == '$preset',
                            onSelected: (_) => setState(() {
                              _offsetDays.text = '$preset';
                            }),
                          ),
                      ],
                    ),
                    AnimatedReveal(
                      visible: targetDate != null,
                      child: targetDate == null
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(top: 16),
                              child: _ToolPanel(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Semantics(
                                    liveRegion: true,
                                    child: _ResultAmount(
                                      label: strings.everydayResultDate,
                                      amount: _formatDate(context, targetDate),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _LoanCompoundPage extends StatefulWidget {
  const _LoanCompoundPage();

  @override
  State<_LoanCompoundPage> createState() => _LoanCompoundPageState();
}

class _LoanCompoundPageState extends State<_LoanCompoundPage> {
  bool _compoundTab = false;

  // Loan inputs
  final _principal = TextEditingController(text: '250000');
  final _loanRate = TextEditingController(
    text: InputSettings.instance.localizeNumber('6.5'),
  );
  final _loanYears = TextEditingController(text: '30');
  final _extraLoan = TextEditingController(text: '0');

  // Compound inputs
  final _starting = TextEditingController(text: '10000');
  final _monthly = TextEditingController(text: '200');
  final _compoundRate = TextEditingController(text: '7');
  final _compoundYears = TextEditingController(text: '10');
  CompoundFrequency _frequency = CompoundFrequency.monthly;

  @override
  void dispose() {
    _principal.dispose();
    _loanRate.dispose();
    _loanYears.dispose();
    _extraLoan.dispose();
    _starting.dispose();
    _monthly.dispose();
    _compoundRate.dispose();
    _compoundYears.dispose();
    super.dispose();
  }

  void _update(String _) => setState(() {});

  void _useInCalculator(double value) {
    Processor.useResult(value);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = context.watch<ThemeModel>();
    final displayValue = Processor.currentNumericValue;
    final canPullDisplay =
        displayValue != null && displayValue > 0 && displayValue < 1e12;

    final principal = Processor.parseNumericInput(_principal.text);
    final loanRate = Processor.parseNumericInput(_loanRate.text);
    final loanYears = Processor.parseNumericInput(_loanYears.text);
    final extraLoan = _extraLoan.text.trim().isEmpty
        ? 0.0
        : Processor.parseNumericInput(_extraLoan.text);
    final validLoan =
        principal != null &&
        principal > 0 &&
        loanRate != null &&
        loanRate >= 0 &&
        loanRate <= 1000 &&
        loanYears != null &&
        loanYears > 0 &&
        loanYears <= 100 &&
        extraLoan != null &&
        extraLoan >= 0;
    final loan = validLoan
        ? LoanCalculation(
            principal: principal,
            annualRatePercent: loanRate,
            termYears: loanYears,
            extraMonthlyPayment: extraLoan,
          )
        : null;

    final starting = Processor.parseNumericInput(_starting.text);
    final monthly = _monthly.text.trim().isEmpty
        ? 0.0
        : Processor.parseNumericInput(_monthly.text);
    final compoundRate = Processor.parseNumericInput(_compoundRate.text);
    final compoundYears = Processor.parseNumericInput(_compoundYears.text);
    final validCompound =
        starting != null &&
        starting >= 0 &&
        monthly != null &&
        monthly >= 0 &&
        compoundRate != null &&
        compoundRate >= 0 &&
        compoundRate <= 1000 &&
        compoundYears != null &&
        compoundYears > 0 &&
        compoundYears <= 100;
    final compound = validCompound
        ? CompoundInterestCalculation(
            principal: starting,
            monthlyContribution: monthly,
            annualRatePercent: compoundRate,
            years: compoundYears,
            frequency: _frequency,
          )
        : null;

    String? money(double? value) =>
        value == null || !value.isFinite ? null : _formatMoney(value);

    return _ToolPage(
      title: strings.everydayLoanCompound,
      results: _compoundTab
          ? [
              ToolResult(
                strings.everydayFinalBalance,
                money(compound?.finalBalance),
              ),
              ToolResult(
                strings.everydayInterestEarned,
                money(compound?.interestEarned),
              ),
            ]
          : [
              ToolResult(
                strings.everydayMonthlyPayment,
                money(loan?.monthlyPayment),
              ),
              ToolResult(
                strings.everydayTotalInterest,
                money(loan?.totalInterest),
              ),
            ],
      children: [
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: Text(strings.everydayLoanTab),
              selected: !_compoundTab,
              onSelected: (_) => setState(() => _compoundTab = false),
            ),
            ChoiceChip(
              label: Text(strings.everydayCompoundTab),
              selected: _compoundTab,
              onSelected: (_) => setState(() => _compoundTab = true),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (!_compoundTab) ...[
          _NumberField(
            key: const ValueKey('loan-principal-field'),
            controller: _principal,
            label: strings.everydayPrincipal,
            error: principal == null || principal <= 0
                ? strings.everydaySizeError
                : null,
            onChanged: _update,
          ),
          if (canPullDisplay) ...[
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ActionChip(
                avatar: Icon(
                  Icons.calculate_outlined,
                  size: 16,
                  color: model.panelTextColor,
                ),
                label: Text(
                  strings.useCurrentDisplay(_formatNumber(displayValue)),
                ),
                onPressed: () => setState(() {
                  _principal.text = _fieldText(displayValue);
                }),
              ),
            ),
          ],
          const SizedBox(height: 12),
          _NumberField(
            key: const ValueKey('loan-rate-field'),
            controller: _loanRate,
            label: strings.everydayAnnualRate,
            error: loanRate == null || loanRate < 0
                ? strings.everydayNonnegativeError
                : null,
            onChanged: _update,
          ),
          const SizedBox(height: 12),
          _NumberField(
            key: const ValueKey('loan-years-field'),
            controller: _loanYears,
            label: strings.everydayTermYears,
            error: loanYears == null || loanYears <= 0
                ? strings.everydaySizeError
                : null,
            onChanged: _update,
          ),
          const SizedBox(height: 12),
          _NumberField(
            key: const ValueKey('loan-extra-field'),
            controller: _extraLoan,
            label: strings.everydayExtraMonthlyPayment,
            error: extraLoan == null || extraLoan < 0
                ? strings.everydayNonnegativeError
                : null,
            onChanged: _update,
            last: true,
          ),
          if (loan != null && loan.monthlyPayment.isFinite) ...[
            const SizedBox(height: 16),
            _ToolPanel(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Semantics(
                  liveRegion: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _ResultAmount(
                        label: strings.everydayMonthlyPayment,
                        amount: _formatMoney(loan.monthlyPayment),
                      ),
                      const SizedBox(height: 12),
                      _ResultAmount(
                        label: strings.everydayTotalPayment,
                        amount: _formatMoney(loan.totalPayment),
                      ),
                      const SizedBox(height: 12),
                      _ResultAmount(
                        label: strings.everydayTotalInterest,
                        amount: _formatMoney(loan.totalInterest),
                      ),
                      if (loan.extraMonthlyPayment > 0 &&
                          (loan.monthsSaved > 0 || loan.interestSaved > 0)) ...[
                        const SizedBox(height: 12),
                        Divider(height: 1, color: model.panelBorderColor),
                        const SizedBox(height: 12),
                        _ResultAmount(
                          label: strings.everydayPayoffTime,
                          amount:
                              '${strings.everydayYearsMonths(loan.acceleratedMonths ~/ 12, loan.acceleratedMonths % 12)}'
                              '${loan.monthsSaved > 0 ? ' · ${strings.everydayTimeSaved(strings.everydayYearsMonths(loan.monthsSaved ~/ 12, loan.monthsSaved % 12))}' : ''}',
                        ),
                        const SizedBox(height: 12),
                        _ResultAmount(
                          label: strings.everydayInterestSaved,
                          amount: _formatMoney(loan.interestSaved),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => ClipboardHelper.copy(
                              context,
                              [
                                '${strings.everydayMonthlyPayment}: ${_formatMoney(loan.monthlyPayment)}',
                                '${strings.everydayTotalPayment}: ${_formatMoney(loan.totalPayment)}',
                                '${strings.everydayTotalInterest}: ${_formatMoney(loan.totalInterest)}',
                                if (loan.extraMonthlyPayment > 0 &&
                                    (loan.monthsSaved > 0 ||
                                        loan.interestSaved > 0)) ...[
                                  '${strings.everydayPayoffTime}: ${strings.everydayYearsMonths(loan.acceleratedMonths ~/ 12, loan.acceleratedMonths % 12)}',
                                  '${strings.everydayInterestSaved}: ${_formatMoney(loan.interestSaved)}',
                                ],
                              ].join('\n'),
                            ),
                            icon: const Icon(Icons.copy_outlined, size: 18),
                            label: Text(strings.copySummary),
                          ),
                          FilledButton.icon(
                            onPressed: () =>
                                _useInCalculator(loan.monthlyPayment),
                            icon: const Icon(
                              Icons.calculate_outlined,
                              size: 18,
                            ),
                            label: Text(strings.reuseResult),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ] else ...[
          _NumberField(
            key: const ValueKey('compound-starting-field'),
            controller: _starting,
            label: strings.everydayStartingBalance,
            error: starting == null || starting < 0
                ? strings.everydayNonnegativeError
                : null,
            onChanged: _update,
          ),
          const SizedBox(height: 12),
          _NumberField(
            key: const ValueKey('compound-monthly-field'),
            controller: _monthly,
            label: strings.everydayMonthlyContribution,
            error: monthly == null || monthly < 0
                ? strings.everydayNonnegativeError
                : null,
            onChanged: _update,
          ),
          const SizedBox(height: 12),
          _NumberField(
            key: const ValueKey('compound-rate-field'),
            controller: _compoundRate,
            label: strings.everydayAnnualRate,
            error: compoundRate == null || compoundRate < 0
                ? strings.everydayNonnegativeError
                : null,
            onChanged: _update,
          ),
          const SizedBox(height: 12),
          _NumberField(
            key: const ValueKey('compound-years-field'),
            controller: _compoundYears,
            label: strings.everydayTermYears,
            error: compoundYears == null || compoundYears <= 0
                ? strings.everydaySizeError
                : null,
            onChanged: _update,
            last: true,
          ),
          const SizedBox(height: 12),
          Text(
            strings.everydayCompoundingFrequency,
            style: TextStyle(
              color: model.readableTextColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: [
              for (final freq in CompoundFrequency.values)
                ChoiceChip(
                  label: Text(switch (freq) {
                    CompoundFrequency.monthly =>
                      strings.everydayCompoundMonthly,
                    CompoundFrequency.quarterly =>
                      strings.everydayCompoundQuarterly,
                    CompoundFrequency.yearly => strings.everydayCompoundYearly,
                  }),
                  selected: _frequency == freq,
                  onSelected: (_) => setState(() => _frequency = freq),
                ),
            ],
          ),
          if (compound != null && compound.finalBalance.isFinite) ...[
            const SizedBox(height: 16),
            _ToolPanel(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Semantics(
                  liveRegion: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _ResultAmount(
                        label: strings.everydayFinalBalance,
                        amount: _formatMoney(compound.finalBalance),
                      ),
                      const SizedBox(height: 12),
                      _ResultAmount(
                        label: strings.everydayTotalContributions,
                        amount: _formatMoney(compound.totalContributions),
                      ),
                      const SizedBox(height: 12),
                      _ResultAmount(
                        label: strings.everydayInterestEarned,
                        amount: _formatMoney(compound.interestEarned),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => ClipboardHelper.copy(
                              context,
                              '${strings.everydayFinalBalance}: ${_formatMoney(compound.finalBalance)}\n'
                              '${strings.everydayTotalContributions}: ${_formatMoney(compound.totalContributions)}\n'
                              '${strings.everydayInterestEarned}: ${_formatMoney(compound.interestEarned)}',
                            ),
                            icon: const Icon(Icons.copy_outlined, size: 18),
                            label: Text(strings.copySummary),
                          ),
                          FilledButton.icon(
                            onPressed: () =>
                                _useInCalculator(compound.finalBalance),
                            icon: const Icon(
                              Icons.calculate_outlined,
                              size: 18,
                            ),
                            label: Text(strings.reuseResult),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ],
    );
  }
}

class _FuelTripPage extends StatefulWidget {
  const _FuelTripPage();

  @override
  State<_FuelTripPage> createState() => _FuelTripPageState();
}

class _FuelTripPageState extends State<_FuelTripPage> {
  FuelEfficiencyUnit _unit = FuelEfficiencyUnit.litersPer100Km;
  final _distance = TextEditingController(text: '250');
  final _efficiency = TextEditingController(
    text: InputSettings.instance.localizeNumber('7.5'),
  );
  final _fuelPrice = TextEditingController(
    text: InputSettings.instance.localizeNumber('2.45'),
  );
  final _passengers = TextEditingController(text: '1');

  @override
  void dispose() {
    _distance.dispose();
    _efficiency.dispose();
    _fuelPrice.dispose();
    _passengers.dispose();
    super.dispose();
  }

  void _update(String _) => setState(() {});

  void _stepPassengers(int delta) {
    final current = int.tryParse(_passengers.text.trim()) ?? 1;
    final next = current + delta;
    if (next < 1) return;
    setState(() {
      final s = '$next';
      _passengers.value = TextEditingValue(
        text: s,
        selection: TextSelection.collapsed(offset: s.length),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = context.watch<ThemeModel>();
    final distance = Processor.parseNumericInput(_distance.text);
    final efficiency = Processor.parseNumericInput(_efficiency.text);
    final fuelPrice = Processor.parseNumericInput(_fuelPrice.text);
    final passengers = int.tryParse(_passengers.text.trim());

    final valid =
        distance != null &&
        distance > 0 &&
        efficiency != null &&
        efficiency > 0 &&
        fuelPrice != null &&
        fuelPrice >= 0 &&
        passengers != null &&
        passengers >= 1;
    final calc = valid
        ? FuelTripCalculation(
            distance: distance,
            efficiency: efficiency,
            fuelPrice: fuelPrice,
            unit: _unit,
            passengers: passengers,
          )
        : null;
    final displayValue = Processor.currentNumericValue;
    String? money(double? value) =>
        value == null || !value.isFinite ? null : _formatMoney(value);

    return _ToolPage(
      title: strings.everydayFuelTrip,
      results: [
        ToolResult(strings.everydayTripTotalCost, money(calc?.totalCost)),
        if (passengers != null && passengers > 1)
          ToolResult(strings.everydayCostPerPerson, money(calc?.costPerPerson))
        else
          ToolResult(
            strings.everydayFuelNeeded,
            calc == null || !calc.fuelNeeded.isFinite
                ? null
                : '${_formatNumber(double.parse(calc.fuelNeeded.toStringAsFixed(2)))} '
                      '${_unit.fuelSymbol}',
          ),
      ],
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final unit in FuelEfficiencyUnit.values)
              ChoiceChip(
                key: ValueKey('fuel-unit-${unit.name}'),
                label: Text(unit.label),
                selected: _unit == unit,
                onSelected: (_) => setState(() => _unit = unit),
              ),
          ],
        ),
        const SizedBox(height: 14),
        _NumberField(
          key: const ValueKey('fuel-distance-field'),
          controller: _distance,
          label: '${strings.everydayTripDistance} (${_unit.distanceSymbol})',
          error: distance == null || distance <= 0
              ? strings.everydaySizeError
              : null,
          onChanged: _update,
        ),
        if (displayValue != null && displayValue > 0) ...[
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ActionChip(
              avatar: Icon(
                Icons.calculate_outlined,
                size: 16,
                color: model.panelTextColor,
              ),
              label: Text(
                strings.useCurrentDisplay(_formatNumber(displayValue)),
              ),
              onPressed: () => setState(() {
                _distance.text = _fieldText(displayValue);
              }),
            ),
          ),
        ],
        const SizedBox(height: 12),
        _NumberField(
          key: const ValueKey('fuel-efficiency-field'),
          controller: _efficiency,
          label: '${strings.everydayFuelEfficiency} (${_unit.label})',
          error: efficiency == null || efficiency <= 0
              ? strings.everydaySizeError
              : null,
          onChanged: _update,
        ),
        const SizedBox(height: 12),
        _NumberField(
          key: const ValueKey('fuel-price-field'),
          controller: _fuelPrice,
          label: '${strings.everydayFuelPrice} (/${_unit.fuelSymbol})',
          error: fuelPrice == null || fuelPrice < 0
              ? strings.everydayNonnegativeError
              : null,
          onChanged: _update,
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _NumberField(
                key: const ValueKey('fuel-passengers-field'),
                controller: _passengers,
                label: strings.everydayPassengers,
                error: passengers == null || passengers < 1
                    ? strings.everydayCountError
                    : null,
                onChanged: _update,
                decimal: false,
                last: true,
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              tooltip: strings.decreasePeople,
              color: model.readableTextColor,
              onPressed: (passengers != null && passengers > 1)
                  ? () => _stepPassengers(-1)
                  : null,
              icon: const Icon(Icons.remove_circle_outline),
            ),
            IconButton(
              tooltip: strings.increasePeople,
              color: model.readableTextColor,
              onPressed: () => _stepPassengers(1),
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
        if (calc != null &&
            calc.fuelNeeded.isFinite &&
            calc.totalCost.isFinite &&
            calc.costPerPerson.isFinite) ...[
          const SizedBox(height: 16),
          _ToolPanel(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Semantics(
                liveRegion: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ResultAmount(
                      label: strings.everydayFuelNeeded,
                      amount:
                          '${_formatNumber(double.parse(calc.fuelNeeded.toStringAsFixed(2)))} ${_unit.fuelSymbol}',
                    ),
                    const SizedBox(height: 12),
                    _ResultAmount(
                      label: strings.everydayTripTotalCost,
                      amount: _formatMoney(calc.totalCost),
                    ),
                    if (calc.passengers > 1) ...[
                      const SizedBox(height: 12),
                      _ResultAmount(
                        label: strings.everydayCostPerPerson,
                        amount: _formatMoney(calc.costPerPerson),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => ClipboardHelper.copy(
                            context,
                            [
                              '${strings.everydayFuelNeeded}: ${_formatMoney(calc.fuelNeeded)} ${_unit.fuelSymbol}',
                              '${strings.everydayTripTotalCost}: ${_formatMoney(calc.totalCost)}',
                              if (calc.passengers > 1)
                                '${strings.everydayCostPerPerson}: ${_formatMoney(calc.costPerPerson)}',
                            ].join('\n'),
                          ),
                          icon: const Icon(Icons.copy_outlined, size: 18),
                          label: Text(strings.copySummary),
                        ),
                        FilledButton.icon(
                          onPressed: () {
                            final target = calc.passengers > 1
                                ? calc.costPerPerson
                                : calc.totalCost;
                            Processor.useResult(
                              double.parse(target.toStringAsFixed(2)),
                            );
                            Navigator.of(
                              context,
                            ).popUntil((route) => route.isFirst);
                          },
                          icon: const Icon(Icons.calculate_outlined, size: 18),
                          label: Text(strings.reuseResult),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _QuickStatsPage extends StatefulWidget {
  const _QuickStatsPage();

  @override
  State<_QuickStatsPage> createState() => _QuickStatsPageState();
}

class _QuickStatsPageState extends State<_QuickStatsPage> {
  static const _sample = '12.5, 18, 24.75, 30, 42';

  final _input = TextEditingController(
    text: InputSettings.instance.localizeExpression('12, 18, 24, 30, 42'),
  );
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _input.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _appendNumber(String value) {
    final current = _input.text.trim();
    final separator = InputSettings.instance.argumentSeparator;
    final updated = current.isEmpty ? value : '$current$separator $value';
    setState(() {
      _input.value = TextEditingValue(
        text: updated,
        selection: TextSelection.collapsed(offset: updated.length),
      );
    });
  }

  void _useInCalculator(double value) {
    Processor.useResult(value);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  String _formatStat(double value) {
    if (!value.isFinite) return '—';
    if (value.abs() >= 0.001 && value.abs() < 1e12) {
      return _formatNumber(double.parse(value.toStringAsFixed(6)));
    }
    return _formatNumber(value);
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final model = context.watch<ThemeModel>();
    final parsed = QuickStatsCalculation.parseNumbers(_input.text);
    final hasError = _input.text.trim().isNotEmpty && parsed == null;
    final stats = parsed != null && parsed.isNotEmpty
        ? QuickStatsCalculation(parsed)
        : null;
    final displayValue = Processor.currentNumericValue;

    return _ToolPage(
      title: strings.everydayQuickStats,
      // A list of numbers needs separators, so it keeps the full keyboard.
      editingText: _focus.hasFocus,
      results: [
        ToolResult(
          strings.statsMean,
          stats == null ? null : _formatStat(stats.mean),
        ),
        ToolResult(
          strings.statsSum,
          stats == null ? null : _formatStat(stats.sum),
        ),
      ],
      children: [
        TextField(
          key: const ValueKey('quick-stats-input'),
          controller: _input,
          focusNode: _focus,
          minLines: 2,
          maxLines: 5,
          style: TextStyle(
            color: model.readableTextColor,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
          keyboardType: TextInputType.multiline,
          inputFormatters: [LengthLimitingTextInputFormatter(2048)],
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: InputSettings.instance.commaDecimalEnabled
                ? strings.statsInputLabelSemicolon
                : strings.statsInputLabel,
            hintText: strings.statsInputHint(
              InputSettings.instance.localizeExpression(_sample),
            ),
            errorText: hasError ? strings.formulaInvalidInput : null,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            if (displayValue != null && displayValue.isFinite)
              Builder(
                builder: (context) {
                  final text = _fieldText(displayValue);
                  return ActionChip(
                    key: const ValueKey('stats-append-display'),
                    avatar: Icon(
                      Icons.add,
                      size: 16,
                      color: model.panelTextColor,
                    ),
                    label: Text(
                      strings.statsAppendDisplay(_formatNumber(displayValue)),
                    ),
                    onPressed: () => _appendNumber(text),
                  );
                },
              ),
            ActionChip(
              key: const ValueKey('stats-sample-chip'),
              label: Text(strings.statsSampleValues),
              onPressed: () => setState(() {
                final sample = InputSettings.instance.localizeExpression(
                  _sample,
                );
                _input.value = TextEditingValue(
                  text: sample,
                  selection: TextSelection.collapsed(offset: sample.length),
                );
              }),
            ),
            if (_input.text.trim().isNotEmpty)
              ActionChip(
                key: const ValueKey('stats-clear-chip'),
                label: Text(strings.clear),
                onPressed: () => setState(_input.clear),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (stats == null)
          _ToolPanel(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                strings.statsEmptyHint,
                textAlign: TextAlign.center,
                style: TextStyle(color: model.panelTextColor),
              ),
            ),
          )
        else
          _ToolPanel(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Semantics(
                liveRegion: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _ResultAmount(
                            label: strings.statsMean,
                            amount: _formatStat(stats.mean),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ResultAmount(
                            label: strings.statsSum,
                            amount: _formatStat(stats.sum),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _ResultAmount(
                            label: strings.statsMedian,
                            amount: _formatStat(stats.median),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ResultAmount(
                            label: strings.statsCount,
                            amount: '${stats.count}',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _ResultAmount(
                            label: strings.statsMinMax,
                            amount:
                                '${_formatStat(stats.min)} / ${_formatStat(stats.max)}',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ResultAmount(
                            label: strings.statsStdDev,
                            amount: _formatStat(stats.stdDev),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => ClipboardHelper.copy(
                            context,
                            '${strings.statsCount}: ${stats.count}\n'
                            '${strings.statsSum}: ${_formatStat(stats.sum)}\n'
                            '${strings.statsMean}: ${_formatStat(stats.mean)}\n'
                            '${strings.statsMedian}: ${_formatStat(stats.median)}\n'
                            '${strings.statsMinMax}: ${_formatStat(stats.min)} / ${_formatStat(stats.max)}\n'
                            '${strings.statsStdDev}: ${_formatStat(stats.stdDev)}',
                          ),
                          icon: const Icon(Icons.copy_outlined, size: 18),
                          label: Text(strings.copySummary),
                        ),
                        OutlinedButton.icon(
                          key: const ValueKey('stats-use-sum'),
                          onPressed: stats.sum.isFinite
                              ? () => _useInCalculator(stats.sum)
                              : null,
                          icon: const Icon(Icons.functions, size: 18),
                          label: Text(strings.historyUseSum),
                        ),
                        FilledButton.icon(
                          key: const ValueKey('stats-use-mean'),
                          onPressed: stats.mean.isFinite
                              ? () => _useInCalculator(stats.mean)
                              : null,
                          icon: const Icon(Icons.calculate_outlined, size: 18),
                          label: Text(strings.historyUseAverage),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.error,
    required this.onChanged,
    this.decimal = true,
    this.signed = false,
    this.last = false,
  });

  final TextEditingController controller;
  final String label;
  final String? error;
  final ValueChanged<String> onChanged;
  final bool decimal;
  final bool signed;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return ToolNumberField(
      controller: controller,
      decimal: decimal,
      signed: signed,
      textInputAction: last ? TextInputAction.done : TextInputAction.next,
      onChanged: onChanged,
      error: error,
      decoration: InputDecoration(labelText: label),
    );
  }
}

class _ToolPage extends StatelessWidget {
  const _ToolPage({
    required this.title,
    required this.children,
    this.actions,
    this.results = const [],
    this.editingText = false,
  });

  final String title;
  final List<Widget> children;
  final List<Widget>? actions;

  /// What to keep in view while the inputs are edited, most important first.
  final List<ToolResult> results;
  final bool editingText;

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    final theme = Theme.of(context);
    final ink = model.readableTextColor;
    final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(
        color: model.highContrastEnabled ? ink : model.panelBorderColor,
      ),
    );
    final focusedOutline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: ink, width: 2),
    );
    return Theme(
      data: theme.copyWith(
        textTheme: theme.textTheme.apply(
          bodyColor: model.panelTextColor,
          displayColor: model.panelTextColor,
        ),
        colorScheme: theme.colorScheme.copyWith(
          primary: ink,
          onPrimary: model.backgroundColor,
          secondaryContainer: model.panelTextColor,
          onSecondaryContainer: model.panelColor,
          surface: model.panelColor,
          onSurface: model.panelTextColor,
          onSurfaceVariant: model.panelTextColor,
          outline: ink,
          error: ink,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: !model.highContrastEnabled,
          fillColor: model.panelColor,
          border: outline,
          enabledBorder: outline,
          focusedBorder: focusedOutline,
          errorBorder: outline,
          focusedErrorBorder: focusedOutline,
          errorMaxLines: 3,
        ),
      ),
      child: Scaffold(
        backgroundColor: model.backgroundColor,
        appBar: AppBar(
          backgroundColor: model.backgroundColor,
          foregroundColor: ink,
          scrolledUnderElevation: 0,
          leading: const ToolBackButton(),
          title: Text(title),
          actions: actions,
        ),
        body: SafeArea(
          top: false,
          child: ToolKeypadHost(
            results: results,
            editingText: editingText,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ToolPanel extends StatelessWidget {
  const _ToolPanel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ThemeModel>();
    return Material(
      animationDuration: AppMotion.duration(context, AppMotion.theme),
      color: model.panelColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: model.panelBorderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}

class _ResultAmount extends StatelessWidget {
  const _ResultAmount({required this.label, required this.amount});

  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 4),
        AnimatedValueSwitcher(
          valueKey: amount,
          child: SelectableText(
            amount,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );
  }
}
