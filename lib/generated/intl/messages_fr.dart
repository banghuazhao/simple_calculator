// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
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
  String get localeName => 'fr';

  static String m0(date) => "Taux intégrés du ${date}";

  static String m1(date) => "Taux du ${date}";

  static String m2(item) => "${item} offre le meilleur rapport qualité-prix.";

  static String m3(letter) => "Article ${letter}";

  static String m4(amount) => "1 personne paie ${amount}";

  static String m5(people, amount) => "${people} personnes paient ${amount}";

  static String m6(percent, savings, unit) =>
      "Économise ${percent}% (${savings} par ${unit})";

  static String m7(time) => "Économise ${time}";

  static String m8(price, unit) => "${price} par ${unit}";

  static String m9(weeks, days) =>
      "${Intl.plural(weeks, zero: '0 semaine', one: '1 semaine', other: '${weeks} semaines')} ${Intl.plural(days, zero: '0 jour', one: '1 jour', other: '${days} jours')}";

  static String m10(years, months) => "${years} a ${months} m";

  static String m11(alternate, baseline) =>
      "Différence (${alternate} − ${baseline})";

  static String m12(average) => "Moy. : ${average}";

  static String m13(count, total) => "Somme (${count}) : ${total}";

  static String m14(address) =>
      "Ouverture impossible ici. ${address} a été copié";

  static String m15(message, position) => "${message} (caractère ${position})";

  static String m16(name) => "La fonction ${name} est inconnue.";

  static String m17(name) => "Remplacez ${name} par un nombre ou Ans.";

  static String m18(value) => "Ajouter l’affichage (${value})";

  static String m19(example) => "ex. ${example}";

  static String m20(name) => "Actif : ${name}";

  static String m21(example) =>
      "Regroupe les chiffres des grands nombres, ex. ${example}";

  static String m22(value) => "Utiliser l\'affichage (${value})";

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
      "Comment changer de niveau ?",
    ),
    "How_to_change_level_explain": MessageLookupByLibrary.simpleMessage(
      "Vous pouvez changer de niveau avec les boutons gauche ou droite avant le début de la partie ou après réinitialisation.",
    ),
    "Image_Guru": MessageLookupByLibrary.simpleMessage("Image Guru"),
    "Instant_Face": MessageLookupByLibrary.simpleMessage("Instant Face"),
    "Minesweeper_Go": MessageLookupByLibrary.simpleMessage("Minesweeper Go"),
    "More": MessageLookupByLibrary.simpleMessage("Plus"),
    "MoreApps": MessageLookupByLibrary.simpleMessage("Plus d\'apps"),
    "Onlynote": MessageLookupByLibrary.simpleMessage("Onlynote"),
    "Relaxing_Up": MessageLookupByLibrary.simpleMessage("Relaxing Up"),
    "Saving_Ambulance": MessageLookupByLibrary.simpleMessage(
      "Saving Ambulance",
    ),
    "Shows": MessageLookupByLibrary.simpleMessage("Shows"),
    "Simple_Calculator": MessageLookupByLibrary.simpleMessage(
      "Calculatrice simple",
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
      "Assistance et à propos",
    ),
    "adPrivacyOptions": MessageLookupByLibrary.simpleMessage(
      "Options de confidentialité des annonces",
    ),
    "adPrivacyUnavailable": MessageLookupByLibrary.simpleMessage(
      "Impossible d\'ouvrir les options de confidentialité. Vérifiez votre connexion et réessayez.",
    ),
    "add": MessageLookupByLibrary.simpleMessage("Additionner"),
    "allClear": MessageLookupByLibrary.simpleMessage("Tout effacer"),
    "alwaysOnTop": MessageLookupByLibrary.simpleMessage(
      "Garder la fenêtre au premier plan",
    ),
    "alwaysOnTopDescription": MessageLookupByLibrary.simpleMessage(
      "Maintient SwiftSum au-dessus des autres fenêtres sur macOS",
    ),
    "background_music": MessageLookupByLibrary.simpleMessage("Musique de fond"),
    "backspace": MessageLookupByLibrary.simpleMessage("Retour arrière"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Sauvegarde et restauration",
    ),
    "backupCopied": MessageLookupByLibrary.simpleMessage(
      "Sauvegarde JSON copiée dans le presse-papiers.",
    ),
    "backupExport": MessageLookupByLibrary.simpleMessage(
      "Exporter la sauvegarde",
    ),
    "backupExportDescription": MessageLookupByLibrary.simpleMessage(
      "Copier historique, formules, thèmes et réglages au format JSON",
    ),
    "backupImport": MessageLookupByLibrary.simpleMessage(
      "Importer une sauvegarde",
    ),
    "backupImportAction": MessageLookupByLibrary.simpleMessage("Restaurer"),
    "backupImportDescription": MessageLookupByLibrary.simpleMessage(
      "Restaurer les données depuis une sauvegarde JSON",
    ),
    "backupImportFailed": MessageLookupByLibrary.simpleMessage(
      "JSON de sauvegarde invalide. Aucune modification effectuée.",
    ),
    "backupImportSuccess": MessageLookupByLibrary.simpleMessage(
      "Sauvegarde restaurée.",
    ),
    "backupPasteHint": MessageLookupByLibrary.simpleMessage(
      "Collez la sauvegarde JSON SwiftSum",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Annuler"),
    "changeSign": MessageLookupByLibrary.simpleMessage("Changer de signe"),
    "clear": MessageLookupByLibrary.simpleMessage("Effacer"),
    "clearAllHistory": MessageLookupByLibrary.simpleMessage("Tout effacer"),
    "clearEntry": MessageLookupByLibrary.simpleMessage("Effacer l\'entrée"),
    "clearHistoryMessage": MessageLookupByLibrary.simpleMessage(
      "Cela supprimera tous les calculs enregistrés.",
    ),
    "clearHistoryTitle": MessageLookupByLibrary.simpleMessage(
      "Effacer l\'historique ?",
    ),
    "clearInput": MessageLookupByLibrary.simpleMessage("Effacer la saisie"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Effacer la recherche"),
    "clipboardUnavailable": MessageLookupByLibrary.simpleMessage(
      "Le presse-papiers est indisponible. Veuillez réessayer.",
    ),
    "commaDecimal": MessageLookupByLibrary.simpleMessage("Virgule décimale"),
    "commaDecimalDescription": MessageLookupByLibrary.simpleMessage(
      "Utilise une virgule pour les décimales, ex. 1.234,56",
    ),
    "converterAcre": MessageLookupByLibrary.simpleMessage("Acres"),
    "converterAllUnits": MessageLookupByLibrary.simpleMessage(
      "Toutes les conversions",
    ),
    "converterAmount": MessageLookupByLibrary.simpleMessage("Valeur"),
    "converterArea": MessageLookupByLibrary.simpleMessage("Surface"),
    "converterAtmosphere": MessageLookupByLibrary.simpleMessage("Atmosphères"),
    "converterBar": MessageLookupByLibrary.simpleMessage("Bars"),
    "converterBtu": MessageLookupByLibrary.simpleMessage("BTU"),
    "converterByte": MessageLookupByLibrary.simpleMessage("Octets"),
    "converterCalorie": MessageLookupByLibrary.simpleMessage("Calories"),
    "converterCelsius": MessageLookupByLibrary.simpleMessage("Celsius"),
    "converterCentimeter": MessageLookupByLibrary.simpleMessage("Centimètres"),
    "converterData": MessageLookupByLibrary.simpleMessage("Données"),
    "converterDay": MessageLookupByLibrary.simpleMessage("Jours"),
    "converterEnergy": MessageLookupByLibrary.simpleMessage("Énergie"),
    "converterFahrenheit": MessageLookupByLibrary.simpleMessage("Fahrenheit"),
    "converterFoot": MessageLookupByLibrary.simpleMessage("Pieds"),
    "converterFrom": MessageLookupByLibrary.simpleMessage("De"),
    "converterGigabyte": MessageLookupByLibrary.simpleMessage("Gigaoctets"),
    "converterGram": MessageLookupByLibrary.simpleMessage("Grammes"),
    "converterHectare": MessageLookupByLibrary.simpleMessage("Hectares"),
    "converterHour": MessageLookupByLibrary.simpleMessage("Heures"),
    "converterInch": MessageLookupByLibrary.simpleMessage("Pouces"),
    "converterJoule": MessageLookupByLibrary.simpleMessage("Joules"),
    "converterKelvin": MessageLookupByLibrary.simpleMessage("Kelvin"),
    "converterKilobyte": MessageLookupByLibrary.simpleMessage("Kilooctets"),
    "converterKilocalorie": MessageLookupByLibrary.simpleMessage(
      "Kilocalories",
    ),
    "converterKilogram": MessageLookupByLibrary.simpleMessage("Kilogrammes"),
    "converterKilojoule": MessageLookupByLibrary.simpleMessage("Kilojoules"),
    "converterKilometer": MessageLookupByLibrary.simpleMessage("Kilomètres"),
    "converterKilopascal": MessageLookupByLibrary.simpleMessage("Kilopascals"),
    "converterKilowattHour": MessageLookupByLibrary.simpleMessage(
      "Kilowattheures",
    ),
    "converterKmPerHour": MessageLookupByLibrary.simpleMessage(
      "Kilomètres par heure",
    ),
    "converterKnot": MessageLookupByLibrary.simpleMessage("Nœuds"),
    "converterLength": MessageLookupByLibrary.simpleMessage("Longueur"),
    "converterLiter": MessageLookupByLibrary.simpleMessage("Litres"),
    "converterMass": MessageLookupByLibrary.simpleMessage("Masse"),
    "converterMegabyte": MessageLookupByLibrary.simpleMessage("Mégaoctets"),
    "converterMeter": MessageLookupByLibrary.simpleMessage("Mètres"),
    "converterMetersPerSecond": MessageLookupByLibrary.simpleMessage(
      "Mètres par seconde",
    ),
    "converterMile": MessageLookupByLibrary.simpleMessage("Miles"),
    "converterMilesPerHour": MessageLookupByLibrary.simpleMessage(
      "Miles par heure",
    ),
    "converterMilligram": MessageLookupByLibrary.simpleMessage("Milligrammes"),
    "converterMilliliter": MessageLookupByLibrary.simpleMessage("Millilitres"),
    "converterMillimeter": MessageLookupByLibrary.simpleMessage("Millimètres"),
    "converterMinute": MessageLookupByLibrary.simpleMessage("Minutes"),
    "converterMmHg": MessageLookupByLibrary.simpleMessage(
      "Millimètres de mercure",
    ),
    "converterOunce": MessageLookupByLibrary.simpleMessage("Onces"),
    "converterPinPair": MessageLookupByLibrary.simpleMessage(
      "Épingler cette paire",
    ),
    "converterPinnedPairs": MessageLookupByLibrary.simpleMessage("Raccourcis"),
    "converterPound": MessageLookupByLibrary.simpleMessage("Livres"),
    "converterPressure": MessageLookupByLibrary.simpleMessage("Pression"),
    "converterPsi": MessageLookupByLibrary.simpleMessage("PSI"),
    "converterSecond": MessageLookupByLibrary.simpleMessage("Secondes"),
    "converterSpeed": MessageLookupByLibrary.simpleMessage("Vitesse"),
    "converterSquareCentimeter": MessageLookupByLibrary.simpleMessage(
      "Centimètres carrés",
    ),
    "converterSquareFoot": MessageLookupByLibrary.simpleMessage("Pieds carrés"),
    "converterSquareInch": MessageLookupByLibrary.simpleMessage(
      "Pouces carrés",
    ),
    "converterSquareKilometer": MessageLookupByLibrary.simpleMessage(
      "Kilomètres carrés",
    ),
    "converterSquareMeter": MessageLookupByLibrary.simpleMessage(
      "Mètres carrés",
    ),
    "converterSquareMile": MessageLookupByLibrary.simpleMessage("Miles carrés"),
    "converterSwap": MessageLookupByLibrary.simpleMessage(
      "Inverser les unités",
    ),
    "converterTablespoon": MessageLookupByLibrary.simpleMessage(
      "Cuillères à soupe",
    ),
    "converterTeaspoon": MessageLookupByLibrary.simpleMessage(
      "Cuillères à café",
    ),
    "converterTemperature": MessageLookupByLibrary.simpleMessage("Température"),
    "converterTerabyte": MessageLookupByLibrary.simpleMessage("Téraoctets"),
    "converterTime": MessageLookupByLibrary.simpleMessage("Temps"),
    "converterTo": MessageLookupByLibrary.simpleMessage("Vers"),
    "converterTonne": MessageLookupByLibrary.simpleMessage("Tonnes métriques"),
    "converterUkFluidOunce": MessageLookupByLibrary.simpleMessage(
      "Onces liquides impériales",
    ),
    "converterUkGallon": MessageLookupByLibrary.simpleMessage(
      "Gallons impériaux",
    ),
    "converterUnpinPair": MessageLookupByLibrary.simpleMessage(
      "Désépingler cette paire",
    ),
    "converterUsCup": MessageLookupByLibrary.simpleMessage("Tasses US"),
    "converterUsFluidOunce": MessageLookupByLibrary.simpleMessage(
      "Onces liquides US",
    ),
    "converterUsGallon": MessageLookupByLibrary.simpleMessage("Gallons US"),
    "converterVolume": MessageLookupByLibrary.simpleMessage("Volume"),
    "converterWattHour": MessageLookupByLibrary.simpleMessage("Wattheures"),
    "converterWeek": MessageLookupByLibrary.simpleMessage("Semaines"),
    "converterYard": MessageLookupByLibrary.simpleMessage("Yards"),
    "copied": MessageLookupByLibrary.simpleMessage("Copié"),
    "copyAllHistory": MessageLookupByLibrary.simpleMessage(
      "Copier tout l\'historique",
    ),
    "copyCalculation": MessageLookupByLibrary.simpleMessage("Copier le calcul"),
    "copyMatchingHistory": MessageLookupByLibrary.simpleMessage(
      "Copier les calculs correspondants",
    ),
    "copyResult": MessageLookupByLibrary.simpleMessage("Copier le résultat"),
    "copySummary": MessageLookupByLibrary.simpleMessage("Copier le résumé"),
    "currencyConverter": MessageLookupByLibrary.simpleMessage(
      "Convertisseur de devises",
    ),
    "currencyConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "20 devises, taux quotidiens, même hors ligne",
    ),
    "currencyCustomRate": MessageLookupByLibrary.simpleMessage(
      "Taux personnalisé",
    ),
    "currencyCustomRateActive": MessageLookupByLibrary.simpleMessage(
      "Taux personnalisé actif",
    ),
    "currencyOfflineRates": m0,
    "currencyPinPair": MessageLookupByLibrary.simpleMessage(
      "Épingler la paire de devises",
    ),
    "currencyPopularConversions": MessageLookupByLibrary.simpleMessage(
      "Autres devises",
    ),
    "currencyRate": MessageLookupByLibrary.simpleMessage("Taux de change"),
    "currencyRefreshFailed": MessageLookupByLibrary.simpleMessage(
      "Actualisation impossible. Utilisation des taux enregistrés.",
    ),
    "currencyRefreshRates": MessageLookupByLibrary.simpleMessage(
      "Actualiser les taux",
    ),
    "currencyRefreshSuccess": MessageLookupByLibrary.simpleMessage(
      "Taux de change mis à jour.",
    ),
    "currencyResetRate": MessageLookupByLibrary.simpleMessage(
      "Réinitialiser le taux",
    ),
    "currencyUnpinPair": MessageLookupByLibrary.simpleMessage(
      "Désépingler la paire de devises",
    ),
    "currencyUpdatedAt": m1,
    "customTheme": MessageLookupByLibrary.simpleMessage("Thème personnalisé"),
    "customThemeApply": MessageLookupByLibrary.simpleMessage(
      "Appliquer le thème personnalisé",
    ),
    "customThemeBackground": MessageLookupByLibrary.simpleMessage(
      "Arrière-plan",
    ),
    "customThemeContrastGood": MessageLookupByLibrary.simpleMessage(
      "Contraste : conforme WCAG AA",
    ),
    "customThemeDescription": MessageLookupByLibrary.simpleMessage(
      "Créez votre propre palette avec contrôle du contraste",
    ),
    "customThemeFunctionKeys": MessageLookupByLibrary.simpleMessage(
      "Touches de fonction",
    ),
    "customThemeNumberKeys": MessageLookupByLibrary.simpleMessage(
      "Touches numériques",
    ),
    "customThemeOperatorKeys": MessageLookupByLibrary.simpleMessage(
      "Touches d\'opérateurs",
    ),
    "darkTheme": MessageLookupByLibrary.simpleMessage("Thème sombre"),
    "decimalPoint": MessageLookupByLibrary.simpleMessage("Séparateur décimal"),
    "decreasePeople": MessageLookupByLibrary.simpleMessage(
      "Diminuer le nombre de personnes",
    ),
    "deleteCalculation": MessageLookupByLibrary.simpleMessage(
      "Supprimer le calcul",
    ),
    "divide": MessageLookupByLibrary.simpleMessage("Diviser"),
    "editFirstOperand": MessageLookupByLibrary.simpleMessage(
      "Modifier le premier nombre",
    ),
    "editSecondOperand": MessageLookupByLibrary.simpleMessage(
      "Modifier le second nombre",
    ),
    "equals": MessageLookupByLibrary.simpleMessage("Égal"),
    "error": MessageLookupByLibrary.simpleMessage("Erreur"),
    "everydayAbsoluteChange": MessageLookupByLibrary.simpleMessage("Écart"),
    "everydayAddItem": MessageLookupByLibrary.simpleMessage(
      "Ajouter un article",
    ),
    "everydayAnnualRate": MessageLookupByLibrary.simpleMessage(
      "Taux annuel (%)",
    ),
    "everydayBestValue": m2,
    "everydayBill": MessageLookupByLibrary.simpleMessage(
      "Montant de l\'addition",
    ),
    "everydayBillTotal": MessageLookupByLibrary.simpleMessage(
      "Total avec pourboire",
    ),
    "everydayBusinessDays": MessageLookupByLibrary.simpleMessage(
      "Jours ouvrés (lun–ven)",
    ),
    "everydayCategoryConverters": MessageLookupByLibrary.simpleMessage(
      "Conversion, trajet et données",
    ),
    "everydayCategoryFinance": MessageLookupByLibrary.simpleMessage(
      "Finances et affaires",
    ),
    "everydayCategoryShopping": MessageLookupByLibrary.simpleMessage(
      "Achats et repas",
    ),
    "everydayCompoundMonthly": MessageLookupByLibrary.simpleMessage(
      "Mensuelle",
    ),
    "everydayCompoundQuarterly": MessageLookupByLibrary.simpleMessage(
      "Trimestrielle",
    ),
    "everydayCompoundTab": MessageLookupByLibrary.simpleMessage(
      "Intérêts composés",
    ),
    "everydayCompoundYearly": MessageLookupByLibrary.simpleMessage("Annuelle"),
    "everydayCompoundingFrequency": MessageLookupByLibrary.simpleMessage(
      "Capitalisation",
    ),
    "everydayCost": MessageLookupByLibrary.simpleMessage("Coût"),
    "everydayCostPerPerson": MessageLookupByLibrary.simpleMessage(
      "Coût par personne",
    ),
    "everydayCount": MessageLookupByLibrary.simpleMessage("Quantité"),
    "everydayCountError": MessageLookupByLibrary.simpleMessage(
      "Saisissez un entier positif.",
    ),
    "everydayCurrentCalculatorValue": MessageLookupByLibrary.simpleMessage(
      "Valeur actuelle de la calculatrice",
    ),
    "everydayDateAddTab": MessageLookupByLibrary.simpleMessage(
      "Ajouter ou soustraire",
    ),
    "everydayDateCalculator": MessageLookupByLibrary.simpleMessage(
      "Calculateur de dates",
    ),
    "everydayDateCalculatorSubtitle": MessageLookupByLibrary.simpleMessage(
      "Jours et jours ouvrés entre deux dates ou ajout de jours",
    ),
    "everydayDateDifferenceTab": MessageLookupByLibrary.simpleMessage(
      "Entre deux dates",
    ),
    "everydayDaysOffset": MessageLookupByLibrary.simpleMessage(
      "Jours (négatif pour soustraire)",
    ),
    "everydayDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "Remise (%)",
    ),
    "everydayDiscountTax": MessageLookupByLibrary.simpleMessage(
      "Remise et taxe",
    ),
    "everydayDiscountTaxSubtitle": MessageLookupByLibrary.simpleMessage(
      "Remises cumulées avec taxe ajoutée ou TTC inversée",
    ),
    "everydayEach": MessageLookupByLibrary.simpleMessage("article"),
    "everydayEndDate": MessageLookupByLibrary.simpleMessage("Date de fin"),
    "everydayEqualPrice": MessageLookupByLibrary.simpleMessage(
      "Les deux articles ont le même prix unitaire.",
    ),
    "everydayExtraDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "Remise supplémentaire (%)",
    ),
    "everydayExtraMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "Mensualité supplémentaire",
    ),
    "everydayFinalBalance": MessageLookupByLibrary.simpleMessage("Solde final"),
    "everydayFinalPrice": MessageLookupByLibrary.simpleMessage("Prix final"),
    "everydayFromValue": MessageLookupByLibrary.simpleMessage(
      "Valeur initiale",
    ),
    "everydayFuelEfficiency": MessageLookupByLibrary.simpleMessage(
      "Consommation",
    ),
    "everydayFuelNeeded": MessageLookupByLibrary.simpleMessage(
      "Carburant nécessaire",
    ),
    "everydayFuelPrice": MessageLookupByLibrary.simpleMessage(
      "Prix du carburant",
    ),
    "everydayFuelTrip": MessageLookupByLibrary.simpleMessage(
      "Carburant et coût du trajet",
    ),
    "everydayFuelTripSubtitle": MessageLookupByLibrary.simpleMessage(
      "Estimez le carburant requis, le coût total et par passager",
    ),
    "everydayInterestEarned": MessageLookupByLibrary.simpleMessage(
      "Intérêts gagnés",
    ),
    "everydayInterestSaved": MessageLookupByLibrary.simpleMessage(
      "Intérêts économisés",
    ),
    "everydayItemA": MessageLookupByLibrary.simpleMessage("Article A"),
    "everydayItemACheaper": MessageLookupByLibrary.simpleMessage(
      "L\'article A est moins cher à l\'unité.",
    ),
    "everydayItemB": MessageLookupByLibrary.simpleMessage("Article B"),
    "everydayItemBCheaper": MessageLookupByLibrary.simpleMessage(
      "L\'article B est moins cher à l\'unité.",
    ),
    "everydayItemLabel": m3,
    "everydayLoanCompound": MessageLookupByLibrary.simpleMessage(
      "Prêt et intérêts",
    ),
    "everydayLoanCompoundSubtitle": MessageLookupByLibrary.simpleMessage(
      "Mensualités, économie par remboursement anticipé et intérêts composés",
    ),
    "everydayLoanTab": MessageLookupByLibrary.simpleMessage("Prêt"),
    "everydayMargin": MessageLookupByLibrary.simpleMessage(
      "Marge bénéficiaire",
    ),
    "everydayMarginTab": MessageLookupByLibrary.simpleMessage("Marge"),
    "everydayMarkup": MessageLookupByLibrary.simpleMessage("Majoration"),
    "everydayMoneyError": MessageLookupByLibrary.simpleMessage(
      "Saisissez un montant positif ou nul avec deux décimales maximum.",
    ),
    "everydayMonthlyContribution": MessageLookupByLibrary.simpleMessage(
      "Versement mensuel",
    ),
    "everydayMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "Mensualité",
    ),
    "everydayNonnegativeError": MessageLookupByLibrary.simpleMessage(
      "Saisissez un nombre positif ou nul.",
    ),
    "everydayOnePersonPays": m4,
    "everydayOriginalPrice": MessageLookupByLibrary.simpleMessage(
      "Prix initial",
    ),
    "everydayPackCount": MessageLookupByLibrary.simpleMessage("Nombre de lots"),
    "everydayPackageSize": MessageLookupByLibrary.simpleMessage(
      "Taille du paquet",
    ),
    "everydayPassengers": MessageLookupByLibrary.simpleMessage("Passagers"),
    "everydayPayoffTime": MessageLookupByLibrary.simpleMessage(
      "Durée de remboursement",
    ),
    "everydayPeople": MessageLookupByLibrary.simpleMessage(
      "Nombre de personnes",
    ),
    "everydayPeoplePay": m5,
    "everydayPerPerson": MessageLookupByLibrary.simpleMessage("Par personne"),
    "everydayPercentChange": MessageLookupByLibrary.simpleMessage(
      "Variation (%)",
    ),
    "everydayPercentChangeTab": MessageLookupByLibrary.simpleMessage(
      "Variation",
    ),
    "everydayPercentTools": MessageLookupByLibrary.simpleMessage(
      "Variation en % et marge",
    ),
    "everydayPercentToolsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Variation en pourcentage, majoration et marge",
    ),
    "everydayPreTaxAmount": MessageLookupByLibrary.simpleMessage(
      "Prix hors taxe",
    ),
    "everydayPrice": MessageLookupByLibrary.simpleMessage("Prix"),
    "everydayPrincipal": MessageLookupByLibrary.simpleMessage(
      "Montant du prêt",
    ),
    "everydayProfit": MessageLookupByLibrary.simpleMessage("Bénéfice"),
    "everydayQuickStats": MessageLookupByLibrary.simpleMessage(
      "Statistiques rapides et moyenne",
    ),
    "everydayQuickStatsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Somme, moyenne, médiane, min/max et écart-type",
    ),
    "everydayRemoveItem": MessageLookupByLibrary.simpleMessage(
      "Supprimer l\'article",
    ),
    "everydayResultDate": MessageLookupByLibrary.simpleMessage(
      "Date résultante",
    ),
    "everydaySavesPercent": m6,
    "everydaySellingPrice": MessageLookupByLibrary.simpleMessage(
      "Prix de vente",
    ),
    "everydaySizeError": MessageLookupByLibrary.simpleMessage(
      "Saisissez une valeur supérieure à zéro.",
    ),
    "everydayStartDate": MessageLookupByLibrary.simpleMessage("Date de début"),
    "everydayStartingBalance": MessageLookupByLibrary.simpleMessage(
      "Capital initial",
    ),
    "everydayTaxAddMode": MessageLookupByLibrary.simpleMessage(
      "Ajouter la taxe",
    ),
    "everydayTaxAmount": MessageLookupByLibrary.simpleMessage(
      "Montant de la taxe",
    ),
    "everydayTaxInclusiveMode": MessageLookupByLibrary.simpleMessage(
      "Taxe incluse",
    ),
    "everydayTaxPercent": MessageLookupByLibrary.simpleMessage("Taxe (%)"),
    "everydayTermYears": MessageLookupByLibrary.simpleMessage("Durée (années)"),
    "everydayTimeSaved": m7,
    "everydayTipAmount": MessageLookupByLibrary.simpleMessage(
      "Montant du pourboire",
    ),
    "everydayTipPercent": MessageLookupByLibrary.simpleMessage("Pourboire (%)"),
    "everydayTipSplitter": MessageLookupByLibrary.simpleMessage(
      "Pourboire et partage",
    ),
    "everydayTipSplitterSubtitle": MessageLookupByLibrary.simpleMessage(
      "Partagez l’addition, le pourboire et arrondissez par personne",
    ),
    "everydayToValue": MessageLookupByLibrary.simpleMessage("Valeur finale"),
    "everydayTools": MessageLookupByLibrary.simpleMessage(
      "Outils du quotidien",
    ),
    "everydayTotalContributions": MessageLookupByLibrary.simpleMessage(
      "Total versé",
    ),
    "everydayTotalDays": MessageLookupByLibrary.simpleMessage(
      "Nombre total de jours",
    ),
    "everydayTotalInterest": MessageLookupByLibrary.simpleMessage(
      "Coût total des intérêts",
    ),
    "everydayTotalPayment": MessageLookupByLibrary.simpleMessage(
      "Montant total remboursé",
    ),
    "everydayTripDistance": MessageLookupByLibrary.simpleMessage(
      "Distance du trajet",
    ),
    "everydayTripTotalCost": MessageLookupByLibrary.simpleMessage(
      "Coût total du trajet",
    ),
    "everydayUnitCost": m8,
    "everydayUnitPrice": MessageLookupByLibrary.simpleMessage(
      "Comparateur de prix unitaire",
    ),
    "everydayUnitPriceSubtitle": MessageLookupByLibrary.simpleMessage(
      "Comparez le prix au kg, au L ou à l’unité entre formats",
    ),
    "everydayWeeksAndDays": MessageLookupByLibrary.simpleMessage(
      "Semaines et jours",
    ),
    "everydayWeeksDays": m9,
    "everydayYearsMonths": m10,
    "everydayYouSave": MessageLookupByLibrary.simpleMessage("Vous économisez"),
    "followSystemTheme": MessageLookupByLibrary.simpleMessage(
      "Suivre l\'apparence du système",
    ),
    "followSystemThemeDescription": MessageLookupByLibrary.simpleMessage(
      "Bascule automatiquement entre vos thèmes clair et sombre choisis",
    ),
    "formulaAlternate": MessageLookupByLibrary.simpleMessage("Variante"),
    "formulaAlternateName": MessageLookupByLibrary.simpleMessage(
      "Nom du scénario alternatif",
    ),
    "formulaBaseline": MessageLookupByLibrary.simpleMessage("Base"),
    "formulaBaselineName": MessageLookupByLibrary.simpleMessage(
      "Nom du scénario de base",
    ),
    "formulaCopyComparison": MessageLookupByLibrary.simpleMessage(
      "Copier la comparaison",
    ),
    "formulaCustomize": MessageLookupByLibrary.simpleMessage(
      "Personnaliser libellés et scénarios",
    ),
    "formulaDelete": MessageLookupByLibrary.simpleMessage(
      "Supprimer la formule",
    ),
    "formulaDeleteMessage": MessageLookupByLibrary.simpleMessage(
      "Supprimer cette formule enregistrée ?",
    ),
    "formulaDifference": MessageLookupByLibrary.simpleMessage(
      "Différence (variante − base)",
    ),
    "formulaDuplicate": MessageLookupByLibrary.simpleMessage(
      "Dupliquer la formule",
    ),
    "formulaEdit": MessageLookupByLibrary.simpleMessage("Modifier la formule"),
    "formulaEmpty": MessageLookupByLibrary.simpleMessage(
      "Aucune formule enregistrée.",
    ),
    "formulaExampleBmi": MessageLookupByLibrary.simpleMessage("IMC"),
    "formulaExampleCompound": MessageLookupByLibrary.simpleMessage(
      "Intérêts composés",
    ),
    "formulaExampleDiscount": MessageLookupByLibrary.simpleMessage(
      "Prix remisé",
    ),
    "formulaExampleFuel": MessageLookupByLibrary.simpleMessage(
      "Coût de carburant",
    ),
    "formulaExampleLoan": MessageLookupByLibrary.simpleMessage(
      "Mensualité de prêt",
    ),
    "formulaExampleMargin": MessageLookupByLibrary.simpleMessage(
      "Marge bénéficiaire (%)",
    ),
    "formulaExampleOrderTotal": MessageLookupByLibrary.simpleMessage(
      "Total de commande",
    ),
    "formulaExampleTax": MessageLookupByLibrary.simpleMessage("Prix TTC"),
    "formulaExamples": MessageLookupByLibrary.simpleMessage(
      "Exemples de formules",
    ),
    "formulaExpression": MessageLookupByLibrary.simpleMessage("Expression"),
    "formulaExpressionHint": MessageLookupByLibrary.simpleMessage(
      "Exemple : prix * quantite",
    ),
    "formulaInputLabel": MessageLookupByLibrary.simpleMessage(
      "Libellé d\'entrée",
    ),
    "formulaInputUnit": MessageLookupByLibrary.simpleMessage("Unité"),
    "formulaInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Saisissez une expression valide.",
    ),
    "formulaInvalidInput": MessageLookupByLibrary.simpleMessage(
      "Saisissez un nombre valide.",
    ),
    "formulaInvalidName": MessageLookupByLibrary.simpleMessage(
      "Saisissez un nom de formule.",
    ),
    "formulaLimitReached": MessageLookupByLibrary.simpleMessage(
      "Vous pouvez enregistrer jusqu\'à 30 formules.",
    ),
    "formulaMoveDown": MessageLookupByLibrary.simpleMessage("Descendre"),
    "formulaMoveUp": MessageLookupByLibrary.simpleMessage("Monter"),
    "formulaName": MessageLookupByLibrary.simpleMessage("Nom de la formule"),
    "formulaNamedDifference": m11,
    "formulaNew": MessageLookupByLibrary.simpleMessage("Nouvelle formule"),
    "formulaNoResult": MessageLookupByLibrary.simpleMessage("Aucun résultat"),
    "formulaSave": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "formulaSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible d\'enregistrer les formules.",
    ),
    "formulaSearch": MessageLookupByLibrary.simpleMessage(
      "Rechercher des formules",
    ),
    "formulaTooManyInputs": MessageLookupByLibrary.simpleMessage(
      "Utilisez au maximum 12 entrées nommées.",
    ),
    "graphExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Saisissez une fonction de x, comme x^2 − 4.",
    ),
    "graphFindIntersection": MessageLookupByLibrary.simpleMessage(
      "Intersection",
    ),
    "graphFindRoot": MessageLookupByLibrary.simpleMessage("Trouver une racine"),
    "graphIntersectionNotFound": MessageLookupByLibrary.simpleMessage(
      "Aucune intersection trouvée sur cet intervalle.",
    ),
    "graphIntersectionResult": MessageLookupByLibrary.simpleMessage(
      "Intersection approximative",
    ),
    "graphInvalidRange": MessageLookupByLibrary.simpleMessage(
      "Saisissez un intervalle fini avec minimum inférieur au maximum.",
    ),
    "graphInvalidVariables": MessageLookupByLibrary.simpleMessage(
      "Utilisez x et la réponse précédente (Ans) comme variables.",
    ),
    "graphKeyPoints": MessageLookupByLibrary.simpleMessage("Points clés"),
    "graphMaximum": MessageLookupByLibrary.simpleMessage("Maximum"),
    "graphMinimum": MessageLookupByLibrary.simpleMessage("Minimum"),
    "graphNoValues": MessageLookupByLibrary.simpleMessage(
      "La fonction n\'a aucune valeur finie sur cet intervalle.",
    ),
    "graphPlot": MessageLookupByLibrary.simpleMessage("Tracer"),
    "graphPlotHint": MessageLookupByLibrary.simpleMessage(
      "Touchez ou faites glisser sur la courbe pour lire les valeurs.",
    ),
    "graphResetView": MessageLookupByLibrary.simpleMessage(
      "Réinitialiser la vue",
    ),
    "graphRootNeedsBracket": MessageLookupByLibrary.simpleMessage(
      "Choisissez un intervalle de signes opposés aux bornes ou avec une racine sur une borne.",
    ),
    "graphRootNotFound": MessageLookupByLibrary.simpleMessage(
      "Impossible de confirmer une racine. Essayez un intervalle plus petit où la fonction est continue.",
    ),
    "graphRootResult": MessageLookupByLibrary.simpleMessage(
      "Racine approximative",
    ),
    "graphSecondFunction": MessageLookupByLibrary.simpleMessage(
      "Seconde fonction g(x) (optionnel)",
    ),
    "graphUndefined": MessageLookupByLibrary.simpleMessage("Indéfini"),
    "graphValueTable": MessageLookupByLibrary.simpleMessage(
      "Tableau de valeurs",
    ),
    "graphXMax": MessageLookupByLibrary.simpleMessage("x maximum"),
    "graphXMin": MessageLookupByLibrary.simpleMessage("x minimum"),
    "graphYIntercept": MessageLookupByLibrary.simpleMessage(
      "Ordonnée à l\'origine",
    ),
    "graphZoomIn": MessageLookupByLibrary.simpleMessage("Zoomer"),
    "graphZoomOut": MessageLookupByLibrary.simpleMessage("Dézoomer"),
    "hapticFeedback": MessageLookupByLibrary.simpleMessage("Retour haptique"),
    "hapticFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "Vibrer lors de l\'utilisation des touches",
    ),
    "helpAndShortcuts": MessageLookupByLibrary.simpleMessage(
      "Astuces et raccourcis",
    ),
    "helpBasics": MessageLookupByLibrary.simpleMessage(
      "Utiliser la calculatrice",
    ),
    "helpConverter": MessageLookupByLibrary.simpleMessage(
      "Choisissez Convertisseur d\'unités dans Outils du quotidien, saisissez une valeur et renvoyez le résultat vers la calculatrice.",
    ),
    "helpCopy": MessageLookupByLibrary.simpleMessage(
      "Touchez le résultat pour copier le nombre. Après =, utilisez le bouton copier à côté de l\'équation pour copier tout le calcul.",
    ),
    "helpCopyHistory": MessageLookupByLibrary.simpleMessage(
      "Utilisez Copier tout l\'historique ou Copier les résultats filtrés en texte brut. Choisissez Copier en TSV pour coller dans un tableur.",
    ),
    "helpEditOperands": MessageLookupByLibrary.simpleMessage(
      "Touchez l\'un des nombres au-dessus de l\'écran principal pour le corriger. Utilisez le bouton copier à côté d\'une équation terminée.",
    ),
    "helpEverydayTools": MessageLookupByLibrary.simpleMessage(
      "Ouvrez Outils du quotidien depuis la barre d\'outils pour partager l\'addition, comparer les prix unitaires ou convertir des unités.",
    ),
    "helpHistory": MessageLookupByLibrary.simpleMessage(
      "L\'historique conserve jusqu\'à 100 calculs. Touchez une entrée pour réutiliser le résultat ou choisissez Modifier le calcul. Balayez pour supprimer puis touchez Annuler.",
    ),
    "helpKeyboard": MessageLookupByLibrary.simpleMessage("Raccourcis clavier"),
    "helpPaste": MessageLookupByLibrary.simpleMessage(
      "Coller accepte un seul nombre fini, y compris avec séparateurs de milliers ou notation scientifique. Les expressions et autres textes sont rejetés.",
    ),
    "helpPercent": MessageLookupByLibrary.simpleMessage(
      "Utilisez + ou − avec % pour ajuster une valeur d\'un pourcentage. Par exemple, 200 + 10% = 220.",
    ),
    "helpPremiumFormulas": MessageLookupByLibrary.simpleMessage(
      "Ouvrez une formule enregistrée pour comparer des scénarios. Choisissez Modifier la formule pour personnaliser l\'expression, les libellés ou les unités.",
    ),
    "helpPremiumScientific": MessageLookupByLibrary.simpleMessage(
      "Choisissez Degrés ou Radians dans la calculatrice scientifique avant d\'utiliser les fonctions trigonométriques.",
    ),
    "helpPremiumShortcut": MessageLookupByLibrary.simpleMessage(
      "Touchez Outils Premium dans la barre d\'outils pour ouvrir n\'importe quel outil Premium.",
    ),
    "helpScientificAdvanced": MessageLookupByLibrary.simpleMessage(
      "Utilisez Ans pour réutiliser le dernier résultat, EXP pour saisir un exposant et ENG pour changer le format. Ouvrez Graphique pour tracer une fonction, voir le tableau de valeurs ou trouver une racine.",
    ),
    "helpUndo": MessageLookupByLibrary.simpleMessage(
      "Utilisez Annuler pour restaurer une saisie récente. Secouer pour annuler et le retour haptique se règlent dans Paramètres de saisie.",
    ),
    "highContrast": MessageLookupByLibrary.simpleMessage("Contraste élevé"),
    "highContrastDescription": MessageLookupByLibrary.simpleMessage(
      "Renforce le contraste des chiffres et des boutons tout en conservant votre thème.",
    ),
    "history": MessageLookupByLibrary.simpleMessage("Historique"),
    "historyAverage": m12,
    "historyCalculationName": MessageLookupByLibrary.simpleMessage(
      "Nom du calcul",
    ),
    "historyCopyAsTsv": MessageLookupByLibrary.simpleMessage("Copier en TSV"),
    "historyDeleted": MessageLookupByLibrary.simpleMessage("Calcul supprimé"),
    "historyEarlier": MessageLookupByLibrary.simpleMessage("Plus ancien"),
    "historyEditCalculation": MessageLookupByLibrary.simpleMessage(
      "Modifier le calcul",
    ),
    "historyEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Les calculs terminés s’affichent ici pour être recherchés, épinglés ou réutilisés.",
    ),
    "historyEntryActions": MessageLookupByLibrary.simpleMessage(
      "Actions du calcul",
    ),
    "historyExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Essayez (2 + 3) × 4 ou 200 + 10%.",
    ),
    "historyInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Saisissez une expression arithmétique valide.",
    ),
    "historyNameCalculation": MessageLookupByLibrary.simpleMessage(
      "Nommer le calcul",
    ),
    "historyNameTooLong": MessageLookupByLibrary.simpleMessage(
      "Utilisez un nom plus court.",
    ),
    "historyPinCalculation": MessageLookupByLibrary.simpleMessage(
      "Épingler le calcul",
    ),
    "historyPinLimit": MessageLookupByLibrary.simpleMessage(
      "Vous pouvez épingler jusqu\'à 25 calculs.",
    ),
    "historyPinned": MessageLookupByLibrary.simpleMessage("Épinglés"),
    "historyPinnedOnly": MessageLookupByLibrary.simpleMessage(
      "Épinglés uniquement",
    ),
    "historyRenameCalculation": MessageLookupByLibrary.simpleMessage(
      "Renommer le calcul",
    ),
    "historyToday": MessageLookupByLibrary.simpleMessage("Aujourd\'hui"),
    "historyUnpinCalculation": MessageLookupByLibrary.simpleMessage(
      "Désépingler le calcul",
    ),
    "historyUseAverage": MessageLookupByLibrary.simpleMessage("Utiliser moy."),
    "historyUseSum": MessageLookupByLibrary.simpleMessage("Utiliser la somme"),
    "historyVisibleSum": m13,
    "historyYesterday": MessageLookupByLibrary.simpleMessage("Hier"),
    "increasePeople": MessageLookupByLibrary.simpleMessage(
      "Augmenter le nombre de personnes",
    ),
    "inputSettings": MessageLookupByLibrary.simpleMessage(
      "Paramètres de saisie",
    ),
    "invalidPaste": MessageLookupByLibrary.simpleMessage(
      "Copiez un nombre valide à coller.",
    ),
    "keypadDone": MessageLookupByLibrary.simpleMessage("Terminé"),
    "keypadNext": MessageLookupByLibrary.simpleMessage("Suivant"),
    "lightTheme": MessageLookupByLibrary.simpleMessage("Thème clair"),
    "linkCopied": m14,
    "memoryAdd": MessageLookupByLibrary.simpleMessage("Ajouter à la mémoire"),
    "memoryBar": MessageLookupByLibrary.simpleMessage("Touches mémoire"),
    "memoryBarDescription": MessageLookupByLibrary.simpleMessage(
      "Affiche MC, MR, M+ et M− au-dessus du clavier",
    ),
    "memoryClear": MessageLookupByLibrary.simpleMessage("Effacer la mémoire"),
    "memoryRecall": MessageLookupByLibrary.simpleMessage("Rappeler la mémoire"),
    "memoryStore": MessageLookupByLibrary.simpleMessage(
      "Enregistrer en mémoire",
    ),
    "memorySubtract": MessageLookupByLibrary.simpleMessage(
      "Soustraire de la mémoire",
    ),
    "multiply": MessageLookupByLibrary.simpleMessage("Multiplier"),
    "noCalculationsYet": MessageLookupByLibrary.simpleMessage(
      "Aucun calcul pour le moment",
    ),
    "noHistoryMatches": MessageLookupByLibrary.simpleMessage(
      "Aucun calcul correspondant",
    ),
    "operandChanged": MessageLookupByLibrary.simpleMessage(
      "Le calcul a changé. Fermez cette fenêtre et touchez à nouveau le nombre.",
    ),
    "pasteNumber": MessageLookupByLibrary.simpleMessage("Coller un nombre"),
    "pasted": MessageLookupByLibrary.simpleMessage("Nombre collé"),
    "percent": MessageLookupByLibrary.simpleMessage("Pourcentage"),
    "premium": MessageLookupByLibrary.simpleMessage("SwiftSum Premium"),
    "premiumActive": MessageLookupByLibrary.simpleMessage("Premium est actif."),
    "premiumAdFree": MessageLookupByLibrary.simpleMessage(
      "Calculatrice sans publicité",
    ),
    "premiumBuy": MessageLookupByLibrary.simpleMessage("Acheter Premium"),
    "premiumCheckPrice": MessageLookupByLibrary.simpleMessage(
      "Voir le prix sur l\'App Store",
    ),
    "premiumCheckPriceGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Voir le prix sur Google Play",
    ),
    "premiumFailed": MessageLookupByLibrary.simpleMessage(
      "L\'App Store n\'a pas pu traiter la demande. Réessayez.",
    ),
    "premiumFailedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Google Play n\'a pas pu traiter la demande. Réessayez.",
    ),
    "premiumFormulasDescription": MessageLookupByLibrary.simpleMessage(
      "Enregistrez vos formules et comparez deux jeux de valeurs",
    ),
    "premiumGraphDescription": MessageLookupByLibrary.simpleMessage(
      "Tracez une ou deux fonctions, trouvez racines et intersections",
    ),
    "premiumNotPurchased": MessageLookupByLibrary.simpleMessage(
      "Aucun achat Premium trouvé pour ce compte Apple.",
    ),
    "premiumNotPurchasedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Aucun achat Premium trouvé pour ce compte Google.",
    ),
    "premiumOffer": MessageLookupByLibrary.simpleMessage(
      "Un achat unique débloque tous les outils et supprime les publicités.",
    ),
    "premiumOfferToolsOnly": MessageLookupByLibrary.simpleMessage(
      "Un achat unique débloque tous les outils.",
    ),
    "premiumPending": MessageLookupByLibrary.simpleMessage(
      "L\'achat est en attente d\'approbation.",
    ),
    "premiumPreview": MessageLookupByLibrary.simpleMessage("Aperçu"),
    "premiumPreviewHint": MessageLookupByLibrary.simpleMessage(
      "Touchez un outil pour en voir un aperçu.",
    ),
    "premiumProgrammerDescription": MessageLookupByLibrary.simpleMessage(
      "Convertissez entre HEX, DEC, OCT et BIN, avec opérations binaires",
    ),
    "premiumRestore": MessageLookupByLibrary.simpleMessage(
      "Restaurer les achats",
    ),
    "premiumRestored": MessageLookupByLibrary.simpleMessage(
      "Achat Premium restauré.",
    ),
    "premiumScientificDescription": MessageLookupByLibrary.simpleMessage(
      "Trigonométrie, logarithmes, puissances et fractions, avec un historique dédié",
    ),
    "premiumTools": MessageLookupByLibrary.simpleMessage("Outils Premium"),
    "premiumUnavailable": MessageLookupByLibrary.simpleMessage(
      "Premium est temporairement indisponible.",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Politique de confidentialité",
    ),
    "programmerBitwise": MessageLookupByLibrary.simpleMessage(
      "Opération binaire",
    ),
    "programmerInputBase": MessageLookupByLibrary.simpleMessage(
      "Base d\'entrée",
    ),
    "programmerMode": MessageLookupByLibrary.simpleMessage("Mode programmeur"),
    "programmerSecondValue": MessageLookupByLibrary.simpleMessage(
      "Second entier",
    ),
    "programmerValue": MessageLookupByLibrary.simpleMessage("Entier"),
    "rateApp": MessageLookupByLibrary.simpleMessage("Noter l\'app"),
    "redo": MessageLookupByLibrary.simpleMessage("Rétablir"),
    "repeatEquals": MessageLookupByLibrary.simpleMessage("Répéter égal"),
    "repeatEqualsDescription": MessageLookupByLibrary.simpleMessage(
      "Appuyer à nouveau sur = répète la dernière opération",
    ),
    "reusableFormulas": MessageLookupByLibrary.simpleMessage(
      "Formules réutilisables",
    ),
    "reuseResult": MessageLookupByLibrary.simpleMessage("Utiliser ce résultat"),
    "roundUpPerPerson": MessageLookupByLibrary.simpleMessage(
      "Arrondir à l\'entier supérieur par personne",
    ),
    "scientificArgumentSeparator": MessageLookupByLibrary.simpleMessage(
      "Séparateur d\'arguments",
    ),
    "scientificCalculator": MessageLookupByLibrary.simpleMessage(
      "Calculatrice scientifique",
    ),
    "scientificCloseParenthesis": MessageLookupByLibrary.simpleMessage(
      "Parenthèse fermante",
    ),
    "scientificDegrees": MessageLookupByLibrary.simpleMessage("Degrés"),
    "scientificDivideByZero": MessageLookupByLibrary.simpleMessage(
      "Remplacez le diviseur par une valeur non nulle.",
    ),
    "scientificDomainError": MessageLookupByLibrary.simpleMessage(
      "Vérifiez les valeurs autorisées pour cette opération.",
    ),
    "scientificEngineeringNotation": MessageLookupByLibrary.simpleMessage(
      "Notation ingénieur",
    ),
    "scientificErrorPosition": m15,
    "scientificEvaluate": MessageLookupByLibrary.simpleMessage("Calculer"),
    "scientificExponentEntry": MessageLookupByLibrary.simpleMessage(
      "Exposant scientifique",
    ),
    "scientificExpression": MessageLookupByLibrary.simpleMessage("Expression"),
    "scientificExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Utilisez * pour multiplier. Essayez 2 * sin(30) + sqrt(9).",
    ),
    "scientificFactorial": MessageLookupByLibrary.simpleMessage("Factorielle"),
    "scientificFraction": MessageLookupByLibrary.simpleMessage("Fraction"),
    "scientificGraph": MessageLookupByLibrary.simpleMessage("Graphique"),
    "scientificHideKeyboard": MessageLookupByLibrary.simpleMessage(
      "Masquer le clavier système",
    ),
    "scientificHistory": MessageLookupByLibrary.simpleMessage(
      "Historique scientifique",
    ),
    "scientificInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Saisissez une expression valide avec un résultat fini.",
    ),
    "scientificMissingParen": MessageLookupByLibrary.simpleMessage(
      "Ajoutez une parenthèse fermante.",
    ),
    "scientificNoAnswer": MessageLookupByLibrary.simpleMessage(
      "Calculez d\'abord un résultat avant d\'utiliser Ans.",
    ),
    "scientificOpenParenthesis": MessageLookupByLibrary.simpleMessage(
      "Parenthèse ouvrante",
    ),
    "scientificOverflow": MessageLookupByLibrary.simpleMessage(
      "Le résultat dépasse la plage prise en charge.",
    ),
    "scientificPower": MessageLookupByLibrary.simpleMessage("Puissance"),
    "scientificPreview": MessageLookupByLibrary.simpleMessage("Aperçu"),
    "scientificPreviousAnswer": MessageLookupByLibrary.simpleMessage(
      "Réponse précédente",
    ),
    "scientificRadians": MessageLookupByLibrary.simpleMessage("Radians"),
    "scientificResult": MessageLookupByLibrary.simpleMessage("Résultat"),
    "scientificShowKeyboard": MessageLookupByLibrary.simpleMessage(
      "Afficher le clavier système",
    ),
    "scientificSyntaxError": MessageLookupByLibrary.simpleMessage(
      "Vérifiez l\'expression près du curseur.",
    ),
    "scientificTooDeep": MessageLookupByLibrary.simpleMessage(
      "Utilisez moins d\'opérations imbriquées.",
    ),
    "scientificTooLong": MessageLookupByLibrary.simpleMessage(
      "Raccourcissez l\'expression.",
    ),
    "scientificUnknownFunction": m16,
    "scientificUnknownVariable": m17,
    "searchHistory": MessageLookupByLibrary.simpleMessage(
      "Rechercher dans l\'historique",
    ),
    "sendFeedback": MessageLookupByLibrary.simpleMessage(
      "Envoyer un commentaire",
    ),
    "sendFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "Signaler un problème ou proposer une idée par e-mail",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Réglages"),
    "shakeToUndo": MessageLookupByLibrary.simpleMessage("Secouer pour annuler"),
    "shakeToUndoDescription": MessageLookupByLibrary.simpleMessage(
      "Annuler la dernière saisie en secouant le téléphone",
    ),
    "shortcutBackspace": MessageLookupByLibrary.simpleMessage(
      "Supprimer le dernier chiffre",
    ),
    "shortcutClear": MessageLookupByLibrary.simpleMessage("Effacer la saisie"),
    "shortcutEquals": MessageLookupByLibrary.simpleMessage("Calculer"),
    "shortcutHistory": MessageLookupByLibrary.simpleMessage(
      "Afficher/masquer l\'historique",
    ),
    "shortcutNumbers": MessageLookupByLibrary.simpleMessage(
      "Chiffres et pavé numérique",
    ),
    "shortcutOperators": MessageLookupByLibrary.simpleMessage(
      "Addition, soustraction, multiplication, division, pourcentage et séparateur décimal",
    ),
    "shortcutPaste": MessageLookupByLibrary.simpleMessage("Coller un nombre"),
    "shortcutRedo": MessageLookupByLibrary.simpleMessage("Rétablir la saisie"),
    "shortcutTools": MessageLookupByLibrary.simpleMessage(
      "Ouvrir les outils du quotidien",
    ),
    "shortcutUndo": MessageLookupByLibrary.simpleMessage("Annuler la saisie"),
    "soundEffects": MessageLookupByLibrary.simpleMessage("Son des touches"),
    "soundEffectsDescription": MessageLookupByLibrary.simpleMessage(
      "Émet un léger clic lors de l\'appui sur les touches",
    ),
    "statsAppendDisplay": m18,
    "statsCount": MessageLookupByLibrary.simpleMessage("Effectif"),
    "statsEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Saisissez ou collez des nombres ci-dessus pour voir les statistiques.",
    ),
    "statsInputHint": m19,
    "statsInputLabel": MessageLookupByLibrary.simpleMessage(
      "Nombres (séparés par virgule, espace ou ligne)",
    ),
    "statsInputLabelSemicolon": MessageLookupByLibrary.simpleMessage(
      "Nombres (séparés par point-virgule, espace ou ligne)",
    ),
    "statsMean": MessageLookupByLibrary.simpleMessage("Moyenne"),
    "statsMedian": MessageLookupByLibrary.simpleMessage("Médiane"),
    "statsMinMax": MessageLookupByLibrary.simpleMessage("Min / Max"),
    "statsSampleValues": MessageLookupByLibrary.simpleMessage("Exemple"),
    "statsStdDev": MessageLookupByLibrary.simpleMessage("Écart-type (σ)"),
    "statsSum": MessageLookupByLibrary.simpleMessage("Somme"),
    "subtract": MessageLookupByLibrary.simpleMessage("Soustraire"),
    "theme": MessageLookupByLibrary.simpleMessage("Thème"),
    "themeActiveLabel": m20,
    "themeFilterAll": MessageLookupByLibrary.simpleMessage("Tous"),
    "themeFilterDark": MessageLookupByLibrary.simpleMessage("Sombre"),
    "themeFilterLight": MessageLookupByLibrary.simpleMessage("Clair"),
    "thousandsSeparator": MessageLookupByLibrary.simpleMessage(
      "Séparateur de milliers",
    ),
    "thousandsSeparatorDescription": m21,
    "undo": MessageLookupByLibrary.simpleMessage("Annuler"),
    "unitConverter": MessageLookupByLibrary.simpleMessage(
      "Convertisseur d\'unités",
    ),
    "unitConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "Longueur, masse, volume, temp., surface, vitesse, données, temps, énergie et pression",
    ),
    "useCurrentDisplay": m22,
    "version": MessageLookupByLibrary.simpleMessage("Version"),
  };
}
