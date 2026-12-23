// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(date) => "Built-in rates from ${date}";

  static String m1(date) => "Rates from ${date}";

  static String m2(item) => "${item} is the best value.";

  static String m3(letter) => "Item ${letter}";

  static String m4(amount) => "1 person pays ${amount}";

  static String m5(people, amount) => "${people} people pay ${amount}";

  static String m6(percent, savings, unit) =>
      "Saves ${percent}% (${savings} per ${unit})";

  static String m7(time) => "Saves ${time}";

  static String m8(price, unit) => "${price} per ${unit}";

  static String m9(weeks, days) =>
      "${Intl.plural(weeks, one: '1 week', other: '${weeks} weeks')} ${Intl.plural(days, one: '1 day', other: '${days} days')}";

  static String m10(years, months) => "${years} yr ${months} mo";

  static String m11(alternate, baseline) =>
      "Difference (${alternate} − ${baseline})";

  static String m12(average) => "Avg: ${average}";

  static String m13(count, total) => "Sum (${count}): ${total}";

  static String m14(address) => "Could not be opened here. Copied ${address}";

  static String m15(message, position) => "${message} (character ${position})";

  static String m16(name) => "The function ${name} is unknown.";

  static String m17(name) => "Replace ${name} with a number or Ans.";

  static String m18(value) => "Add display (${value})";

  static String m19(example) => "e.g. ${example}";

  static String m20(name) => "Active: ${name}";

  static String m21(example) =>
      "Group digits in large numbers, such as ${example}";

  static String m22(value) => "Use display (${value})";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "Classic_15_Puzzle": MessageLookupByLibrary.simpleMessage(
      "Classic 15 Puzzle",
    ),
    "Classic_2048": MessageLookupByLibrary.simpleMessage("Classic 2048"),
    "Classic_Memory_Game": MessageLookupByLibrary.simpleMessage(
      "Classic Memory Game",
    ),
    "Classic_Minesweeper": MessageLookupByLibrary.simpleMessage(
      "Classic Minesweeper",
    ),
    "Classic_Reversi": MessageLookupByLibrary.simpleMessage("Classic Reversi"),
    "Classic_Tic_Tac_Toe": MessageLookupByLibrary.simpleMessage(
      "Classic Tic Tac Toe",
    ),
    "Crazy_Pyramid": MessageLookupByLibrary.simpleMessage("Crazy Pyramid"),
    "Easy_Unit": MessageLookupByLibrary.simpleMessage("Easy Unit"),
    "Falling_Block_Puzzle": MessageLookupByLibrary.simpleMessage(
      "Falling Block Puzzle",
    ),
    "Flappy_Fish": MessageLookupByLibrary.simpleMessage("Flappy Fish"),
    "Fling_Knife": MessageLookupByLibrary.simpleMessage("Fling Knife"),
    "Garden_Catch_Bugs": MessageLookupByLibrary.simpleMessage(
      "Garden: Catch Bugs",
    ),
    "How_to_change_level": MessageLookupByLibrary.simpleMessage(
      "How to change the level?",
    ),
    "How_to_change_level_explain": MessageLookupByLibrary.simpleMessage(
      "You can change the level by taping the right/left button before the game start or after click Reset button.",
    ),
    "Image_Guru": MessageLookupByLibrary.simpleMessage("Image Guru"),
    "Instant_Face": MessageLookupByLibrary.simpleMessage("Instant Face"),
    "Minesweeper_Go": MessageLookupByLibrary.simpleMessage("Minesweeper Go"),
    "More": MessageLookupByLibrary.simpleMessage("More"),
    "MoreApps": MessageLookupByLibrary.simpleMessage("More Apps"),
    "Onlynote": MessageLookupByLibrary.simpleMessage("Onlynote"),
    "Relaxing_Up": MessageLookupByLibrary.simpleMessage("Relaxing Up"),
    "Saving_Ambulance": MessageLookupByLibrary.simpleMessage(
      "Saving Ambulance",
    ),
    "Shows": MessageLookupByLibrary.simpleMessage("Shows"),
    "Simple_Calculator": MessageLookupByLibrary.simpleMessage(
      "Simple Calculator",
    ),
    "Simple_English_Dictionary": MessageLookupByLibrary.simpleMessage(
      "Simple English Dictionary",
    ),
    "Solitaire_Guru": MessageLookupByLibrary.simpleMessage("Solitaire Guru"),
    "Space_Jumper": MessageLookupByLibrary.simpleMessage("Space Jumper"),
    "Sudoku_Lovers": MessageLookupByLibrary.simpleMessage("Sudoku Lovers"),
    "TripMark": MessageLookupByLibrary.simpleMessage("TripMark"),
    "We_Play_Piano": MessageLookupByLibrary.simpleMessage("We Play Piano"),
    "World_Weather_Live": MessageLookupByLibrary.simpleMessage(
      "World Weather Live",
    ),
    "Yes_Habit": MessageLookupByLibrary.simpleMessage("Yes Habit"),
    "aboutAndSupport": MessageLookupByLibrary.simpleMessage(
      "Support and about",
    ),
    "adPrivacyOptions": MessageLookupByLibrary.simpleMessage(
      "Ad privacy options",
    ),
    "adPrivacyUnavailable": MessageLookupByLibrary.simpleMessage(
      "The ad privacy options could not be opened. Check your connection and try again.",
    ),
    "add": MessageLookupByLibrary.simpleMessage("Add"),
    "allClear": MessageLookupByLibrary.simpleMessage("All clear"),
    "alwaysOnTop": MessageLookupByLibrary.simpleMessage("Keep window on top"),
    "alwaysOnTopDescription": MessageLookupByLibrary.simpleMessage(
      "Float SwiftSum above other windows on macOS",
    ),
    "background_music": MessageLookupByLibrary.simpleMessage(
      "Background Music",
    ),
    "backspace": MessageLookupByLibrary.simpleMessage("Backspace"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Backup and restore",
    ),
    "backupCopied": MessageLookupByLibrary.simpleMessage(
      "Backup JSON copied to clipboard.",
    ),
    "backupExport": MessageLookupByLibrary.simpleMessage("Export backup"),
    "backupExportDescription": MessageLookupByLibrary.simpleMessage(
      "Copy your history, formulas, themes, and settings as JSON",
    ),
    "backupImport": MessageLookupByLibrary.simpleMessage("Import backup"),
    "backupImportAction": MessageLookupByLibrary.simpleMessage("Restore"),
    "backupImportDescription": MessageLookupByLibrary.simpleMessage(
      "Restore saved data from a JSON backup",
    ),
    "backupImportFailed": MessageLookupByLibrary.simpleMessage(
      "Invalid backup JSON. Nothing was changed.",
    ),
    "backupImportSuccess": MessageLookupByLibrary.simpleMessage(
      "Backup restored.",
    ),
    "backupPasteHint": MessageLookupByLibrary.simpleMessage(
      "Paste SwiftSum JSON backup",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "changeSign": MessageLookupByLibrary.simpleMessage("Change sign"),
    "clear": MessageLookupByLibrary.simpleMessage("Clear"),
    "clearAllHistory": MessageLookupByLibrary.simpleMessage("Clear all"),
    "clearEntry": MessageLookupByLibrary.simpleMessage("Clear entry"),
    "clearHistoryMessage": MessageLookupByLibrary.simpleMessage(
      "This will remove all saved calculations.",
    ),
    "clearHistoryTitle": MessageLookupByLibrary.simpleMessage("Clear history?"),
    "clearInput": MessageLookupByLibrary.simpleMessage("Clear input"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Clear search"),
    "clipboardUnavailable": MessageLookupByLibrary.simpleMessage(
      "Clipboard is unavailable. Please try again.",
    ),
    "commaDecimal": MessageLookupByLibrary.simpleMessage(
      "Comma decimal separator",
    ),
    "commaDecimalDescription": MessageLookupByLibrary.simpleMessage(
      "Use a comma for decimals, such as 1.234,56",
    ),
    "converterAcre": MessageLookupByLibrary.simpleMessage("Acres"),
    "converterAllUnits": MessageLookupByLibrary.simpleMessage(
      "All conversions",
    ),
    "converterAmount": MessageLookupByLibrary.simpleMessage("Value"),
    "converterArea": MessageLookupByLibrary.simpleMessage("Area"),
    "converterAtmosphere": MessageLookupByLibrary.simpleMessage("Atmospheres"),
    "converterBar": MessageLookupByLibrary.simpleMessage("Bar"),
    "converterBtu": MessageLookupByLibrary.simpleMessage("BTU"),
    "converterByte": MessageLookupByLibrary.simpleMessage("Bytes"),
    "converterCalorie": MessageLookupByLibrary.simpleMessage("Calories"),
    "converterCelsius": MessageLookupByLibrary.simpleMessage("Celsius"),
    "converterCentimeter": MessageLookupByLibrary.simpleMessage("Centimetres"),
    "converterData": MessageLookupByLibrary.simpleMessage("Data"),
    "converterDay": MessageLookupByLibrary.simpleMessage("Days"),
    "converterEnergy": MessageLookupByLibrary.simpleMessage("Energy"),
    "converterFahrenheit": MessageLookupByLibrary.simpleMessage("Fahrenheit"),
    "converterFoot": MessageLookupByLibrary.simpleMessage("Feet"),
    "converterFrom": MessageLookupByLibrary.simpleMessage("From"),
    "converterGigabyte": MessageLookupByLibrary.simpleMessage("Gigabytes"),
    "converterGram": MessageLookupByLibrary.simpleMessage("Grams"),
    "converterHectare": MessageLookupByLibrary.simpleMessage("Hectares"),
    "converterHour": MessageLookupByLibrary.simpleMessage("Hours"),
    "converterInch": MessageLookupByLibrary.simpleMessage("Inches"),
    "converterJoule": MessageLookupByLibrary.simpleMessage("Joules"),
    "converterKelvin": MessageLookupByLibrary.simpleMessage("Kelvin"),
    "converterKilobyte": MessageLookupByLibrary.simpleMessage("Kilobytes"),
    "converterKilocalorie": MessageLookupByLibrary.simpleMessage(
      "Kilocalories",
    ),
    "converterKilogram": MessageLookupByLibrary.simpleMessage("Kilograms"),
    "converterKilojoule": MessageLookupByLibrary.simpleMessage("Kilojoules"),
    "converterKilometer": MessageLookupByLibrary.simpleMessage("Kilometres"),
    "converterKilopascal": MessageLookupByLibrary.simpleMessage("Kilopascals"),
    "converterKilowattHour": MessageLookupByLibrary.simpleMessage(
      "Kilowatt-hours",
    ),
    "converterKmPerHour": MessageLookupByLibrary.simpleMessage(
      "Kilometres per hour",
    ),
    "converterKnot": MessageLookupByLibrary.simpleMessage("Knots"),
    "converterLength": MessageLookupByLibrary.simpleMessage("Length"),
    "converterLiter": MessageLookupByLibrary.simpleMessage("Litres"),
    "converterMass": MessageLookupByLibrary.simpleMessage("Mass"),
    "converterMegabyte": MessageLookupByLibrary.simpleMessage("Megabytes"),
    "converterMeter": MessageLookupByLibrary.simpleMessage("Metres"),
    "converterMetersPerSecond": MessageLookupByLibrary.simpleMessage(
      "Metres per second",
    ),
    "converterMile": MessageLookupByLibrary.simpleMessage("Miles"),
    "converterMilesPerHour": MessageLookupByLibrary.simpleMessage(
      "Miles per hour",
    ),
    "converterMilligram": MessageLookupByLibrary.simpleMessage("Milligrams"),
    "converterMilliliter": MessageLookupByLibrary.simpleMessage("Millilitres"),
    "converterMillimeter": MessageLookupByLibrary.simpleMessage("Millimetres"),
    "converterMinute": MessageLookupByLibrary.simpleMessage("Minutes"),
    "converterMmHg": MessageLookupByLibrary.simpleMessage(
      "Millimetres of mercury",
    ),
    "converterOunce": MessageLookupByLibrary.simpleMessage("Ounces"),
    "converterPinPair": MessageLookupByLibrary.simpleMessage("Pin unit pair"),
    "converterPinnedPairs": MessageLookupByLibrary.simpleMessage(
      "Quick presets",
    ),
    "converterPound": MessageLookupByLibrary.simpleMessage("Pounds"),
    "converterPressure": MessageLookupByLibrary.simpleMessage("Pressure"),
    "converterPsi": MessageLookupByLibrary.simpleMessage("PSI"),
    "converterSecond": MessageLookupByLibrary.simpleMessage("Seconds"),
    "converterSpeed": MessageLookupByLibrary.simpleMessage("Speed"),
    "converterSquareCentimeter": MessageLookupByLibrary.simpleMessage(
      "Square centimetres",
    ),
    "converterSquareFoot": MessageLookupByLibrary.simpleMessage("Square feet"),
    "converterSquareInch": MessageLookupByLibrary.simpleMessage(
      "Square inches",
    ),
    "converterSquareKilometer": MessageLookupByLibrary.simpleMessage(
      "Square kilometres",
    ),
    "converterSquareMeter": MessageLookupByLibrary.simpleMessage(
      "Square metres",
    ),
    "converterSquareMile": MessageLookupByLibrary.simpleMessage("Square miles"),
    "converterSwap": MessageLookupByLibrary.simpleMessage("Swap units"),
    "converterTablespoon": MessageLookupByLibrary.simpleMessage("Tablespoons"),
    "converterTeaspoon": MessageLookupByLibrary.simpleMessage("Teaspoons"),
    "converterTemperature": MessageLookupByLibrary.simpleMessage("Temperature"),
    "converterTerabyte": MessageLookupByLibrary.simpleMessage("Terabytes"),
    "converterTime": MessageLookupByLibrary.simpleMessage("Time"),
    "converterTo": MessageLookupByLibrary.simpleMessage("To"),
    "converterTonne": MessageLookupByLibrary.simpleMessage("Metric tonnes"),
    "converterUkFluidOunce": MessageLookupByLibrary.simpleMessage(
      "Imperial fluid ounces",
    ),
    "converterUkGallon": MessageLookupByLibrary.simpleMessage(
      "Imperial gallons",
    ),
    "converterUnpinPair": MessageLookupByLibrary.simpleMessage(
      "Unpin unit pair",
    ),
    "converterUsCup": MessageLookupByLibrary.simpleMessage("US cups"),
    "converterUsFluidOunce": MessageLookupByLibrary.simpleMessage(
      "US fluid ounces",
    ),
    "converterUsGallon": MessageLookupByLibrary.simpleMessage("US gallons"),
    "converterVolume": MessageLookupByLibrary.simpleMessage("Volume"),
    "converterWattHour": MessageLookupByLibrary.simpleMessage("Watt-hours"),
    "converterWeek": MessageLookupByLibrary.simpleMessage("Weeks"),
    "converterYard": MessageLookupByLibrary.simpleMessage("Yards"),
    "copied": MessageLookupByLibrary.simpleMessage("Copied"),
    "copyAllHistory": MessageLookupByLibrary.simpleMessage("Copy all history"),
    "copyCalculation": MessageLookupByLibrary.simpleMessage("Copy calculation"),
    "copyMatchingHistory": MessageLookupByLibrary.simpleMessage(
      "Copy matching calculations",
    ),
    "copyResult": MessageLookupByLibrary.simpleMessage("Copy result"),
    "copySummary": MessageLookupByLibrary.simpleMessage("Copy summary"),
    "currencyConverter": MessageLookupByLibrary.simpleMessage(
      "Currency converter",
    ),
    "currencyConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "20 currencies with daily rates, also offline",
    ),
    "currencyCustomRate": MessageLookupByLibrary.simpleMessage("Custom rate"),
    "currencyCustomRateActive": MessageLookupByLibrary.simpleMessage(
      "Using custom rate",
    ),
    "currencyOfflineRates": m0,
    "currencyPinPair": MessageLookupByLibrary.simpleMessage(
      "Pin currency pair",
    ),
    "currencyPopularConversions": MessageLookupByLibrary.simpleMessage(
      "Other currencies",
    ),
    "currencyRate": MessageLookupByLibrary.simpleMessage("Exchange rate"),
    "currencyRefreshFailed": MessageLookupByLibrary.simpleMessage(
      "Could not refresh rates. Using saved rates.",
    ),
    "currencyRefreshRates": MessageLookupByLibrary.simpleMessage(
      "Refresh rates",
    ),
    "currencyRefreshSuccess": MessageLookupByLibrary.simpleMessage(
      "Exchange rates updated.",
    ),
    "currencyResetRate": MessageLookupByLibrary.simpleMessage("Reset rate"),
    "currencyUnpinPair": MessageLookupByLibrary.simpleMessage(
      "Unpin currency pair",
    ),
    "currencyUpdatedAt": m1,
    "customTheme": MessageLookupByLibrary.simpleMessage("Custom theme"),
    "customThemeApply": MessageLookupByLibrary.simpleMessage(
      "Apply custom theme",
    ),
    "customThemeBackground": MessageLookupByLibrary.simpleMessage("Background"),
    "customThemeContrastGood": MessageLookupByLibrary.simpleMessage(
      "Contrast check: WCAG AA passed",
    ),
    "customThemeDescription": MessageLookupByLibrary.simpleMessage(
      "Build your own palette with live contrast checks",
    ),
    "customThemeFunctionKeys": MessageLookupByLibrary.simpleMessage(
      "Function keys",
    ),
    "customThemeNumberKeys": MessageLookupByLibrary.simpleMessage(
      "Number keys",
    ),
    "customThemeOperatorKeys": MessageLookupByLibrary.simpleMessage(
      "Operator keys",
    ),
    "darkTheme": MessageLookupByLibrary.simpleMessage("Dark theme"),
    "decimalPoint": MessageLookupByLibrary.simpleMessage("Decimal point"),
    "decreasePeople": MessageLookupByLibrary.simpleMessage("Decrease people"),
    "deleteCalculation": MessageLookupByLibrary.simpleMessage(
      "Delete calculation",
    ),
    "divide": MessageLookupByLibrary.simpleMessage("Divide"),
    "editFirstOperand": MessageLookupByLibrary.simpleMessage(
      "Edit first number",
    ),
    "editSecondOperand": MessageLookupByLibrary.simpleMessage(
      "Edit second number",
    ),
    "equals": MessageLookupByLibrary.simpleMessage("Equals"),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "everydayAbsoluteChange": MessageLookupByLibrary.simpleMessage("Change"),
    "everydayAddItem": MessageLookupByLibrary.simpleMessage("Add item"),
    "everydayAnnualRate": MessageLookupByLibrary.simpleMessage(
      "Annual interest rate (%)",
    ),
    "everydayBestValue": m2,
    "everydayBill": MessageLookupByLibrary.simpleMessage("Bill amount"),
    "everydayBillTotal": MessageLookupByLibrary.simpleMessage("Total with tip"),
    "everydayBusinessDays": MessageLookupByLibrary.simpleMessage(
      "Business days (Mon–Fri)",
    ),
    "everydayCategoryConverters": MessageLookupByLibrary.simpleMessage(
      "Conversion, travel & data",
    ),
    "everydayCategoryFinance": MessageLookupByLibrary.simpleMessage(
      "Finance & business",
    ),
    "everydayCategoryShopping": MessageLookupByLibrary.simpleMessage(
      "Shopping & dining",
    ),
    "everydayCompoundMonthly": MessageLookupByLibrary.simpleMessage("Monthly"),
    "everydayCompoundQuarterly": MessageLookupByLibrary.simpleMessage(
      "Quarterly",
    ),
    "everydayCompoundTab": MessageLookupByLibrary.simpleMessage("Compound"),
    "everydayCompoundYearly": MessageLookupByLibrary.simpleMessage("Yearly"),
    "everydayCompoundingFrequency": MessageLookupByLibrary.simpleMessage(
      "Compounding",
    ),
    "everydayCost": MessageLookupByLibrary.simpleMessage("Cost"),
    "everydayCostPerPerson": MessageLookupByLibrary.simpleMessage(
      "Cost per person",
    ),
    "everydayCount": MessageLookupByLibrary.simpleMessage("Count"),
    "everydayCountError": MessageLookupByLibrary.simpleMessage(
      "Enter a positive whole number.",
    ),
    "everydayCurrentCalculatorValue": MessageLookupByLibrary.simpleMessage(
      "Current calculator value",
    ),
    "everydayDateAddTab": MessageLookupByLibrary.simpleMessage(
      "Add or subtract",
    ),
    "everydayDateCalculator": MessageLookupByLibrary.simpleMessage(
      "Date calculator",
    ),
    "everydayDateCalculatorSubtitle": MessageLookupByLibrary.simpleMessage(
      "Days and weekdays between dates or add/subtract days",
    ),
    "everydayDateDifferenceTab": MessageLookupByLibrary.simpleMessage(
      "Between dates",
    ),
    "everydayDaysOffset": MessageLookupByLibrary.simpleMessage(
      "Days (negative to subtract)",
    ),
    "everydayDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "Discount (%)",
    ),
    "everydayDiscountTax": MessageLookupByLibrary.simpleMessage(
      "Discount and tax",
    ),
    "everydayDiscountTaxSubtitle": MessageLookupByLibrary.simpleMessage(
      "Stacked discounts plus sales tax or inclusive GST/VAT",
    ),
    "everydayEach": MessageLookupByLibrary.simpleMessage("item"),
    "everydayEndDate": MessageLookupByLibrary.simpleMessage("End date"),
    "everydayEqualPrice": MessageLookupByLibrary.simpleMessage(
      "Both items have the same unit price.",
    ),
    "everydayExtraDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "Extra discount (%)",
    ),
    "everydayExtraMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "Extra monthly payment",
    ),
    "everydayFinalBalance": MessageLookupByLibrary.simpleMessage(
      "Final balance",
    ),
    "everydayFinalPrice": MessageLookupByLibrary.simpleMessage("Final price"),
    "everydayFromValue": MessageLookupByLibrary.simpleMessage("From value"),
    "everydayFuelEfficiency": MessageLookupByLibrary.simpleMessage(
      "Fuel efficiency",
    ),
    "everydayFuelNeeded": MessageLookupByLibrary.simpleMessage("Fuel needed"),
    "everydayFuelPrice": MessageLookupByLibrary.simpleMessage("Fuel price"),
    "everydayFuelTrip": MessageLookupByLibrary.simpleMessage(
      "Fuel and trip cost",
    ),
    "everydayFuelTripSubtitle": MessageLookupByLibrary.simpleMessage(
      "Estimate fuel needed, trip cost, and cost per passenger",
    ),
    "everydayInterestEarned": MessageLookupByLibrary.simpleMessage(
      "Interest earned",
    ),
    "everydayInterestSaved": MessageLookupByLibrary.simpleMessage(
      "Interest saved",
    ),
    "everydayItemA": MessageLookupByLibrary.simpleMessage("Item A"),
    "everydayItemACheaper": MessageLookupByLibrary.simpleMessage(
      "Item A costs less per unit.",
    ),
    "everydayItemB": MessageLookupByLibrary.simpleMessage("Item B"),
    "everydayItemBCheaper": MessageLookupByLibrary.simpleMessage(
      "Item B costs less per unit.",
    ),
    "everydayItemLabel": m3,
    "everydayLoanCompound": MessageLookupByLibrary.simpleMessage(
      "Loan and interest",
    ),
    "everydayLoanCompoundSubtitle": MessageLookupByLibrary.simpleMessage(
      "Monthly payments, extra payoff savings, and compound growth",
    ),
    "everydayLoanTab": MessageLookupByLibrary.simpleMessage("Loan"),
    "everydayMargin": MessageLookupByLibrary.simpleMessage("Profit margin"),
    "everydayMarginTab": MessageLookupByLibrary.simpleMessage("Margin"),
    "everydayMarkup": MessageLookupByLibrary.simpleMessage("Markup"),
    "everydayMoneyError": MessageLookupByLibrary.simpleMessage(
      "Enter a non-negative amount with up to two decimal places.",
    ),
    "everydayMonthlyContribution": MessageLookupByLibrary.simpleMessage(
      "Monthly contribution",
    ),
    "everydayMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "Monthly payment",
    ),
    "everydayNonnegativeError": MessageLookupByLibrary.simpleMessage(
      "Enter a non-negative number.",
    ),
    "everydayOnePersonPays": m4,
    "everydayOriginalPrice": MessageLookupByLibrary.simpleMessage(
      "Original price",
    ),
    "everydayPackCount": MessageLookupByLibrary.simpleMessage("Pack count"),
    "everydayPackageSize": MessageLookupByLibrary.simpleMessage("Package size"),
    "everydayPassengers": MessageLookupByLibrary.simpleMessage("Passengers"),
    "everydayPayoffTime": MessageLookupByLibrary.simpleMessage("Payoff time"),
    "everydayPeople": MessageLookupByLibrary.simpleMessage("Number of people"),
    "everydayPeoplePay": m5,
    "everydayPerPerson": MessageLookupByLibrary.simpleMessage("Per person"),
    "everydayPercentChange": MessageLookupByLibrary.simpleMessage(
      "Percentage change",
    ),
    "everydayPercentChangeTab": MessageLookupByLibrary.simpleMessage("Change"),
    "everydayPercentTools": MessageLookupByLibrary.simpleMessage(
      "Percentage change and margin",
    ),
    "everydayPercentToolsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Percentage change, markup, and profit margin",
    ),
    "everydayPreTaxAmount": MessageLookupByLibrary.simpleMessage(
      "Pre-tax price",
    ),
    "everydayPrice": MessageLookupByLibrary.simpleMessage("Price"),
    "everydayPrincipal": MessageLookupByLibrary.simpleMessage("Loan amount"),
    "everydayProfit": MessageLookupByLibrary.simpleMessage("Profit"),
    "everydayQuickStats": MessageLookupByLibrary.simpleMessage(
      "Quick stats and average",
    ),
    "everydayQuickStatsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Sum, mean, median, min/max, and standard deviation",
    ),
    "everydayRemoveItem": MessageLookupByLibrary.simpleMessage("Remove item"),
    "everydayResultDate": MessageLookupByLibrary.simpleMessage("Result date"),
    "everydaySavesPercent": m6,
    "everydaySellingPrice": MessageLookupByLibrary.simpleMessage(
      "Selling price",
    ),
    "everydaySizeError": MessageLookupByLibrary.simpleMessage(
      "Enter a size greater than zero.",
    ),
    "everydayStartDate": MessageLookupByLibrary.simpleMessage("Start date"),
    "everydayStartingBalance": MessageLookupByLibrary.simpleMessage(
      "Starting amount",
    ),
    "everydayTaxAddMode": MessageLookupByLibrary.simpleMessage("Add tax"),
    "everydayTaxAmount": MessageLookupByLibrary.simpleMessage("Tax amount"),
    "everydayTaxInclusiveMode": MessageLookupByLibrary.simpleMessage(
      "Tax included",
    ),
    "everydayTaxPercent": MessageLookupByLibrary.simpleMessage("Sales tax (%)"),
    "everydayTermYears": MessageLookupByLibrary.simpleMessage("Term (years)"),
    "everydayTimeSaved": m7,
    "everydayTipAmount": MessageLookupByLibrary.simpleMessage("Tip amount"),
    "everydayTipPercent": MessageLookupByLibrary.simpleMessage("Tip (%)"),
    "everydayTipSplitter": MessageLookupByLibrary.simpleMessage(
      "Tip and bill splitter",
    ),
    "everydayTipSplitterSubtitle": MessageLookupByLibrary.simpleMessage(
      "Split bills, add tips, and round up per person",
    ),
    "everydayToValue": MessageLookupByLibrary.simpleMessage("To value"),
    "everydayTools": MessageLookupByLibrary.simpleMessage("Everyday tools"),
    "everydayTotalContributions": MessageLookupByLibrary.simpleMessage(
      "Total contributed",
    ),
    "everydayTotalDays": MessageLookupByLibrary.simpleMessage("Total days"),
    "everydayTotalInterest": MessageLookupByLibrary.simpleMessage(
      "Total interest",
    ),
    "everydayTotalPayment": MessageLookupByLibrary.simpleMessage(
      "Total payment",
    ),
    "everydayTripDistance": MessageLookupByLibrary.simpleMessage(
      "Trip distance",
    ),
    "everydayTripTotalCost": MessageLookupByLibrary.simpleMessage(
      "Total trip cost",
    ),
    "everydayUnitCost": m8,
    "everydayUnitPrice": MessageLookupByLibrary.simpleMessage(
      "Unit price comparison",
    ),
    "everydayUnitPriceSubtitle": MessageLookupByLibrary.simpleMessage(
      "Compare price per kg, L, or item across packs",
    ),
    "everydayWeeksAndDays": MessageLookupByLibrary.simpleMessage(
      "Weeks and days",
    ),
    "everydayWeeksDays": m9,
    "everydayYearsMonths": m10,
    "everydayYouSave": MessageLookupByLibrary.simpleMessage("You save"),
    "followSystemTheme": MessageLookupByLibrary.simpleMessage(
      "Follow system appearance",
    ),
    "followSystemThemeDescription": MessageLookupByLibrary.simpleMessage(
      "Automatically switch between your chosen light and dark themes",
    ),
    "formulaAlternate": MessageLookupByLibrary.simpleMessage("Alternate"),
    "formulaAlternateName": MessageLookupByLibrary.simpleMessage(
      "Alternate scenario name",
    ),
    "formulaBaseline": MessageLookupByLibrary.simpleMessage("Baseline"),
    "formulaBaselineName": MessageLookupByLibrary.simpleMessage(
      "Baseline scenario name",
    ),
    "formulaCopyComparison": MessageLookupByLibrary.simpleMessage(
      "Copy comparison",
    ),
    "formulaCustomize": MessageLookupByLibrary.simpleMessage(
      "Customize labels and scenarios",
    ),
    "formulaDelete": MessageLookupByLibrary.simpleMessage("Delete formula"),
    "formulaDeleteMessage": MessageLookupByLibrary.simpleMessage(
      "Delete this saved formula?",
    ),
    "formulaDifference": MessageLookupByLibrary.simpleMessage(
      "Difference (alternate − baseline)",
    ),
    "formulaDuplicate": MessageLookupByLibrary.simpleMessage(
      "Duplicate formula",
    ),
    "formulaEdit": MessageLookupByLibrary.simpleMessage("Edit formula"),
    "formulaEmpty": MessageLookupByLibrary.simpleMessage(
      "No formulas saved yet.",
    ),
    "formulaExampleBmi": MessageLookupByLibrary.simpleMessage("BMI"),
    "formulaExampleCompound": MessageLookupByLibrary.simpleMessage(
      "Compound interest",
    ),
    "formulaExampleDiscount": MessageLookupByLibrary.simpleMessage(
      "Discounted price",
    ),
    "formulaExampleFuel": MessageLookupByLibrary.simpleMessage(
      "Trip fuel cost",
    ),
    "formulaExampleLoan": MessageLookupByLibrary.simpleMessage(
      "Monthly loan payment",
    ),
    "formulaExampleMargin": MessageLookupByLibrary.simpleMessage(
      "Profit margin (%)",
    ),
    "formulaExampleOrderTotal": MessageLookupByLibrary.simpleMessage(
      "Order total",
    ),
    "formulaExampleTax": MessageLookupByLibrary.simpleMessage("Price with tax"),
    "formulaExamples": MessageLookupByLibrary.simpleMessage("Formula examples"),
    "formulaExpression": MessageLookupByLibrary.simpleMessage("Expression"),
    "formulaExpressionHint": MessageLookupByLibrary.simpleMessage(
      "Example: price * quantity",
    ),
    "formulaInputLabel": MessageLookupByLibrary.simpleMessage("Input label"),
    "formulaInputUnit": MessageLookupByLibrary.simpleMessage("Unit"),
    "formulaInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Enter a valid expression.",
    ),
    "formulaInvalidInput": MessageLookupByLibrary.simpleMessage(
      "Enter a valid number.",
    ),
    "formulaInvalidName": MessageLookupByLibrary.simpleMessage(
      "Enter a formula name.",
    ),
    "formulaLimitReached": MessageLookupByLibrary.simpleMessage(
      "You can save up to 30 formulas.",
    ),
    "formulaMoveDown": MessageLookupByLibrary.simpleMessage("Move down"),
    "formulaMoveUp": MessageLookupByLibrary.simpleMessage("Move up"),
    "formulaName": MessageLookupByLibrary.simpleMessage("Formula name"),
    "formulaNamedDifference": m11,
    "formulaNew": MessageLookupByLibrary.simpleMessage("New formula"),
    "formulaNoResult": MessageLookupByLibrary.simpleMessage("No result"),
    "formulaSave": MessageLookupByLibrary.simpleMessage("Save"),
    "formulaSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Could not save formulas.",
    ),
    "formulaSearch": MessageLookupByLibrary.simpleMessage("Search formulas"),
    "formulaTooManyInputs": MessageLookupByLibrary.simpleMessage(
      "Use at most 12 named inputs.",
    ),
    "graphExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Enter a function of x, such as x^2 − 4.",
    ),
    "graphFindIntersection": MessageLookupByLibrary.simpleMessage(
      "Intersection",
    ),
    "graphFindRoot": MessageLookupByLibrary.simpleMessage("Find root"),
    "graphIntersectionNotFound": MessageLookupByLibrary.simpleMessage(
      "No intersection found in this interval.",
    ),
    "graphIntersectionResult": MessageLookupByLibrary.simpleMessage(
      "Approximate intersection",
    ),
    "graphInvalidRange": MessageLookupByLibrary.simpleMessage(
      "Enter a finite interval with minimum below maximum.",
    ),
    "graphInvalidVariables": MessageLookupByLibrary.simpleMessage(
      "Use x and a previous answer (Ans) as variables.",
    ),
    "graphKeyPoints": MessageLookupByLibrary.simpleMessage("Key points"),
    "graphMaximum": MessageLookupByLibrary.simpleMessage("Maximum"),
    "graphMinimum": MessageLookupByLibrary.simpleMessage("Minimum"),
    "graphNoValues": MessageLookupByLibrary.simpleMessage(
      "The function has no finite values in this interval.",
    ),
    "graphPlot": MessageLookupByLibrary.simpleMessage("Plot"),
    "graphPlotHint": MessageLookupByLibrary.simpleMessage(
      "Tap or drag on the curve to inspect values.",
    ),
    "graphResetView": MessageLookupByLibrary.simpleMessage("Reset view"),
    "graphRootNeedsBracket": MessageLookupByLibrary.simpleMessage(
      "Choose an interval with opposite signs at its ends, or a root at an endpoint.",
    ),
    "graphRootNotFound": MessageLookupByLibrary.simpleMessage(
      "A root could not be verified. Try a smaller interval where the function is continuous.",
    ),
    "graphRootResult": MessageLookupByLibrary.simpleMessage("Approximate root"),
    "graphSecondFunction": MessageLookupByLibrary.simpleMessage(
      "Second function g(x) (optional)",
    ),
    "graphUndefined": MessageLookupByLibrary.simpleMessage("Undefined"),
    "graphValueTable": MessageLookupByLibrary.simpleMessage("Value table"),
    "graphXMax": MessageLookupByLibrary.simpleMessage("Maximum x"),
    "graphXMin": MessageLookupByLibrary.simpleMessage("Minimum x"),
    "graphYIntercept": MessageLookupByLibrary.simpleMessage("y-intercept"),
    "graphZoomIn": MessageLookupByLibrary.simpleMessage("Zoom in"),
    "graphZoomOut": MessageLookupByLibrary.simpleMessage("Zoom out"),
    "hapticFeedback": MessageLookupByLibrary.simpleMessage("Haptic feedback"),
    "hapticFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "Vibrate when using calculator controls",
    ),
    "helpAndShortcuts": MessageLookupByLibrary.simpleMessage(
      "Tips and shortcuts",
    ),
    "helpBasics": MessageLookupByLibrary.simpleMessage("Using the calculator"),
    "helpConverter": MessageLookupByLibrary.simpleMessage(
      "Choose Unit converter in Everyday tools, enter a value, and send the result back to the calculator.",
    ),
    "helpCopy": MessageLookupByLibrary.simpleMessage(
      "Tap the result to copy the number. After pressing =, use the copy button beside the equation to copy the full calculation.",
    ),
    "helpCopyHistory": MessageLookupByLibrary.simpleMessage(
      "Use Copy all history or Copy matching calculations for plain text. Choose Copy as TSV to paste the same entries into spreadsheet columns.",
    ),
    "helpEditOperands": MessageLookupByLibrary.simpleMessage(
      "Tap either number above the main display to correct it. Use the copy button beside a completed equation to copy the calculation.",
    ),
    "helpEverydayTools": MessageLookupByLibrary.simpleMessage(
      "Open Everyday tools from the toolbar to split a bill, compare unit prices, or convert units.",
    ),
    "helpHistory": MessageLookupByLibrary.simpleMessage(
      "History keeps up to 100 calculations. Tap an entry to reuse its result, or choose Edit calculation from its actions menu to recalculate it. Swipe to delete, then tap Undo to restore it.",
    ),
    "helpKeyboard": MessageLookupByLibrary.simpleMessage("Keyboard shortcuts"),
    "helpPaste": MessageLookupByLibrary.simpleMessage(
      "Paste accepts a single finite number, including correctly grouped thousands or scientific notation. Expressions and other text are rejected.",
    ),
    "helpPercent": MessageLookupByLibrary.simpleMessage(
      "Use + or − with % to adjust a value by a percentage. For example, 200 + 10% = 220.",
    ),
    "helpPremiumFormulas": MessageLookupByLibrary.simpleMessage(
      "Open a saved formula to compare inputs. Choose Edit formula to change its expression, input labels or units, or scenario names.",
    ),
    "helpPremiumScientific": MessageLookupByLibrary.simpleMessage(
      "Choose Degrees or Radians in the scientific calculator before using trigonometric functions.",
    ),
    "helpPremiumShortcut": MessageLookupByLibrary.simpleMessage(
      "Tap Premium tools in the calculator toolbar to open any Premium tool.",
    ),
    "helpScientificAdvanced": MessageLookupByLibrary.simpleMessage(
      "Use Ans to reuse your last scientific result, EXP to enter an exponent, and ENG to change the result format. Open Graph to plot a function, view its values, or find a root over an interval.",
    ),
    "helpUndo": MessageLookupByLibrary.simpleMessage(
      "Use Undo to restore recent input. Shake-to-undo and haptic feedback can be changed in Input settings.",
    ),
    "highContrast": MessageLookupByLibrary.simpleMessage("High contrast"),
    "highContrastDescription": MessageLookupByLibrary.simpleMessage(
      "Use stronger contrast for numbers and controls. Your selected theme is kept.",
    ),
    "history": MessageLookupByLibrary.simpleMessage("History"),
    "historyAverage": m12,
    "historyCalculationName": MessageLookupByLibrary.simpleMessage(
      "Calculation name",
    ),
    "historyCopyAsTsv": MessageLookupByLibrary.simpleMessage("Copy as TSV"),
    "historyDeleted": MessageLookupByLibrary.simpleMessage(
      "Calculation deleted",
    ),
    "historyEarlier": MessageLookupByLibrary.simpleMessage("Earlier"),
    "historyEditCalculation": MessageLookupByLibrary.simpleMessage(
      "Edit calculation",
    ),
    "historyEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Completed calculations appear here so you can search, pin, or reuse them.",
    ),
    "historyEntryActions": MessageLookupByLibrary.simpleMessage(
      "Calculation actions",
    ),
    "historyExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Try (2 + 3) × 4 or 200 + 10%.",
    ),
    "historyInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Enter a valid arithmetic expression.",
    ),
    "historyNameCalculation": MessageLookupByLibrary.simpleMessage(
      "Name calculation",
    ),
    "historyNameTooLong": MessageLookupByLibrary.simpleMessage(
      "Use a shorter name.",
    ),
    "historyPinCalculation": MessageLookupByLibrary.simpleMessage(
      "Pin calculation",
    ),
    "historyPinLimit": MessageLookupByLibrary.simpleMessage(
      "You can pin up to 25 calculations.",
    ),
    "historyPinned": MessageLookupByLibrary.simpleMessage("Pinned"),
    "historyPinnedOnly": MessageLookupByLibrary.simpleMessage("Pinned only"),
    "historyRenameCalculation": MessageLookupByLibrary.simpleMessage(
      "Rename calculation",
    ),
    "historyToday": MessageLookupByLibrary.simpleMessage("Today"),
    "historyUnpinCalculation": MessageLookupByLibrary.simpleMessage(
      "Unpin calculation",
    ),
    "historyUseAverage": MessageLookupByLibrary.simpleMessage("Use avg"),
    "historyUseSum": MessageLookupByLibrary.simpleMessage("Use sum"),
    "historyVisibleSum": m13,
    "historyYesterday": MessageLookupByLibrary.simpleMessage("Yesterday"),
    "increasePeople": MessageLookupByLibrary.simpleMessage("Increase people"),
    "inputSettings": MessageLookupByLibrary.simpleMessage("Input settings"),
    "invalidPaste": MessageLookupByLibrary.simpleMessage(
      "Copy a valid number to paste.",
    ),
    "keypadDone": MessageLookupByLibrary.simpleMessage("Done"),
    "keypadNext": MessageLookupByLibrary.simpleMessage("Next"),
    "lightTheme": MessageLookupByLibrary.simpleMessage("Light theme"),
    "linkCopied": m14,
    "memoryAdd": MessageLookupByLibrary.simpleMessage("Add to memory"),
    "memoryBar": MessageLookupByLibrary.simpleMessage("Memory keys"),
    "memoryBarDescription": MessageLookupByLibrary.simpleMessage(
      "Show MC, MR, M+, and M− above the keypad",
    ),
    "memoryClear": MessageLookupByLibrary.simpleMessage("Clear memory"),
    "memoryRecall": MessageLookupByLibrary.simpleMessage("Recall memory"),
    "memoryStore": MessageLookupByLibrary.simpleMessage("Store in memory"),
    "memorySubtract": MessageLookupByLibrary.simpleMessage(
      "Subtract from memory",
    ),
    "multiply": MessageLookupByLibrary.simpleMessage("Multiply"),
    "noCalculationsYet": MessageLookupByLibrary.simpleMessage(
      "No calculations yet",
    ),
    "noHistoryMatches": MessageLookupByLibrary.simpleMessage(
      "No matching calculations",
    ),
    "operandChanged": MessageLookupByLibrary.simpleMessage(
      "The calculation changed. Close this dialog and tap the number again.",
    ),
    "pasteNumber": MessageLookupByLibrary.simpleMessage("Paste number"),
    "pasted": MessageLookupByLibrary.simpleMessage("Number pasted"),
    "percent": MessageLookupByLibrary.simpleMessage("Percent"),
    "premium": MessageLookupByLibrary.simpleMessage("SwiftSum Premium"),
    "premiumActive": MessageLookupByLibrary.simpleMessage("Premium is active."),
    "premiumAdFree": MessageLookupByLibrary.simpleMessage("Ad-free calculator"),
    "premiumBuy": MessageLookupByLibrary.simpleMessage("Buy Premium"),
    "premiumCheckPrice": MessageLookupByLibrary.simpleMessage(
      "Check App Store price",
    ),
    "premiumCheckPriceGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Check Google Play price",
    ),
    "premiumFailed": MessageLookupByLibrary.simpleMessage(
      "The App Store couldn’t complete the request. Try again.",
    ),
    "premiumFailedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Google Play couldn’t complete the request. Try again.",
    ),
    "premiumFormulasDescription": MessageLookupByLibrary.simpleMessage(
      "Save your own formulas and compare two sets of values",
    ),
    "premiumGraphDescription": MessageLookupByLibrary.simpleMessage(
      "Plot one or two functions and find roots and intersections",
    ),
    "premiumNotPurchased": MessageLookupByLibrary.simpleMessage(
      "No Premium purchase was found for this Apple Account.",
    ),
    "premiumNotPurchasedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "No Premium purchase was found for this Google account.",
    ),
    "premiumOffer": MessageLookupByLibrary.simpleMessage(
      "A one-time purchase unlocks every tool below and removes ads.",
    ),
    "premiumOfferToolsOnly": MessageLookupByLibrary.simpleMessage(
      "A one-time purchase unlocks every tool below.",
    ),
    "premiumPending": MessageLookupByLibrary.simpleMessage(
      "The purchase is waiting for approval.",
    ),
    "premiumPreview": MessageLookupByLibrary.simpleMessage("Preview"),
    "premiumPreviewHint": MessageLookupByLibrary.simpleMessage(
      "Tap a tool to preview it.",
    ),
    "premiumProgrammerDescription": MessageLookupByLibrary.simpleMessage(
      "Convert between HEX, DEC, OCT, and BIN, with bitwise operations",
    ),
    "premiumRestore": MessageLookupByLibrary.simpleMessage("Restore purchases"),
    "premiumRestored": MessageLookupByLibrary.simpleMessage(
      "Premium purchase restored.",
    ),
    "premiumScientificDescription": MessageLookupByLibrary.simpleMessage(
      "Trigonometry, logarithms, powers, and fractions, with its own history",
    ),
    "premiumTools": MessageLookupByLibrary.simpleMessage("Premium tools"),
    "premiumUnavailable": MessageLookupByLibrary.simpleMessage(
      "Premium is temporarily unavailable.",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy policy"),
    "programmerBitwise": MessageLookupByLibrary.simpleMessage(
      "Bitwise operation",
    ),
    "programmerInputBase": MessageLookupByLibrary.simpleMessage("Input base"),
    "programmerMode": MessageLookupByLibrary.simpleMessage(
      "Programmer base converter",
    ),
    "programmerSecondValue": MessageLookupByLibrary.simpleMessage(
      "Second integer",
    ),
    "programmerValue": MessageLookupByLibrary.simpleMessage("Integer value"),
    "rateApp": MessageLookupByLibrary.simpleMessage("Rate this app"),
    "redo": MessageLookupByLibrary.simpleMessage("Redo"),
    "repeatEquals": MessageLookupByLibrary.simpleMessage("Repeat equals"),
    "repeatEqualsDescription": MessageLookupByLibrary.simpleMessage(
      "Pressing = again repeats the last operation",
    ),
    "reusableFormulas": MessageLookupByLibrary.simpleMessage(
      "Reusable formulas",
    ),
    "reuseResult": MessageLookupByLibrary.simpleMessage("Use this result"),
    "roundUpPerPerson": MessageLookupByLibrary.simpleMessage(
      "Round up per person",
    ),
    "scientificArgumentSeparator": MessageLookupByLibrary.simpleMessage(
      "Argument separator",
    ),
    "scientificCalculator": MessageLookupByLibrary.simpleMessage(
      "Scientific calculator",
    ),
    "scientificCloseParenthesis": MessageLookupByLibrary.simpleMessage(
      "Close parenthesis",
    ),
    "scientificDegrees": MessageLookupByLibrary.simpleMessage("Degrees"),
    "scientificDivideByZero": MessageLookupByLibrary.simpleMessage(
      "Change the divisor to a nonzero value.",
    ),
    "scientificDomainError": MessageLookupByLibrary.simpleMessage(
      "Check the allowed values for this operation.",
    ),
    "scientificEngineeringNotation": MessageLookupByLibrary.simpleMessage(
      "Engineering notation",
    ),
    "scientificErrorPosition": m15,
    "scientificEvaluate": MessageLookupByLibrary.simpleMessage("Calculate"),
    "scientificExponentEntry": MessageLookupByLibrary.simpleMessage(
      "Scientific exponent",
    ),
    "scientificExpression": MessageLookupByLibrary.simpleMessage("Expression"),
    "scientificExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Use * for multiplication. Try 2 * sin(30) + sqrt(9).",
    ),
    "scientificFactorial": MessageLookupByLibrary.simpleMessage("Factorial"),
    "scientificFraction": MessageLookupByLibrary.simpleMessage("Fraction"),
    "scientificGraph": MessageLookupByLibrary.simpleMessage("Graph"),
    "scientificHideKeyboard": MessageLookupByLibrary.simpleMessage(
      "Hide system keyboard",
    ),
    "scientificHistory": MessageLookupByLibrary.simpleMessage(
      "Scientific history",
    ),
    "scientificInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Enter a valid expression with a finite result.",
    ),
    "scientificMissingParen": MessageLookupByLibrary.simpleMessage(
      "Add a closing parenthesis.",
    ),
    "scientificNoAnswer": MessageLookupByLibrary.simpleMessage(
      "Calculate a result before using Ans.",
    ),
    "scientificOpenParenthesis": MessageLookupByLibrary.simpleMessage(
      "Open parenthesis",
    ),
    "scientificOverflow": MessageLookupByLibrary.simpleMessage(
      "The result is outside the supported range.",
    ),
    "scientificPower": MessageLookupByLibrary.simpleMessage("Power"),
    "scientificPreview": MessageLookupByLibrary.simpleMessage("Preview"),
    "scientificPreviousAnswer": MessageLookupByLibrary.simpleMessage(
      "Previous answer",
    ),
    "scientificRadians": MessageLookupByLibrary.simpleMessage("Radians"),
    "scientificResult": MessageLookupByLibrary.simpleMessage("Result"),
    "scientificShowKeyboard": MessageLookupByLibrary.simpleMessage(
      "Show system keyboard",
    ),
    "scientificSyntaxError": MessageLookupByLibrary.simpleMessage(
      "Check the expression near the cursor.",
    ),
    "scientificTooDeep": MessageLookupByLibrary.simpleMessage(
      "Use fewer nested operations.",
    ),
    "scientificTooLong": MessageLookupByLibrary.simpleMessage(
      "Shorten the expression.",
    ),
    "scientificUnknownFunction": m16,
    "scientificUnknownVariable": m17,
    "searchHistory": MessageLookupByLibrary.simpleMessage("Search history"),
    "sendFeedback": MessageLookupByLibrary.simpleMessage("Send feedback"),
    "sendFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "Report a problem or suggest an improvement by email",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "shakeToUndo": MessageLookupByLibrary.simpleMessage("Shake to undo"),
    "shakeToUndoDescription": MessageLookupByLibrary.simpleMessage(
      "Undo the last input by shaking your phone",
    ),
    "shortcutBackspace": MessageLookupByLibrary.simpleMessage(
      "Delete the last digit",
    ),
    "shortcutClear": MessageLookupByLibrary.simpleMessage("Clear input"),
    "shortcutEquals": MessageLookupByLibrary.simpleMessage("Calculate"),
    "shortcutHistory": MessageLookupByLibrary.simpleMessage("Toggle history"),
    "shortcutNumbers": MessageLookupByLibrary.simpleMessage(
      "Numbers and numeric keypad",
    ),
    "shortcutOperators": MessageLookupByLibrary.simpleMessage(
      "Add, subtract, multiply, divide, percent, and decimal point",
    ),
    "shortcutPaste": MessageLookupByLibrary.simpleMessage("Paste a number"),
    "shortcutRedo": MessageLookupByLibrary.simpleMessage("Redo input"),
    "shortcutTools": MessageLookupByLibrary.simpleMessage(
      "Open everyday tools",
    ),
    "shortcutUndo": MessageLookupByLibrary.simpleMessage("Undo input"),
    "soundEffects": MessageLookupByLibrary.simpleMessage("Key click sound"),
    "soundEffectsDescription": MessageLookupByLibrary.simpleMessage(
      "Play a subtle click when pressing calculator keys",
    ),
    "statsAppendDisplay": m18,
    "statsCount": MessageLookupByLibrary.simpleMessage("Count"),
    "statsEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Enter or paste numbers above to see instant statistics.",
    ),
    "statsInputHint": m19,
    "statsInputLabel": MessageLookupByLibrary.simpleMessage(
      "Numbers (comma, space, or line separated)",
    ),
    "statsInputLabelSemicolon": MessageLookupByLibrary.simpleMessage(
      "Numbers (semicolon, space, or line separated)",
    ),
    "statsMean": MessageLookupByLibrary.simpleMessage("Average (mean)"),
    "statsMedian": MessageLookupByLibrary.simpleMessage("Median"),
    "statsMinMax": MessageLookupByLibrary.simpleMessage("Min / Max"),
    "statsSampleValues": MessageLookupByLibrary.simpleMessage("Sample"),
    "statsStdDev": MessageLookupByLibrary.simpleMessage("Std dev (σ)"),
    "statsSum": MessageLookupByLibrary.simpleMessage("Sum"),
    "subtract": MessageLookupByLibrary.simpleMessage("Subtract"),
    "theme": MessageLookupByLibrary.simpleMessage("Theme"),
    "themeActiveLabel": m20,
    "themeFilterAll": MessageLookupByLibrary.simpleMessage("All"),
    "themeFilterDark": MessageLookupByLibrary.simpleMessage("Dark"),
    "themeFilterLight": MessageLookupByLibrary.simpleMessage("Light"),
    "thousandsSeparator": MessageLookupByLibrary.simpleMessage(
      "Thousands separator",
    ),
    "thousandsSeparatorDescription": m21,
    "undo": MessageLookupByLibrary.simpleMessage("Undo"),
    "unitConverter": MessageLookupByLibrary.simpleMessage("Unit converter"),
    "unitConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "Length, mass, volume, temp, area, speed, data, time, energy & pressure",
    ),
    "useCurrentDisplay": m22,
    "version": MessageLookupByLibrary.simpleMessage("Version"),
  };
}
