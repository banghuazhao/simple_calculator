// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a de locale. All the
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
  String get localeName => 'de';

  static String m0(date) => "Integrierte Kurse vom ${date}";

  static String m1(date) => "Kurse vom ${date}";

  static String m2(item) => "${item} hat das beste Preis-Leistungs-Verhältnis.";

  static String m3(letter) => "Artikel ${letter}";

  static String m4(amount) => "1 Person zahlt ${amount}";

  static String m5(people, amount) => "${people} Personen zahlen ${amount}";

  static String m6(percent, savings, unit) =>
      "Spart ${percent}% (${savings} pro ${unit})";

  static String m7(time) => "Spart ${time}";

  static String m8(price, unit) => "${price} pro ${unit}";

  static String m9(weeks, days) =>
      "${Intl.plural(weeks, one: '1 Woche', other: '${weeks} Wochen')} ${Intl.plural(days, one: '1 Tag', other: '${days} Tage')}";

  static String m10(years, months) => "${years} J. ${months} Mon.";

  static String m11(alternate, baseline) =>
      "Differenz (${alternate} − ${baseline})";

  static String m12(average) => "Ø: ${average}";

  static String m13(count, total) => "Summe (${count}): ${total}";

  static String m14(address) =>
      "Konnte hier nicht geöffnet werden. ${address} wurde kopiert";

  static String m15(message, position) => "${message} (Zeichen ${position})";

  static String m16(name) => "Die Funktion ${name} ist unbekannt.";

  static String m17(name) => "Ersetze ${name} durch eine Zahl oder Ans.";

  static String m18(value) => "Anzeige hinzufügen (${value})";

  static String m19(example) => "z. B. ${example}";

  static String m20(name) => "Aktiv: ${name}";

  static String m21(example) =>
      "Ziffern großer Zahlen gruppieren, z. B. ${example}";

  static String m22(value) => "Anzeige nutzen (${value})";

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
      "Wie ändert man das Level?",
    ),
    "How_to_change_level_explain": MessageLookupByLibrary.simpleMessage(
      "Du kannst das Level vor dem Spielstart oder nach dem Zurücksetzen mit den Links-/Rechts-Tasten ändern.",
    ),
    "Image_Guru": MessageLookupByLibrary.simpleMessage("Image Guru"),
    "Instant_Face": MessageLookupByLibrary.simpleMessage("Instant Face"),
    "Minesweeper_Go": MessageLookupByLibrary.simpleMessage("Minesweeper Go"),
    "More": MessageLookupByLibrary.simpleMessage("Mehr"),
    "MoreApps": MessageLookupByLibrary.simpleMessage("Weitere Apps"),
    "Onlynote": MessageLookupByLibrary.simpleMessage("Onlynote"),
    "Relaxing_Up": MessageLookupByLibrary.simpleMessage("Relaxing Up"),
    "Saving_Ambulance": MessageLookupByLibrary.simpleMessage(
      "Saving Ambulance",
    ),
    "Shows": MessageLookupByLibrary.simpleMessage("Shows"),
    "Simple_Calculator": MessageLookupByLibrary.simpleMessage(
      "Einfacher Rechner",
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
    "aboutAndSupport": MessageLookupByLibrary.simpleMessage("Hilfe und Info"),
    "adPrivacyOptions": MessageLookupByLibrary.simpleMessage(
      "Werbung und Datenschutz",
    ),
    "adPrivacyUnavailable": MessageLookupByLibrary.simpleMessage(
      "Die Datenschutzoptionen konnten nicht geöffnet werden. Prüfe deine Verbindung und versuche es erneut.",
    ),
    "add": MessageLookupByLibrary.simpleMessage("Addieren"),
    "allClear": MessageLookupByLibrary.simpleMessage("Alles löschen"),
    "alwaysOnTop": MessageLookupByLibrary.simpleMessage(
      "Fenster im Vordergrund halten",
    ),
    "alwaysOnTopDescription": MessageLookupByLibrary.simpleMessage(
      "SwiftSum unter macOS über anderen Fenstern anzeigen",
    ),
    "background_music": MessageLookupByLibrary.simpleMessage(
      "Hintergrundmusik",
    ),
    "backspace": MessageLookupByLibrary.simpleMessage("Rücktaste"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Sichern & Wiederherstellen",
    ),
    "backupCopied": MessageLookupByLibrary.simpleMessage(
      "Backup-JSON in die Zwischenablage kopiert.",
    ),
    "backupExport": MessageLookupByLibrary.simpleMessage("Backup exportieren"),
    "backupExportDescription": MessageLookupByLibrary.simpleMessage(
      "Verlauf, Formeln, Designs und Einstellungen als JSON kopieren",
    ),
    "backupImport": MessageLookupByLibrary.simpleMessage("Backup importieren"),
    "backupImportAction": MessageLookupByLibrary.simpleMessage(
      "Wiederherstellen",
    ),
    "backupImportDescription": MessageLookupByLibrary.simpleMessage(
      "Gespeicherte Daten aus einem JSON-Backup wiederherstellen",
    ),
    "backupImportFailed": MessageLookupByLibrary.simpleMessage(
      "Ungültiges Backup-JSON. Es wurde nichts geändert.",
    ),
    "backupImportSuccess": MessageLookupByLibrary.simpleMessage(
      "Backup wiederhergestellt.",
    ),
    "backupPasteHint": MessageLookupByLibrary.simpleMessage(
      "SwiftSum JSON-Backup einfügen",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Abbrechen"),
    "changeSign": MessageLookupByLibrary.simpleMessage("Vorzeichen wechseln"),
    "clear": MessageLookupByLibrary.simpleMessage("Löschen"),
    "clearAllHistory": MessageLookupByLibrary.simpleMessage("Alle löschen"),
    "clearEntry": MessageLookupByLibrary.simpleMessage("Eingabe löschen"),
    "clearHistoryMessage": MessageLookupByLibrary.simpleMessage(
      "Dadurch werden alle gespeicherten Berechnungen entfernt.",
    ),
    "clearHistoryTitle": MessageLookupByLibrary.simpleMessage(
      "Verlauf löschen?",
    ),
    "clearInput": MessageLookupByLibrary.simpleMessage("Eingabe löschen"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Suche löschen"),
    "clipboardUnavailable": MessageLookupByLibrary.simpleMessage(
      "Zwischenablage nicht verfügbar. Bitte erneut versuchen.",
    ),
    "commaDecimal": MessageLookupByLibrary.simpleMessage(
      "Komma als Dezimaltrennzeichen",
    ),
    "commaDecimalDescription": MessageLookupByLibrary.simpleMessage(
      "Komma für Dezimalstellen verwenden, z. B. 1.234,56",
    ),
    "converterAcre": MessageLookupByLibrary.simpleMessage("Acres"),
    "converterAllUnits": MessageLookupByLibrary.simpleMessage(
      "Alle Umrechnungen",
    ),
    "converterAmount": MessageLookupByLibrary.simpleMessage("Wert"),
    "converterArea": MessageLookupByLibrary.simpleMessage("Fläche"),
    "converterAtmosphere": MessageLookupByLibrary.simpleMessage("Atmosphären"),
    "converterBar": MessageLookupByLibrary.simpleMessage("Bar"),
    "converterBtu": MessageLookupByLibrary.simpleMessage("BTU"),
    "converterByte": MessageLookupByLibrary.simpleMessage("Bytes"),
    "converterCalorie": MessageLookupByLibrary.simpleMessage("Kalorien"),
    "converterCelsius": MessageLookupByLibrary.simpleMessage("Celsius"),
    "converterCentimeter": MessageLookupByLibrary.simpleMessage("Zentimeter"),
    "converterData": MessageLookupByLibrary.simpleMessage("Daten"),
    "converterDay": MessageLookupByLibrary.simpleMessage("Tage"),
    "converterEnergy": MessageLookupByLibrary.simpleMessage("Energie"),
    "converterFahrenheit": MessageLookupByLibrary.simpleMessage("Fahrenheit"),
    "converterFoot": MessageLookupByLibrary.simpleMessage("Fuß"),
    "converterFrom": MessageLookupByLibrary.simpleMessage("Von"),
    "converterGigabyte": MessageLookupByLibrary.simpleMessage("Gigabytes"),
    "converterGram": MessageLookupByLibrary.simpleMessage("Gramm"),
    "converterHectare": MessageLookupByLibrary.simpleMessage("Hektar"),
    "converterHour": MessageLookupByLibrary.simpleMessage("Stunden"),
    "converterInch": MessageLookupByLibrary.simpleMessage("Zoll"),
    "converterJoule": MessageLookupByLibrary.simpleMessage("Joule"),
    "converterKelvin": MessageLookupByLibrary.simpleMessage("Kelvin"),
    "converterKilobyte": MessageLookupByLibrary.simpleMessage("Kilobytes"),
    "converterKilocalorie": MessageLookupByLibrary.simpleMessage(
      "Kilokalorien",
    ),
    "converterKilogram": MessageLookupByLibrary.simpleMessage("Kilogramm"),
    "converterKilojoule": MessageLookupByLibrary.simpleMessage("Kilojoule"),
    "converterKilometer": MessageLookupByLibrary.simpleMessage("Kilometer"),
    "converterKilopascal": MessageLookupByLibrary.simpleMessage("Kilopascal"),
    "converterKilowattHour": MessageLookupByLibrary.simpleMessage(
      "Kilowattstunden",
    ),
    "converterKmPerHour": MessageLookupByLibrary.simpleMessage(
      "Kilometer pro Stunde",
    ),
    "converterKnot": MessageLookupByLibrary.simpleMessage("Knoten"),
    "converterLength": MessageLookupByLibrary.simpleMessage("Länge"),
    "converterLiter": MessageLookupByLibrary.simpleMessage("Liter"),
    "converterMass": MessageLookupByLibrary.simpleMessage("Masse"),
    "converterMegabyte": MessageLookupByLibrary.simpleMessage("Megabytes"),
    "converterMeter": MessageLookupByLibrary.simpleMessage("Meter"),
    "converterMetersPerSecond": MessageLookupByLibrary.simpleMessage(
      "Meter pro Sekunde",
    ),
    "converterMile": MessageLookupByLibrary.simpleMessage("Meilen"),
    "converterMilesPerHour": MessageLookupByLibrary.simpleMessage(
      "Meilen pro Stunde",
    ),
    "converterMilligram": MessageLookupByLibrary.simpleMessage("Milligramm"),
    "converterMilliliter": MessageLookupByLibrary.simpleMessage("Milliliter"),
    "converterMillimeter": MessageLookupByLibrary.simpleMessage("Millimeter"),
    "converterMinute": MessageLookupByLibrary.simpleMessage("Minuten"),
    "converterMmHg": MessageLookupByLibrary.simpleMessage(
      "Millimeter-Quecksilbersäule",
    ),
    "converterOunce": MessageLookupByLibrary.simpleMessage("Unzen"),
    "converterPinPair": MessageLookupByLibrary.simpleMessage(
      "Einheitenpaar anheften",
    ),
    "converterPinnedPairs": MessageLookupByLibrary.simpleMessage(
      "Schnellauswahl",
    ),
    "converterPound": MessageLookupByLibrary.simpleMessage("Pfund"),
    "converterPressure": MessageLookupByLibrary.simpleMessage("Druck"),
    "converterPsi": MessageLookupByLibrary.simpleMessage("PSI"),
    "converterSecond": MessageLookupByLibrary.simpleMessage("Sekunden"),
    "converterSpeed": MessageLookupByLibrary.simpleMessage("Geschwindigkeit"),
    "converterSquareCentimeter": MessageLookupByLibrary.simpleMessage(
      "Quadratzentimeter",
    ),
    "converterSquareFoot": MessageLookupByLibrary.simpleMessage("Quadratfuß"),
    "converterSquareInch": MessageLookupByLibrary.simpleMessage("Quadratzoll"),
    "converterSquareKilometer": MessageLookupByLibrary.simpleMessage(
      "Quadratkilometer",
    ),
    "converterSquareMeter": MessageLookupByLibrary.simpleMessage(
      "Quadratmeter",
    ),
    "converterSquareMile": MessageLookupByLibrary.simpleMessage(
      "Quadratmeilen",
    ),
    "converterSwap": MessageLookupByLibrary.simpleMessage("Einheiten tauschen"),
    "converterTablespoon": MessageLookupByLibrary.simpleMessage("Esslöffel"),
    "converterTeaspoon": MessageLookupByLibrary.simpleMessage("Teelöffel"),
    "converterTemperature": MessageLookupByLibrary.simpleMessage("Temperatur"),
    "converterTerabyte": MessageLookupByLibrary.simpleMessage("Terabytes"),
    "converterTime": MessageLookupByLibrary.simpleMessage("Zeit"),
    "converterTo": MessageLookupByLibrary.simpleMessage("Nach"),
    "converterTonne": MessageLookupByLibrary.simpleMessage("Tonnen"),
    "converterUkFluidOunce": MessageLookupByLibrary.simpleMessage(
      "Imperiale Flüssigunzen",
    ),
    "converterUkGallon": MessageLookupByLibrary.simpleMessage(
      "Imperiale Gallonen",
    ),
    "converterUnpinPair": MessageLookupByLibrary.simpleMessage(
      "Einheitenpaar lösen",
    ),
    "converterUsCup": MessageLookupByLibrary.simpleMessage("US-Tassen"),
    "converterUsFluidOunce": MessageLookupByLibrary.simpleMessage(
      "US-Flüssigunzen",
    ),
    "converterUsGallon": MessageLookupByLibrary.simpleMessage("US-Gallonen"),
    "converterVolume": MessageLookupByLibrary.simpleMessage("Volumen"),
    "converterWattHour": MessageLookupByLibrary.simpleMessage("Wattstunden"),
    "converterWeek": MessageLookupByLibrary.simpleMessage("Wochen"),
    "converterYard": MessageLookupByLibrary.simpleMessage("Yards"),
    "copied": MessageLookupByLibrary.simpleMessage("Kopiert"),
    "copyAllHistory": MessageLookupByLibrary.simpleMessage(
      "Gesamten Verlauf kopieren",
    ),
    "copyCalculation": MessageLookupByLibrary.simpleMessage(
      "Berechnung kopieren",
    ),
    "copyMatchingHistory": MessageLookupByLibrary.simpleMessage(
      "Passende Berechnungen kopieren",
    ),
    "copyResult": MessageLookupByLibrary.simpleMessage("Ergebnis kopieren"),
    "copySummary": MessageLookupByLibrary.simpleMessage(
      "Zusammenfassung kopieren",
    ),
    "currencyConverter": MessageLookupByLibrary.simpleMessage(
      "Währungsrechner",
    ),
    "currencyConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "20 Währungen mit täglichen Kursen, auch offline",
    ),
    "currencyCustomRate": MessageLookupByLibrary.simpleMessage("Eigener Kurs"),
    "currencyCustomRateActive": MessageLookupByLibrary.simpleMessage(
      "Eigener Kurs aktiv",
    ),
    "currencyOfflineRates": m0,
    "currencyPinPair": MessageLookupByLibrary.simpleMessage(
      "Währungspaar anheften",
    ),
    "currencyPopularConversions": MessageLookupByLibrary.simpleMessage(
      "Weitere Währungen",
    ),
    "currencyRate": MessageLookupByLibrary.simpleMessage("Wechselkurs"),
    "currencyRefreshFailed": MessageLookupByLibrary.simpleMessage(
      "Kurse konnten nicht aktualisiert werden. Gespeicherte Kurse werden genutzt.",
    ),
    "currencyRefreshRates": MessageLookupByLibrary.simpleMessage(
      "Kurse aktualisieren",
    ),
    "currencyRefreshSuccess": MessageLookupByLibrary.simpleMessage(
      "Wechselkurse aktualisiert.",
    ),
    "currencyResetRate": MessageLookupByLibrary.simpleMessage(
      "Kurs zurücksetzen",
    ),
    "currencyUnpinPair": MessageLookupByLibrary.simpleMessage(
      "Währungspaar lösen",
    ),
    "currencyUpdatedAt": m1,
    "customTheme": MessageLookupByLibrary.simpleMessage("Eigenes Design"),
    "customThemeApply": MessageLookupByLibrary.simpleMessage(
      "Eigenes Design anwenden",
    ),
    "customThemeBackground": MessageLookupByLibrary.simpleMessage(
      "Hintergrund",
    ),
    "customThemeContrastGood": MessageLookupByLibrary.simpleMessage(
      "Kontrastprüfung: WCAG AA bestanden",
    ),
    "customThemeDescription": MessageLookupByLibrary.simpleMessage(
      "Eigene Farbpalette mit Live-Kontrastprüfung erstellen",
    ),
    "customThemeFunctionKeys": MessageLookupByLibrary.simpleMessage(
      "Funktionstasten",
    ),
    "customThemeNumberKeys": MessageLookupByLibrary.simpleMessage(
      "Zifferntasten",
    ),
    "customThemeOperatorKeys": MessageLookupByLibrary.simpleMessage(
      "Operatortasten",
    ),
    "darkTheme": MessageLookupByLibrary.simpleMessage("Dunkles Design"),
    "decimalPoint": MessageLookupByLibrary.simpleMessage("Dezimaltrennzeichen"),
    "decreasePeople": MessageLookupByLibrary.simpleMessage(
      "Personen verringern",
    ),
    "deleteCalculation": MessageLookupByLibrary.simpleMessage(
      "Berechnung löschen",
    ),
    "divide": MessageLookupByLibrary.simpleMessage("Dividieren"),
    "editFirstOperand": MessageLookupByLibrary.simpleMessage(
      "Erste Zahl bearbeiten",
    ),
    "editSecondOperand": MessageLookupByLibrary.simpleMessage(
      "Zweite Zahl bearbeiten",
    ),
    "equals": MessageLookupByLibrary.simpleMessage("Gleich"),
    "error": MessageLookupByLibrary.simpleMessage("Fehler"),
    "everydayAbsoluteChange": MessageLookupByLibrary.simpleMessage("Änderung"),
    "everydayAddItem": MessageLookupByLibrary.simpleMessage(
      "Artikel hinzufügen",
    ),
    "everydayAnnualRate": MessageLookupByLibrary.simpleMessage(
      "Jahreszinssatz (%)",
    ),
    "everydayBestValue": m2,
    "everydayBill": MessageLookupByLibrary.simpleMessage("Rechnungsbetrag"),
    "everydayBillTotal": MessageLookupByLibrary.simpleMessage(
      "Gesamt mit Trinkgeld",
    ),
    "everydayBusinessDays": MessageLookupByLibrary.simpleMessage(
      "Werktage (Mo–Fr)",
    ),
    "everydayCategoryConverters": MessageLookupByLibrary.simpleMessage(
      "Umrechnung, Reise & Daten",
    ),
    "everydayCategoryFinance": MessageLookupByLibrary.simpleMessage(
      "Finanzen & Geschäft",
    ),
    "everydayCategoryShopping": MessageLookupByLibrary.simpleMessage(
      "Einkaufen & Gastronomie",
    ),
    "everydayCompoundMonthly": MessageLookupByLibrary.simpleMessage(
      "Monatlich",
    ),
    "everydayCompoundQuarterly": MessageLookupByLibrary.simpleMessage(
      "Vierteljährlich",
    ),
    "everydayCompoundTab": MessageLookupByLibrary.simpleMessage("Zinseszins"),
    "everydayCompoundYearly": MessageLookupByLibrary.simpleMessage("Jährlich"),
    "everydayCompoundingFrequency": MessageLookupByLibrary.simpleMessage(
      "Zinsintervall",
    ),
    "everydayCost": MessageLookupByLibrary.simpleMessage("Kosten"),
    "everydayCostPerPerson": MessageLookupByLibrary.simpleMessage(
      "Kosten pro Person",
    ),
    "everydayCount": MessageLookupByLibrary.simpleMessage("Anzahl"),
    "everydayCountError": MessageLookupByLibrary.simpleMessage(
      "Gib eine positive ganze Zahl ein.",
    ),
    "everydayCurrentCalculatorValue": MessageLookupByLibrary.simpleMessage(
      "Aktueller Rechnerwert",
    ),
    "everydayDateAddTab": MessageLookupByLibrary.simpleMessage(
      "Addieren oder subtrahieren",
    ),
    "everydayDateCalculator": MessageLookupByLibrary.simpleMessage(
      "Datumsrechner",
    ),
    "everydayDateCalculatorSubtitle": MessageLookupByLibrary.simpleMessage(
      "Tage und Werktage zwischen Daten oder Tage addieren",
    ),
    "everydayDateDifferenceTab": MessageLookupByLibrary.simpleMessage(
      "Zwischen Daten",
    ),
    "everydayDaysOffset": MessageLookupByLibrary.simpleMessage(
      "Tage (negativ zum Subtrahieren)",
    ),
    "everydayDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "Rabatt (%)",
    ),
    "everydayDiscountTax": MessageLookupByLibrary.simpleMessage(
      "Rabatt & Steuer",
    ),
    "everydayDiscountTaxSubtitle": MessageLookupByLibrary.simpleMessage(
      "Mehrfachrabatte sowie Steuer aufschlagen oder herausrechnen",
    ),
    "everydayEach": MessageLookupByLibrary.simpleMessage("Stück"),
    "everydayEndDate": MessageLookupByLibrary.simpleMessage("Enddatum"),
    "everydayEqualPrice": MessageLookupByLibrary.simpleMessage(
      "Beide Artikel haben denselben Grundpreis.",
    ),
    "everydayExtraDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "Zusatzrabatt (%)",
    ),
    "everydayExtraMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "Monatliche Sondertilgung",
    ),
    "everydayFinalBalance": MessageLookupByLibrary.simpleMessage("Endkapital"),
    "everydayFinalPrice": MessageLookupByLibrary.simpleMessage("Endpreis"),
    "everydayFromValue": MessageLookupByLibrary.simpleMessage("Ausgangswert"),
    "everydayFuelEfficiency": MessageLookupByLibrary.simpleMessage("Verbrauch"),
    "everydayFuelNeeded": MessageLookupByLibrary.simpleMessage(
      "Benötigter Kraftstoff",
    ),
    "everydayFuelPrice": MessageLookupByLibrary.simpleMessage(
      "Kraftstoffpreis",
    ),
    "everydayFuelTrip": MessageLookupByLibrary.simpleMessage(
      "Sprit- und Fahrtkosten",
    ),
    "everydayFuelTripSubtitle": MessageLookupByLibrary.simpleMessage(
      "Kraftstoffbedarf, Gesamtkosten und Anteil pro Mitfahrer",
    ),
    "everydayInterestEarned": MessageLookupByLibrary.simpleMessage(
      "Zinsertrag",
    ),
    "everydayInterestSaved": MessageLookupByLibrary.simpleMessage(
      "Gesparte Zinsen",
    ),
    "everydayItemA": MessageLookupByLibrary.simpleMessage("Artikel A"),
    "everydayItemACheaper": MessageLookupByLibrary.simpleMessage(
      "Artikel A ist pro Einheit günstiger.",
    ),
    "everydayItemB": MessageLookupByLibrary.simpleMessage("Artikel B"),
    "everydayItemBCheaper": MessageLookupByLibrary.simpleMessage(
      "Artikel B ist pro Einheit günstiger.",
    ),
    "everydayItemLabel": m3,
    "everydayLoanCompound": MessageLookupByLibrary.simpleMessage(
      "Kredit & Zinsen",
    ),
    "everydayLoanCompoundSubtitle": MessageLookupByLibrary.simpleMessage(
      "Monatsraten, Sondertilgungs-Ersparnis und Zinseszins",
    ),
    "everydayLoanTab": MessageLookupByLibrary.simpleMessage("Kredit"),
    "everydayMargin": MessageLookupByLibrary.simpleMessage("Gewinnmarge"),
    "everydayMarginTab": MessageLookupByLibrary.simpleMessage("Marge"),
    "everydayMarkup": MessageLookupByLibrary.simpleMessage("Aufschlag"),
    "everydayMoneyError": MessageLookupByLibrary.simpleMessage(
      "Gib einen nicht-negativen Betrag mit bis zu zwei Nachkommastellen ein.",
    ),
    "everydayMonthlyContribution": MessageLookupByLibrary.simpleMessage(
      "Monatliche Sparrate",
    ),
    "everydayMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "Monatliche Rate",
    ),
    "everydayNonnegativeError": MessageLookupByLibrary.simpleMessage(
      "Gib eine nicht-negative Zahl ein.",
    ),
    "everydayOnePersonPays": m4,
    "everydayOriginalPrice": MessageLookupByLibrary.simpleMessage(
      "Originalpreis",
    ),
    "everydayPackCount": MessageLookupByLibrary.simpleMessage("Packungsanzahl"),
    "everydayPackageSize": MessageLookupByLibrary.simpleMessage(
      "Packungsgröße",
    ),
    "everydayPassengers": MessageLookupByLibrary.simpleMessage("Mitfahrer"),
    "everydayPayoffTime": MessageLookupByLibrary.simpleMessage("Tilgungsdauer"),
    "everydayPeople": MessageLookupByLibrary.simpleMessage("Anzahl Personen"),
    "everydayPeoplePay": m5,
    "everydayPerPerson": MessageLookupByLibrary.simpleMessage("Pro Person"),
    "everydayPercentChange": MessageLookupByLibrary.simpleMessage(
      "Prozentuale Änderung",
    ),
    "everydayPercentChangeTab": MessageLookupByLibrary.simpleMessage(
      "Änderung",
    ),
    "everydayPercentTools": MessageLookupByLibrary.simpleMessage(
      "Prozentänderung & Marge",
    ),
    "everydayPercentToolsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Prozentuale Änderung, Aufschlag und Gewinnmarge",
    ),
    "everydayPreTaxAmount": MessageLookupByLibrary.simpleMessage("Nettopreis"),
    "everydayPrice": MessageLookupByLibrary.simpleMessage("Preis"),
    "everydayPrincipal": MessageLookupByLibrary.simpleMessage("Kreditbetrag"),
    "everydayProfit": MessageLookupByLibrary.simpleMessage("Gewinn"),
    "everydayQuickStats": MessageLookupByLibrary.simpleMessage(
      "Schnellstatistik & Durchschnitt",
    ),
    "everydayQuickStatsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Summe, Mittelwert, Median, Min/Max und Standardabweichung",
    ),
    "everydayRemoveItem": MessageLookupByLibrary.simpleMessage(
      "Artikel entfernen",
    ),
    "everydayResultDate": MessageLookupByLibrary.simpleMessage("Ergebnisdatum"),
    "everydaySavesPercent": m6,
    "everydaySellingPrice": MessageLookupByLibrary.simpleMessage(
      "Verkaufspreis",
    ),
    "everydaySizeError": MessageLookupByLibrary.simpleMessage(
      "Gib einen Wert größer als null ein.",
    ),
    "everydayStartDate": MessageLookupByLibrary.simpleMessage("Startdatum"),
    "everydayStartingBalance": MessageLookupByLibrary.simpleMessage(
      "Anfangskapital",
    ),
    "everydayTaxAddMode": MessageLookupByLibrary.simpleMessage(
      "Steuer addieren",
    ),
    "everydayTaxAmount": MessageLookupByLibrary.simpleMessage("Steuerbetrag"),
    "everydayTaxInclusiveMode": MessageLookupByLibrary.simpleMessage(
      "Inkl. Steuer",
    ),
    "everydayTaxPercent": MessageLookupByLibrary.simpleMessage("Steuer (%)"),
    "everydayTermYears": MessageLookupByLibrary.simpleMessage(
      "Laufzeit (Jahre)",
    ),
    "everydayTimeSaved": m7,
    "everydayTipAmount": MessageLookupByLibrary.simpleMessage(
      "Trinkgeldbetrag",
    ),
    "everydayTipPercent": MessageLookupByLibrary.simpleMessage("Trinkgeld (%)"),
    "everydayTipSplitter": MessageLookupByLibrary.simpleMessage(
      "Trinkgeld & Rechnung teilen",
    ),
    "everydayTipSplitterSubtitle": MessageLookupByLibrary.simpleMessage(
      "Rechnung teilen, Trinkgeld berechnen und pro Person aufrunden",
    ),
    "everydayToValue": MessageLookupByLibrary.simpleMessage("Zielwert"),
    "everydayTools": MessageLookupByLibrary.simpleMessage("Alltagswerkzeuge"),
    "everydayTotalContributions": MessageLookupByLibrary.simpleMessage(
      "Einzahlungen gesamt",
    ),
    "everydayTotalDays": MessageLookupByLibrary.simpleMessage("Gesamttage"),
    "everydayTotalInterest": MessageLookupByLibrary.simpleMessage(
      "Gesamtzinsen",
    ),
    "everydayTotalPayment": MessageLookupByLibrary.simpleMessage(
      "Gesamtzahlung",
    ),
    "everydayTripDistance": MessageLookupByLibrary.simpleMessage("Strecke"),
    "everydayTripTotalCost": MessageLookupByLibrary.simpleMessage(
      "Gesamte Fahrtkosten",
    ),
    "everydayUnitCost": m8,
    "everydayUnitPrice": MessageLookupByLibrary.simpleMessage(
      "Grundpreisvergleich",
    ),
    "everydayUnitPriceSubtitle": MessageLookupByLibrary.simpleMessage(
      "Preis pro kg, L oder Stück über Packungen vergleichen",
    ),
    "everydayWeeksAndDays": MessageLookupByLibrary.simpleMessage(
      "Wochen und Tage",
    ),
    "everydayWeeksDays": m9,
    "everydayYearsMonths": m10,
    "everydayYouSave": MessageLookupByLibrary.simpleMessage("Du sparst"),
    "followSystemTheme": MessageLookupByLibrary.simpleMessage(
      "Systemerscheinungsbild folgen",
    ),
    "followSystemThemeDescription": MessageLookupByLibrary.simpleMessage(
      "Automatisch zwischen gewähltem hellem und dunklem Design wechseln",
    ),
    "formulaAlternate": MessageLookupByLibrary.simpleMessage("Alternative"),
    "formulaAlternateName": MessageLookupByLibrary.simpleMessage(
      "Name des Alternativszenarios",
    ),
    "formulaBaseline": MessageLookupByLibrary.simpleMessage("Basis"),
    "formulaBaselineName": MessageLookupByLibrary.simpleMessage(
      "Name des Basisszenarios",
    ),
    "formulaCopyComparison": MessageLookupByLibrary.simpleMessage(
      "Vergleich kopieren",
    ),
    "formulaCustomize": MessageLookupByLibrary.simpleMessage(
      "Beschriftungen & Szenarien anpassen",
    ),
    "formulaDelete": MessageLookupByLibrary.simpleMessage("Formel löschen"),
    "formulaDeleteMessage": MessageLookupByLibrary.simpleMessage(
      "Diese gespeicherte Formel löschen?",
    ),
    "formulaDifference": MessageLookupByLibrary.simpleMessage(
      "Differenz (Alternative − Basis)",
    ),
    "formulaDuplicate": MessageLookupByLibrary.simpleMessage(
      "Formel duplizieren",
    ),
    "formulaEdit": MessageLookupByLibrary.simpleMessage("Formel bearbeiten"),
    "formulaEmpty": MessageLookupByLibrary.simpleMessage(
      "Noch keine Formeln gespeichert.",
    ),
    "formulaExampleBmi": MessageLookupByLibrary.simpleMessage("BMI"),
    "formulaExampleCompound": MessageLookupByLibrary.simpleMessage(
      "Zinseszins",
    ),
    "formulaExampleDiscount": MessageLookupByLibrary.simpleMessage(
      "Rabattierter Preis",
    ),
    "formulaExampleFuel": MessageLookupByLibrary.simpleMessage("Spritkosten"),
    "formulaExampleLoan": MessageLookupByLibrary.simpleMessage(
      "Monatliche Kreditrate",
    ),
    "formulaExampleMargin": MessageLookupByLibrary.simpleMessage(
      "Gewinnmarge (%)",
    ),
    "formulaExampleOrderTotal": MessageLookupByLibrary.simpleMessage(
      "Bestellsumme",
    ),
    "formulaExampleTax": MessageLookupByLibrary.simpleMessage(
      "Preis mit Steuer",
    ),
    "formulaExamples": MessageLookupByLibrary.simpleMessage("Formelbeispiele"),
    "formulaExpression": MessageLookupByLibrary.simpleMessage("Ausdruck"),
    "formulaExpressionHint": MessageLookupByLibrary.simpleMessage(
      "Beispiel: preis * menge",
    ),
    "formulaInputLabel": MessageLookupByLibrary.simpleMessage(
      "Eingabebeschriftung",
    ),
    "formulaInputUnit": MessageLookupByLibrary.simpleMessage("Einheit"),
    "formulaInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Gib einen gültigen Ausdruck ein.",
    ),
    "formulaInvalidInput": MessageLookupByLibrary.simpleMessage(
      "Gib eine gültige Zahl ein.",
    ),
    "formulaInvalidName": MessageLookupByLibrary.simpleMessage(
      "Gib einen Formelnamen ein.",
    ),
    "formulaLimitReached": MessageLookupByLibrary.simpleMessage(
      "Du kannst bis zu 30 Formeln speichern.",
    ),
    "formulaMoveDown": MessageLookupByLibrary.simpleMessage("Nach unten"),
    "formulaMoveUp": MessageLookupByLibrary.simpleMessage("Nach oben"),
    "formulaName": MessageLookupByLibrary.simpleMessage("Formelname"),
    "formulaNamedDifference": m11,
    "formulaNew": MessageLookupByLibrary.simpleMessage("Neue Formel"),
    "formulaNoResult": MessageLookupByLibrary.simpleMessage("Kein Ergebnis"),
    "formulaSave": MessageLookupByLibrary.simpleMessage("Speichern"),
    "formulaSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Formeln konnten nicht gespeichert werden.",
    ),
    "formulaSearch": MessageLookupByLibrary.simpleMessage(
      "Formeln durchsuchen",
    ),
    "formulaTooManyInputs": MessageLookupByLibrary.simpleMessage(
      "Verwende höchstens 12 benannte Eingaben.",
    ),
    "graphExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Gib eine Funktion von x ein, z. B. x^2 − 4.",
    ),
    "graphFindIntersection": MessageLookupByLibrary.simpleMessage(
      "Schnittpunkt",
    ),
    "graphFindRoot": MessageLookupByLibrary.simpleMessage("Nullstelle finden"),
    "graphIntersectionNotFound": MessageLookupByLibrary.simpleMessage(
      "Kein Schnittpunkt in diesem Intervall gefunden.",
    ),
    "graphIntersectionResult": MessageLookupByLibrary.simpleMessage(
      "Ungefährer Schnittpunkt",
    ),
    "graphInvalidRange": MessageLookupByLibrary.simpleMessage(
      "Gib ein endliches Intervall ein, bei dem Minimum kleiner als Maximum ist.",
    ),
    "graphInvalidVariables": MessageLookupByLibrary.simpleMessage(
      "Verwende x und das vorherige Ergebnis (Ans) als Variablen.",
    ),
    "graphKeyPoints": MessageLookupByLibrary.simpleMessage("Schlüsselpunkte"),
    "graphMaximum": MessageLookupByLibrary.simpleMessage("Maximum"),
    "graphMinimum": MessageLookupByLibrary.simpleMessage("Minimum"),
    "graphNoValues": MessageLookupByLibrary.simpleMessage(
      "Die Funktion hat in diesem Intervall keine endlichen Werte.",
    ),
    "graphPlot": MessageLookupByLibrary.simpleMessage("Zeichnen"),
    "graphPlotHint": MessageLookupByLibrary.simpleMessage(
      "Tippe oder ziehe auf der Kurve, um Werte abzulesen.",
    ),
    "graphResetView": MessageLookupByLibrary.simpleMessage(
      "Ansicht zurücksetzen",
    ),
    "graphRootNeedsBracket": MessageLookupByLibrary.simpleMessage(
      "Wähle ein Intervall mit unterschiedlichen Vorzeichen an den Rändern oder einer Nullstelle am Rand.",
    ),
    "graphRootNotFound": MessageLookupByLibrary.simpleMessage(
      "Keine Nullstelle bestätigt. Wähle ein kleineres Intervall, in dem die Funktion stetig ist.",
    ),
    "graphRootResult": MessageLookupByLibrary.simpleMessage(
      "Ungefähre Nullstelle",
    ),
    "graphSecondFunction": MessageLookupByLibrary.simpleMessage(
      "Zweite Funktion g(x) (optional)",
    ),
    "graphUndefined": MessageLookupByLibrary.simpleMessage("Undefiniert"),
    "graphValueTable": MessageLookupByLibrary.simpleMessage("Wertetabelle"),
    "graphXMax": MessageLookupByLibrary.simpleMessage("Maximum x"),
    "graphXMin": MessageLookupByLibrary.simpleMessage("Minimum x"),
    "graphYIntercept": MessageLookupByLibrary.simpleMessage(
      "y-Achsenabschnitt",
    ),
    "graphZoomIn": MessageLookupByLibrary.simpleMessage("Vergrößern"),
    "graphZoomOut": MessageLookupByLibrary.simpleMessage("Verkleinern"),
    "hapticFeedback": MessageLookupByLibrary.simpleMessage(
      "Haptisches Feedback",
    ),
    "hapticFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "Bei Bedienung der Rechnertasten vibrieren",
    ),
    "helpAndShortcuts": MessageLookupByLibrary.simpleMessage(
      "Tipps & Tastenkürzel",
    ),
    "helpBasics": MessageLookupByLibrary.simpleMessage("Rechner verwenden"),
    "helpConverter": MessageLookupByLibrary.simpleMessage(
      "Öffne den Einheitenumrechner in Alltagswerkzeuge, gib einen Wert ein und sende das Ergebnis zurück an den Rechner.",
    ),
    "helpCopy": MessageLookupByLibrary.simpleMessage(
      "Tippe auf das Ergebnis, um die Zahl zu kopieren. Nach = kannst du mit der Kopiertaste neben der Gleichung die ganze Rechnung kopieren.",
    ),
    "helpCopyHistory": MessageLookupByLibrary.simpleMessage(
      "Nutze Gesamten Verlauf kopieren oder Treffer kopieren als Klartext. Wähle Als TSV kopieren zum Einfügen in Tabellen.",
    ),
    "helpEditOperands": MessageLookupByLibrary.simpleMessage(
      "Tippe auf eine der Zahlen über der Hauptanzeige, um sie zu korrigieren. Nutze die Kopiertaste neben einer fertigen Gleichung.",
    ),
    "helpEverydayTools": MessageLookupByLibrary.simpleMessage(
      "Öffne Alltagswerkzeuge in der Symbolleiste für Trinkgeld, Grundpreisvergleich oder Einheitenumrechnung.",
    ),
    "helpHistory": MessageLookupByLibrary.simpleMessage(
      "Der Verlauf speichert bis zu 100 Berechnungen. Tippe auf einen Eintrag, um ihn zu übernehmen, oder wähle Berechnung bearbeiten. Wische zum Löschen und tippe auf Rückgängig.",
    ),
    "helpKeyboard": MessageLookupByLibrary.simpleMessage("Tastenkürzel"),
    "helpPaste": MessageLookupByLibrary.simpleMessage(
      "Einfügen akzeptiert eine einzelne endliche Zahl inkl. Tausendertrennzeichen oder wissenschaftlicher Notation. Ausdrücke und anderer Text werden abgelehnt.",
    ),
    "helpPercent": MessageLookupByLibrary.simpleMessage(
      "Verwende + oder − mit %, um einen Wert prozentual anzupassen. Beispiel: 200 + 10% = 220.",
    ),
    "helpPremiumFormulas": MessageLookupByLibrary.simpleMessage(
      "Öffne eine gespeicherte Formel zum Vergleichen. Wähle Formel bearbeiten, um Ausdruck, Beschriftungen, Einheiten oder Szenarien zu ändern.",
    ),
    "helpPremiumScientific": MessageLookupByLibrary.simpleMessage(
      "Wähle im wissenschaftlichen Rechner Grad oder Radiant, bevor du Winkelfunktionen nutzt.",
    ),
    "helpPremiumShortcut": MessageLookupByLibrary.simpleMessage(
      "Tippe auf Premium-Werkzeuge in der Symbolleiste, um ein beliebiges Premium-Werkzeug zu öffnen.",
    ),
    "helpScientificAdvanced": MessageLookupByLibrary.simpleMessage(
      "Nutze Ans für das letzte Ergebnis, EXP für Exponenten und ENG für technische Notation. Öffne Graph, um Funktionen zu zeichnen, Wertetabellen anzuzeigen oder Nullstellen zu finden.",
    ),
    "helpUndo": MessageLookupByLibrary.simpleMessage(
      "Nutze Rückgängig, um letzte Eingaben wiederherzustellen. Schütteln und Haptik lassen sich in den Eingabeeinstellungen anpassen.",
    ),
    "highContrast": MessageLookupByLibrary.simpleMessage("Hoher Kontrast"),
    "highContrastDescription": MessageLookupByLibrary.simpleMessage(
      "Stärkerer Kontrast für Zahlen und Bedienelemente bei Beibehaltung deines Designs.",
    ),
    "history": MessageLookupByLibrary.simpleMessage("Verlauf"),
    "historyAverage": m12,
    "historyCalculationName": MessageLookupByLibrary.simpleMessage(
      "Name der Berechnung",
    ),
    "historyCopyAsTsv": MessageLookupByLibrary.simpleMessage(
      "Als TSV kopieren",
    ),
    "historyDeleted": MessageLookupByLibrary.simpleMessage(
      "Berechnung gelöscht",
    ),
    "historyEarlier": MessageLookupByLibrary.simpleMessage("Früher"),
    "historyEditCalculation": MessageLookupByLibrary.simpleMessage(
      "Berechnung bearbeiten",
    ),
    "historyEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Abgeschlossene Berechnungen erscheinen hier zum Suchen, Anheften oder Wiederverwenden.",
    ),
    "historyEntryActions": MessageLookupByLibrary.simpleMessage(
      "Berechnungsaktionen",
    ),
    "historyExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Beispiel: (2 + 3) × 4 oder 200 + 10%.",
    ),
    "historyInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Gib einen gültigen Rechenausdruck ein.",
    ),
    "historyNameCalculation": MessageLookupByLibrary.simpleMessage(
      "Berechnung benennen",
    ),
    "historyNameTooLong": MessageLookupByLibrary.simpleMessage(
      "Verwende einen kürzeren Namen.",
    ),
    "historyPinCalculation": MessageLookupByLibrary.simpleMessage(
      "Berechnung anheften",
    ),
    "historyPinLimit": MessageLookupByLibrary.simpleMessage(
      "Du kannst bis zu 25 Berechnungen anheften.",
    ),
    "historyPinned": MessageLookupByLibrary.simpleMessage("Angeheftet"),
    "historyPinnedOnly": MessageLookupByLibrary.simpleMessage(
      "Nur angeheftete",
    ),
    "historyRenameCalculation": MessageLookupByLibrary.simpleMessage(
      "Berechnung umbenennen",
    ),
    "historyToday": MessageLookupByLibrary.simpleMessage("Heute"),
    "historyUnpinCalculation": MessageLookupByLibrary.simpleMessage(
      "Berechnung lösen",
    ),
    "historyUseAverage": MessageLookupByLibrary.simpleMessage("Ø nutzen"),
    "historyUseSum": MessageLookupByLibrary.simpleMessage("Summe verwenden"),
    "historyVisibleSum": m13,
    "historyYesterday": MessageLookupByLibrary.simpleMessage("Gestern"),
    "increasePeople": MessageLookupByLibrary.simpleMessage("Personen erhöhen"),
    "inputSettings": MessageLookupByLibrary.simpleMessage(
      "Eingabeeinstellungen",
    ),
    "invalidPaste": MessageLookupByLibrary.simpleMessage(
      "Kopiere zum Einfügen eine gültige Zahl.",
    ),
    "keypadDone": MessageLookupByLibrary.simpleMessage("Fertig"),
    "keypadNext": MessageLookupByLibrary.simpleMessage("Weiter"),
    "lightTheme": MessageLookupByLibrary.simpleMessage("Helles Design"),
    "linkCopied": m14,
    "memoryAdd": MessageLookupByLibrary.simpleMessage("Zum Speicher addieren"),
    "memoryBar": MessageLookupByLibrary.simpleMessage("Speichertasten"),
    "memoryBarDescription": MessageLookupByLibrary.simpleMessage(
      "MC, MR, M+ und M− über dem Tastenfeld anzeigen",
    ),
    "memoryClear": MessageLookupByLibrary.simpleMessage("Speicher löschen"),
    "memoryRecall": MessageLookupByLibrary.simpleMessage("Speicher abrufen"),
    "memoryStore": MessageLookupByLibrary.simpleMessage("Im Speicher sichern"),
    "memorySubtract": MessageLookupByLibrary.simpleMessage(
      "Vom Speicher subtrahieren",
    ),
    "multiply": MessageLookupByLibrary.simpleMessage("Multiplizieren"),
    "noCalculationsYet": MessageLookupByLibrary.simpleMessage(
      "Noch keine Berechnungen",
    ),
    "noHistoryMatches": MessageLookupByLibrary.simpleMessage(
      "Keine passenden Berechnungen",
    ),
    "operandChanged": MessageLookupByLibrary.simpleMessage(
      "Die Berechnung wurde geändert. Schließe diesen Dialog und tippe erneut auf die Zahl.",
    ),
    "pasteNumber": MessageLookupByLibrary.simpleMessage("Zahl einfügen"),
    "pasted": MessageLookupByLibrary.simpleMessage("Zahl eingefügt"),
    "percent": MessageLookupByLibrary.simpleMessage("Prozent"),
    "premium": MessageLookupByLibrary.simpleMessage("SwiftSum Premium"),
    "premiumActive": MessageLookupByLibrary.simpleMessage("Premium ist aktiv."),
    "premiumAdFree": MessageLookupByLibrary.simpleMessage(
      "Werbefreier Rechner",
    ),
    "premiumBuy": MessageLookupByLibrary.simpleMessage("Premium kaufen"),
    "premiumCheckPrice": MessageLookupByLibrary.simpleMessage(
      "App-Store-Preis prüfen",
    ),
    "premiumCheckPriceGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Google-Play-Preis prüfen",
    ),
    "premiumFailed": MessageLookupByLibrary.simpleMessage(
      "Der App Store konnte die Anfrage nicht abschließen. Bitte erneut versuchen.",
    ),
    "premiumFailedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Google Play konnte die Anfrage nicht abschließen. Bitte erneut versuchen.",
    ),
    "premiumFormulasDescription": MessageLookupByLibrary.simpleMessage(
      "Eigene Formeln speichern und zwei Wertesätze vergleichen",
    ),
    "premiumGraphDescription": MessageLookupByLibrary.simpleMessage(
      "Eine oder zwei Funktionen zeichnen, Nullstellen und Schnittpunkte finden",
    ),
    "premiumNotPurchased": MessageLookupByLibrary.simpleMessage(
      "Für diesen Apple-Account wurde kein Premium-Kauf gefunden.",
    ),
    "premiumNotPurchasedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Für dieses Google-Konto wurde kein Premium-Kauf gefunden.",
    ),
    "premiumOffer": MessageLookupByLibrary.simpleMessage(
      "Ein einmaliger Kauf schaltet alle Werkzeuge frei und entfernt Werbung.",
    ),
    "premiumOfferToolsOnly": MessageLookupByLibrary.simpleMessage(
      "Ein einmaliger Kauf schaltet alle Werkzeuge frei.",
    ),
    "premiumPending": MessageLookupByLibrary.simpleMessage(
      "Der Kauf wartet auf Bestätigung.",
    ),
    "premiumPreview": MessageLookupByLibrary.simpleMessage("Vorschau"),
    "premiumPreviewHint": MessageLookupByLibrary.simpleMessage(
      "Tippe auf ein Werkzeug für eine Vorschau.",
    ),
    "premiumProgrammerDescription": MessageLookupByLibrary.simpleMessage(
      "Zwischen HEX, DEC, OCT und BIN umrechnen, mit bitweisen Operationen",
    ),
    "premiumRestore": MessageLookupByLibrary.simpleMessage(
      "Käufe wiederherstellen",
    ),
    "premiumRestored": MessageLookupByLibrary.simpleMessage(
      "Premium-Kauf wiederhergestellt.",
    ),
    "premiumScientificDescription": MessageLookupByLibrary.simpleMessage(
      "Trigonometrie, Logarithmen, Potenzen und Brüche mit eigenem Verlauf",
    ),
    "premiumTools": MessageLookupByLibrary.simpleMessage("Premium-Werkzeuge"),
    "premiumUnavailable": MessageLookupByLibrary.simpleMessage(
      "Premium ist vorübergehend nicht verfügbar.",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("Datenschutz"),
    "programmerBitwise": MessageLookupByLibrary.simpleMessage(
      "Bitweise Operation",
    ),
    "programmerInputBase": MessageLookupByLibrary.simpleMessage("Eingabebasis"),
    "programmerMode": MessageLookupByLibrary.simpleMessage(
      "Programmierer-Umrechner",
    ),
    "programmerSecondValue": MessageLookupByLibrary.simpleMessage(
      "Zweite Ganzzahl",
    ),
    "programmerValue": MessageLookupByLibrary.simpleMessage("Ganzzahl"),
    "rateApp": MessageLookupByLibrary.simpleMessage("App bewerten"),
    "redo": MessageLookupByLibrary.simpleMessage("Wiederholen"),
    "repeatEquals": MessageLookupByLibrary.simpleMessage("Gleich wiederholen"),
    "repeatEqualsDescription": MessageLookupByLibrary.simpleMessage(
      "Erneutes Drücken von = wiederholt die letzte Operation",
    ),
    "reusableFormulas": MessageLookupByLibrary.simpleMessage(
      "Wiederverwendbare Formeln",
    ),
    "reuseResult": MessageLookupByLibrary.simpleMessage("Ergebnis verwenden"),
    "roundUpPerPerson": MessageLookupByLibrary.simpleMessage(
      "Pro Person aufrunden",
    ),
    "scientificArgumentSeparator": MessageLookupByLibrary.simpleMessage(
      "Argumenttrennzeichen",
    ),
    "scientificCalculator": MessageLookupByLibrary.simpleMessage(
      "Wissenschaftlicher Rechner",
    ),
    "scientificCloseParenthesis": MessageLookupByLibrary.simpleMessage(
      "Klammer zu",
    ),
    "scientificDegrees": MessageLookupByLibrary.simpleMessage("Grad"),
    "scientificDivideByZero": MessageLookupByLibrary.simpleMessage(
      "Ändere den Divisor auf einen Wert ungleich null.",
    ),
    "scientificDomainError": MessageLookupByLibrary.simpleMessage(
      "Prüfe den zulässigen Wertebereich für diese Operation.",
    ),
    "scientificEngineeringNotation": MessageLookupByLibrary.simpleMessage(
      "Technische Notation",
    ),
    "scientificErrorPosition": m15,
    "scientificEvaluate": MessageLookupByLibrary.simpleMessage("Berechnen"),
    "scientificExponentEntry": MessageLookupByLibrary.simpleMessage(
      "Wissenschaftlicher Exponent",
    ),
    "scientificExpression": MessageLookupByLibrary.simpleMessage("Ausdruck"),
    "scientificExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Nutze * für Multiplikation. Beispiel: 2 * sin(30) + sqrt(9).",
    ),
    "scientificFactorial": MessageLookupByLibrary.simpleMessage("Fakultät"),
    "scientificFraction": MessageLookupByLibrary.simpleMessage("Bruch"),
    "scientificGraph": MessageLookupByLibrary.simpleMessage("Graph"),
    "scientificHideKeyboard": MessageLookupByLibrary.simpleMessage(
      "Systemtastatur ausblenden",
    ),
    "scientificHistory": MessageLookupByLibrary.simpleMessage(
      "Wissenschaftlicher Verlauf",
    ),
    "scientificInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Gib einen gültigen Ausdruck mit endlichem Ergebnis ein.",
    ),
    "scientificMissingParen": MessageLookupByLibrary.simpleMessage(
      "Füge eine schließende Klammer hinzu.",
    ),
    "scientificNoAnswer": MessageLookupByLibrary.simpleMessage(
      "Berechne zuerst ein Ergebnis, bevor du Ans verwendest.",
    ),
    "scientificOpenParenthesis": MessageLookupByLibrary.simpleMessage(
      "Klammer auf",
    ),
    "scientificOverflow": MessageLookupByLibrary.simpleMessage(
      "Das Ergebnis liegt außerhalb des unterstützten Bereichs.",
    ),
    "scientificPower": MessageLookupByLibrary.simpleMessage("Potenz"),
    "scientificPreview": MessageLookupByLibrary.simpleMessage("Vorschau"),
    "scientificPreviousAnswer": MessageLookupByLibrary.simpleMessage(
      "Vorheriges Ergebnis",
    ),
    "scientificRadians": MessageLookupByLibrary.simpleMessage("Radiant"),
    "scientificResult": MessageLookupByLibrary.simpleMessage("Ergebnis"),
    "scientificShowKeyboard": MessageLookupByLibrary.simpleMessage(
      "Systemtastatur einblenden",
    ),
    "scientificSyntaxError": MessageLookupByLibrary.simpleMessage(
      "Prüfe den Ausdruck in Cursornähe.",
    ),
    "scientificTooDeep": MessageLookupByLibrary.simpleMessage(
      "Verwende weniger verschachtelte Operationen.",
    ),
    "scientificTooLong": MessageLookupByLibrary.simpleMessage(
      "Kürze den Ausdruck.",
    ),
    "scientificUnknownFunction": m16,
    "scientificUnknownVariable": m17,
    "searchHistory": MessageLookupByLibrary.simpleMessage(
      "Verlauf durchsuchen",
    ),
    "sendFeedback": MessageLookupByLibrary.simpleMessage("Feedback senden"),
    "sendFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "Probleme oder Vorschläge per E-Mail mitteilen",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Einstellungen"),
    "shakeToUndo": MessageLookupByLibrary.simpleMessage(
      "Schütteln zum Rückgängigmachen",
    ),
    "shakeToUndoDescription": MessageLookupByLibrary.simpleMessage(
      "Letzte Eingabe durch Schütteln des Telefons rückgängig machen",
    ),
    "shortcutBackspace": MessageLookupByLibrary.simpleMessage(
      "Letzte Ziffer löschen",
    ),
    "shortcutClear": MessageLookupByLibrary.simpleMessage("Eingabe löschen"),
    "shortcutEquals": MessageLookupByLibrary.simpleMessage("Berechnen"),
    "shortcutHistory": MessageLookupByLibrary.simpleMessage(
      "Verlauf ein-/ausblenden",
    ),
    "shortcutNumbers": MessageLookupByLibrary.simpleMessage(
      "Ziffern und Ziffernblock",
    ),
    "shortcutOperators": MessageLookupByLibrary.simpleMessage(
      "Addieren, Subtrahieren, Multiplizieren, Dividieren, Prozent und Dezimalpunkt",
    ),
    "shortcutPaste": MessageLookupByLibrary.simpleMessage("Zahl einfügen"),
    "shortcutRedo": MessageLookupByLibrary.simpleMessage("Eingabe wiederholen"),
    "shortcutTools": MessageLookupByLibrary.simpleMessage(
      "Alltagswerkzeuge öffnen",
    ),
    "shortcutUndo": MessageLookupByLibrary.simpleMessage(
      "Eingabe rückgängig machen",
    ),
    "soundEffects": MessageLookupByLibrary.simpleMessage("Tastenklick-Ton"),
    "soundEffectsDescription": MessageLookupByLibrary.simpleMessage(
      "Dezenten Klickton beim Drücken der Tasten abspielen",
    ),
    "statsAppendDisplay": m18,
    "statsCount": MessageLookupByLibrary.simpleMessage("Anzahl"),
    "statsEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Zahlen oben eingeben oder einfügen, um Statistiken zu sehen.",
    ),
    "statsInputHint": m19,
    "statsInputLabel": MessageLookupByLibrary.simpleMessage(
      "Zahlen (durch Komma, Leerzeichen oder Zeile getrennt)",
    ),
    "statsInputLabelSemicolon": MessageLookupByLibrary.simpleMessage(
      "Zahlen (durch Semikolon, Leerzeichen oder Zeile getrennt)",
    ),
    "statsMean": MessageLookupByLibrary.simpleMessage("Durchschnitt"),
    "statsMedian": MessageLookupByLibrary.simpleMessage("Median"),
    "statsMinMax": MessageLookupByLibrary.simpleMessage("Min / Max"),
    "statsSampleValues": MessageLookupByLibrary.simpleMessage("Beispiel"),
    "statsStdDev": MessageLookupByLibrary.simpleMessage("Standardabw. (σ)"),
    "statsSum": MessageLookupByLibrary.simpleMessage("Summe"),
    "subtract": MessageLookupByLibrary.simpleMessage("Subtrahieren"),
    "theme": MessageLookupByLibrary.simpleMessage("Design"),
    "themeActiveLabel": m20,
    "themeFilterAll": MessageLookupByLibrary.simpleMessage("Alle"),
    "themeFilterDark": MessageLookupByLibrary.simpleMessage("Dunkel"),
    "themeFilterLight": MessageLookupByLibrary.simpleMessage("Hell"),
    "thousandsSeparator": MessageLookupByLibrary.simpleMessage(
      "Tausendertrennzeichen",
    ),
    "thousandsSeparatorDescription": m21,
    "undo": MessageLookupByLibrary.simpleMessage("Rückgängig"),
    "unitConverter": MessageLookupByLibrary.simpleMessage("Einheitenumrechner"),
    "unitConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "Länge, Masse, Volumen, Temp., Fläche, Tempo, Daten, Zeit, Energie & Druck",
    ),
    "useCurrentDisplay": m22,
    "version": MessageLookupByLibrary.simpleMessage("Version"),
  };
}
