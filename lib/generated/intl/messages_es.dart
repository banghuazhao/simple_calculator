// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a es locale. All the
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
  String get localeName => 'es';

  static String m0(date) => "Tipos incluidos, del ${date}";

  static String m1(date) => "Tipos del ${date}";

  static String m2(item) => "${item} es la mejor opción.";

  static String m3(letter) => "Artículo ${letter}";

  static String m4(amount) => "1 persona paga ${amount}";

  static String m5(people, amount) => "${people} personas pagan ${amount}";

  static String m6(percent, savings, unit) =>
      "Ahorra ${percent}% (${savings} por ${unit})";

  static String m7(time) => "Ahorra ${time}";

  static String m8(price, unit) => "${price} por ${unit}";

  static String m9(weeks, days) =>
      "${Intl.plural(weeks, one: '1 semana', other: '${weeks} semanas')} ${Intl.plural(days, one: '1 día', other: '${days} días')}";

  static String m10(years, months) => "${years} a ${months} m";

  static String m11(alternate, baseline) =>
      "Diferencia (${alternate} − ${baseline})";

  static String m12(average) => "Prom.: ${average}";

  static String m13(count, total) => "Suma (${count}): ${total}";

  static String m14(address) => "No se pudo abrir aquí. Se copió ${address}";

  static String m15(message, position) => "${message} (carácter ${position})";

  static String m16(name) => "La función ${name} es desconocida.";

  static String m17(name) => "Sustituye ${name} por un número o Ans.";

  static String m18(value) => "Añadir pantalla (${value})";

  static String m19(example) => "p. ej. ${example}";

  static String m20(name) => "Activo: ${name}";

  static String m21(example) =>
      "Agrupa dígitos en números grandes, como ${example}";

  static String m22(value) => "Usar pantalla (${value})";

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
      "¿Cómo cambiar de nivel?",
    ),
    "How_to_change_level_explain": MessageLookupByLibrary.simpleMessage(
      "Puedes cambiar de nivel tocando los botones izquierdo o derecho antes de empezar o tras pulsar Reiniciar.",
    ),
    "Image_Guru": MessageLookupByLibrary.simpleMessage("Image Guru"),
    "Instant_Face": MessageLookupByLibrary.simpleMessage("Instant Face"),
    "Minesweeper_Go": MessageLookupByLibrary.simpleMessage("Minesweeper Go"),
    "More": MessageLookupByLibrary.simpleMessage("Más"),
    "MoreApps": MessageLookupByLibrary.simpleMessage("Más aplicaciones"),
    "Onlynote": MessageLookupByLibrary.simpleMessage("Onlynote"),
    "Relaxing_Up": MessageLookupByLibrary.simpleMessage("Relaxing Up"),
    "Saving_Ambulance": MessageLookupByLibrary.simpleMessage(
      "Saving Ambulance",
    ),
    "Shows": MessageLookupByLibrary.simpleMessage("Shows"),
    "Simple_Calculator": MessageLookupByLibrary.simpleMessage(
      "Calculadora simple",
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
      "Ayuda e información",
    ),
    "adPrivacyOptions": MessageLookupByLibrary.simpleMessage(
      "Opciones de privacidad de anuncios",
    ),
    "adPrivacyUnavailable": MessageLookupByLibrary.simpleMessage(
      "No se pudieron abrir las opciones de privacidad. Comprueba tu conexión e inténtalo de nuevo.",
    ),
    "add": MessageLookupByLibrary.simpleMessage("Sumar"),
    "allClear": MessageLookupByLibrary.simpleMessage("Borrar todo"),
    "alwaysOnTop": MessageLookupByLibrary.simpleMessage(
      "Mantener ventana siempre visible",
    ),
    "alwaysOnTopDescription": MessageLookupByLibrary.simpleMessage(
      "Mantiene SwiftSum por encima de otras ventanas en macOS",
    ),
    "background_music": MessageLookupByLibrary.simpleMessage("Música de fondo"),
    "backspace": MessageLookupByLibrary.simpleMessage("Retroceso"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Copia de seguridad y restauración",
    ),
    "backupCopied": MessageLookupByLibrary.simpleMessage(
      "Copia JSON copiada al portapapeles.",
    ),
    "backupExport": MessageLookupByLibrary.simpleMessage("Exportar copia"),
    "backupExportDescription": MessageLookupByLibrary.simpleMessage(
      "Copia tu historial, fórmulas, temas y ajustes en formato JSON",
    ),
    "backupImport": MessageLookupByLibrary.simpleMessage("Importar copia"),
    "backupImportAction": MessageLookupByLibrary.simpleMessage("Restaurar"),
    "backupImportDescription": MessageLookupByLibrary.simpleMessage(
      "Restaura datos guardados desde una copia JSON",
    ),
    "backupImportFailed": MessageLookupByLibrary.simpleMessage(
      "JSON de copia no válido. No se realizaron cambios.",
    ),
    "backupImportSuccess": MessageLookupByLibrary.simpleMessage(
      "Copia restaurada.",
    ),
    "backupPasteHint": MessageLookupByLibrary.simpleMessage(
      "Pega la copia JSON de SwiftSum",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "changeSign": MessageLookupByLibrary.simpleMessage("Cambiar signo"),
    "clear": MessageLookupByLibrary.simpleMessage("Borrar"),
    "clearAllHistory": MessageLookupByLibrary.simpleMessage("Borrar todo"),
    "clearEntry": MessageLookupByLibrary.simpleMessage("Borrar entrada"),
    "clearHistoryMessage": MessageLookupByLibrary.simpleMessage(
      "Esto eliminará todos los cálculos guardados.",
    ),
    "clearHistoryTitle": MessageLookupByLibrary.simpleMessage(
      "¿Borrar historial?",
    ),
    "clearInput": MessageLookupByLibrary.simpleMessage("Borrar entrada"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Borrar búsqueda"),
    "clipboardUnavailable": MessageLookupByLibrary.simpleMessage(
      "El portapapeles no está disponible. Inténtalo de nuevo.",
    ),
    "commaDecimal": MessageLookupByLibrary.simpleMessage(
      "Coma como separador decimal",
    ),
    "commaDecimalDescription": MessageLookupByLibrary.simpleMessage(
      "Usa coma para decimales, como 1.234,56",
    ),
    "converterAcre": MessageLookupByLibrary.simpleMessage("Acres"),
    "converterAllUnits": MessageLookupByLibrary.simpleMessage(
      "Todas las conversiones",
    ),
    "converterAmount": MessageLookupByLibrary.simpleMessage("Valor"),
    "converterArea": MessageLookupByLibrary.simpleMessage("Área"),
    "converterAtmosphere": MessageLookupByLibrary.simpleMessage("Atmósferas"),
    "converterBar": MessageLookupByLibrary.simpleMessage("Bares"),
    "converterBtu": MessageLookupByLibrary.simpleMessage("BTU"),
    "converterByte": MessageLookupByLibrary.simpleMessage("Bytes"),
    "converterCalorie": MessageLookupByLibrary.simpleMessage("Calorías"),
    "converterCelsius": MessageLookupByLibrary.simpleMessage("Celsius"),
    "converterCentimeter": MessageLookupByLibrary.simpleMessage("Centímetros"),
    "converterData": MessageLookupByLibrary.simpleMessage("Datos"),
    "converterDay": MessageLookupByLibrary.simpleMessage("Días"),
    "converterEnergy": MessageLookupByLibrary.simpleMessage("Energía"),
    "converterFahrenheit": MessageLookupByLibrary.simpleMessage("Fahrenheit"),
    "converterFoot": MessageLookupByLibrary.simpleMessage("Pies"),
    "converterFrom": MessageLookupByLibrary.simpleMessage("De"),
    "converterGigabyte": MessageLookupByLibrary.simpleMessage("Gigabytes"),
    "converterGram": MessageLookupByLibrary.simpleMessage("Gramos"),
    "converterHectare": MessageLookupByLibrary.simpleMessage("Hectáreas"),
    "converterHour": MessageLookupByLibrary.simpleMessage("Horas"),
    "converterInch": MessageLookupByLibrary.simpleMessage("Pulgadas"),
    "converterJoule": MessageLookupByLibrary.simpleMessage("Julios"),
    "converterKelvin": MessageLookupByLibrary.simpleMessage("Kelvin"),
    "converterKilobyte": MessageLookupByLibrary.simpleMessage("Kilobytes"),
    "converterKilocalorie": MessageLookupByLibrary.simpleMessage(
      "Kilocalorías",
    ),
    "converterKilogram": MessageLookupByLibrary.simpleMessage("Kilogramos"),
    "converterKilojoule": MessageLookupByLibrary.simpleMessage("Kilojulios"),
    "converterKilometer": MessageLookupByLibrary.simpleMessage("Kilómetros"),
    "converterKilopascal": MessageLookupByLibrary.simpleMessage("Kilopascales"),
    "converterKilowattHour": MessageLookupByLibrary.simpleMessage(
      "Kilovatios-hora",
    ),
    "converterKmPerHour": MessageLookupByLibrary.simpleMessage(
      "Kilómetros por hora",
    ),
    "converterKnot": MessageLookupByLibrary.simpleMessage("Nudos"),
    "converterLength": MessageLookupByLibrary.simpleMessage("Longitud"),
    "converterLiter": MessageLookupByLibrary.simpleMessage("Litros"),
    "converterMass": MessageLookupByLibrary.simpleMessage("Masa"),
    "converterMegabyte": MessageLookupByLibrary.simpleMessage("Megabytes"),
    "converterMeter": MessageLookupByLibrary.simpleMessage("Metros"),
    "converterMetersPerSecond": MessageLookupByLibrary.simpleMessage(
      "Metros por segundo",
    ),
    "converterMile": MessageLookupByLibrary.simpleMessage("Millas"),
    "converterMilesPerHour": MessageLookupByLibrary.simpleMessage(
      "Millas por hora",
    ),
    "converterMilligram": MessageLookupByLibrary.simpleMessage("Miligramos"),
    "converterMilliliter": MessageLookupByLibrary.simpleMessage("Mililitros"),
    "converterMillimeter": MessageLookupByLibrary.simpleMessage("Milímetros"),
    "converterMinute": MessageLookupByLibrary.simpleMessage("Minutos"),
    "converterMmHg": MessageLookupByLibrary.simpleMessage(
      "Milímetros de mercurio",
    ),
    "converterOunce": MessageLookupByLibrary.simpleMessage("Onzas"),
    "converterPinPair": MessageLookupByLibrary.simpleMessage(
      "Fijar par de unidades",
    ),
    "converterPinnedPairs": MessageLookupByLibrary.simpleMessage(
      "Accesos rápidos",
    ),
    "converterPound": MessageLookupByLibrary.simpleMessage("Libras"),
    "converterPressure": MessageLookupByLibrary.simpleMessage("Presión"),
    "converterPsi": MessageLookupByLibrary.simpleMessage("PSI"),
    "converterSecond": MessageLookupByLibrary.simpleMessage("Segundos"),
    "converterSpeed": MessageLookupByLibrary.simpleMessage("Velocidad"),
    "converterSquareCentimeter": MessageLookupByLibrary.simpleMessage(
      "Centímetros cuadrados",
    ),
    "converterSquareFoot": MessageLookupByLibrary.simpleMessage(
      "Pies cuadrados",
    ),
    "converterSquareInch": MessageLookupByLibrary.simpleMessage(
      "Pulgadas cuadradas",
    ),
    "converterSquareKilometer": MessageLookupByLibrary.simpleMessage(
      "Kilómetros cuadrados",
    ),
    "converterSquareMeter": MessageLookupByLibrary.simpleMessage(
      "Metros cuadrados",
    ),
    "converterSquareMile": MessageLookupByLibrary.simpleMessage(
      "Millas cuadradas",
    ),
    "converterSwap": MessageLookupByLibrary.simpleMessage(
      "Intercambiar unidades",
    ),
    "converterTablespoon": MessageLookupByLibrary.simpleMessage("Cucharadas"),
    "converterTeaspoon": MessageLookupByLibrary.simpleMessage("Cucharaditas"),
    "converterTemperature": MessageLookupByLibrary.simpleMessage("Temperatura"),
    "converterTerabyte": MessageLookupByLibrary.simpleMessage("Terabytes"),
    "converterTime": MessageLookupByLibrary.simpleMessage("Tiempo"),
    "converterTo": MessageLookupByLibrary.simpleMessage("A"),
    "converterTonne": MessageLookupByLibrary.simpleMessage(
      "Toneladas métricas",
    ),
    "converterUkFluidOunce": MessageLookupByLibrary.simpleMessage(
      "Onzas líquidas imperiales",
    ),
    "converterUkGallon": MessageLookupByLibrary.simpleMessage(
      "Galones imperiales",
    ),
    "converterUnpinPair": MessageLookupByLibrary.simpleMessage(
      "Desfijar par de unidades",
    ),
    "converterUsCup": MessageLookupByLibrary.simpleMessage("Tazas EE. UU."),
    "converterUsFluidOunce": MessageLookupByLibrary.simpleMessage(
      "Onzas líquidas EE. UU.",
    ),
    "converterUsGallon": MessageLookupByLibrary.simpleMessage(
      "Galones EE. UU.",
    ),
    "converterVolume": MessageLookupByLibrary.simpleMessage("Volumen"),
    "converterWattHour": MessageLookupByLibrary.simpleMessage("Vatios-hora"),
    "converterWeek": MessageLookupByLibrary.simpleMessage("Semanas"),
    "converterYard": MessageLookupByLibrary.simpleMessage("Yardas"),
    "copied": MessageLookupByLibrary.simpleMessage("Copiado"),
    "copyAllHistory": MessageLookupByLibrary.simpleMessage(
      "Copiar todo el historial",
    ),
    "copyCalculation": MessageLookupByLibrary.simpleMessage("Copiar cálculo"),
    "copyMatchingHistory": MessageLookupByLibrary.simpleMessage(
      "Copiar cálculos coincidentes",
    ),
    "copyResult": MessageLookupByLibrary.simpleMessage("Copiar resultado"),
    "copySummary": MessageLookupByLibrary.simpleMessage("Copiar resumen"),
    "currencyConverter": MessageLookupByLibrary.simpleMessage(
      "Conversor de divisas",
    ),
    "currencyConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "20 divisas con tipos diarios, también sin conexión",
    ),
    "currencyCustomRate": MessageLookupByLibrary.simpleMessage(
      "Tipo personalizado",
    ),
    "currencyCustomRateActive": MessageLookupByLibrary.simpleMessage(
      "Usando tipo personalizado",
    ),
    "currencyOfflineRates": m0,
    "currencyPinPair": MessageLookupByLibrary.simpleMessage(
      "Fijar par de divisas",
    ),
    "currencyPopularConversions": MessageLookupByLibrary.simpleMessage(
      "Otras divisas",
    ),
    "currencyRate": MessageLookupByLibrary.simpleMessage("Tipo de cambio"),
    "currencyRefreshFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudieron actualizar los tipos. Se usan los guardados.",
    ),
    "currencyRefreshRates": MessageLookupByLibrary.simpleMessage(
      "Actualizar tipos",
    ),
    "currencyRefreshSuccess": MessageLookupByLibrary.simpleMessage(
      "Tipos de cambio actualizados.",
    ),
    "currencyResetRate": MessageLookupByLibrary.simpleMessage(
      "Restablecer tipo",
    ),
    "currencyUnpinPair": MessageLookupByLibrary.simpleMessage(
      "Desfijar par de divisas",
    ),
    "currencyUpdatedAt": m1,
    "customTheme": MessageLookupByLibrary.simpleMessage("Tema personalizado"),
    "customThemeApply": MessageLookupByLibrary.simpleMessage(
      "Aplicar tema personalizado",
    ),
    "customThemeBackground": MessageLookupByLibrary.simpleMessage("Fondo"),
    "customThemeContrastGood": MessageLookupByLibrary.simpleMessage(
      "Contraste: cumple WCAG AA",
    ),
    "customThemeDescription": MessageLookupByLibrary.simpleMessage(
      "Crea tu propia paleta con verificación de contraste",
    ),
    "customThemeFunctionKeys": MessageLookupByLibrary.simpleMessage(
      "Teclas de función",
    ),
    "customThemeNumberKeys": MessageLookupByLibrary.simpleMessage(
      "Teclas numéricas",
    ),
    "customThemeOperatorKeys": MessageLookupByLibrary.simpleMessage(
      "Teclas de operación",
    ),
    "darkTheme": MessageLookupByLibrary.simpleMessage("Tema oscuro"),
    "decimalPoint": MessageLookupByLibrary.simpleMessage("Punto decimal"),
    "decreasePeople": MessageLookupByLibrary.simpleMessage("Reducir personas"),
    "deleteCalculation": MessageLookupByLibrary.simpleMessage(
      "Eliminar cálculo",
    ),
    "divide": MessageLookupByLibrary.simpleMessage("Dividir"),
    "editFirstOperand": MessageLookupByLibrary.simpleMessage(
      "Editar primer número",
    ),
    "editSecondOperand": MessageLookupByLibrary.simpleMessage(
      "Editar segundo número",
    ),
    "equals": MessageLookupByLibrary.simpleMessage("Igual"),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "everydayAbsoluteChange": MessageLookupByLibrary.simpleMessage("Cambio"),
    "everydayAddItem": MessageLookupByLibrary.simpleMessage("Añadir artículo"),
    "everydayAnnualRate": MessageLookupByLibrary.simpleMessage(
      "Tasa de interés anual (%)",
    ),
    "everydayBestValue": m2,
    "everydayBill": MessageLookupByLibrary.simpleMessage(
      "Importe de la cuenta",
    ),
    "everydayBillTotal": MessageLookupByLibrary.simpleMessage(
      "Total con propina",
    ),
    "everydayBusinessDays": MessageLookupByLibrary.simpleMessage(
      "Días laborables (lun–vie)",
    ),
    "everydayCategoryConverters": MessageLookupByLibrary.simpleMessage(
      "Conversión, viajes y datos",
    ),
    "everydayCategoryFinance": MessageLookupByLibrary.simpleMessage(
      "Finanzas y negocios",
    ),
    "everydayCategoryShopping": MessageLookupByLibrary.simpleMessage(
      "Compras y restaurantes",
    ),
    "everydayCompoundMonthly": MessageLookupByLibrary.simpleMessage("Mensual"),
    "everydayCompoundQuarterly": MessageLookupByLibrary.simpleMessage(
      "Trimestral",
    ),
    "everydayCompoundTab": MessageLookupByLibrary.simpleMessage(
      "Interés compuesto",
    ),
    "everydayCompoundYearly": MessageLookupByLibrary.simpleMessage("Anual"),
    "everydayCompoundingFrequency": MessageLookupByLibrary.simpleMessage(
      "Capitalización",
    ),
    "everydayCost": MessageLookupByLibrary.simpleMessage("Costo"),
    "everydayCostPerPerson": MessageLookupByLibrary.simpleMessage(
      "Costo por persona",
    ),
    "everydayCount": MessageLookupByLibrary.simpleMessage("Cantidad"),
    "everydayCountError": MessageLookupByLibrary.simpleMessage(
      "Introduce un número entero positivo.",
    ),
    "everydayCurrentCalculatorValue": MessageLookupByLibrary.simpleMessage(
      "Valor actual de la calculadora",
    ),
    "everydayDateAddTab": MessageLookupByLibrary.simpleMessage(
      "Sumar o restar",
    ),
    "everydayDateCalculator": MessageLookupByLibrary.simpleMessage(
      "Calculadora de fechas",
    ),
    "everydayDateCalculatorSubtitle": MessageLookupByLibrary.simpleMessage(
      "Días y días hábiles entre fechas o sumar/restar días",
    ),
    "everydayDateDifferenceTab": MessageLookupByLibrary.simpleMessage(
      "Entre fechas",
    ),
    "everydayDaysOffset": MessageLookupByLibrary.simpleMessage(
      "Días (negativo para restar)",
    ),
    "everydayDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "Descuento (%)",
    ),
    "everydayDiscountTax": MessageLookupByLibrary.simpleMessage(
      "Descuento e impuestos",
    ),
    "everydayDiscountTaxSubtitle": MessageLookupByLibrary.simpleMessage(
      "Descuentos acumulados más impuestos añadidos o incluidos",
    ),
    "everydayEach": MessageLookupByLibrary.simpleMessage("unidad"),
    "everydayEndDate": MessageLookupByLibrary.simpleMessage("Fecha final"),
    "everydayEqualPrice": MessageLookupByLibrary.simpleMessage(
      "Ambos artículos tienen el mismo precio unitario.",
    ),
    "everydayExtraDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "Descuento adicional (%)",
    ),
    "everydayExtraMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "Pago mensual adicional",
    ),
    "everydayFinalBalance": MessageLookupByLibrary.simpleMessage("Saldo final"),
    "everydayFinalPrice": MessageLookupByLibrary.simpleMessage("Precio final"),
    "everydayFromValue": MessageLookupByLibrary.simpleMessage("Valor inicial"),
    "everydayFuelEfficiency": MessageLookupByLibrary.simpleMessage(
      "Consumo de combustible",
    ),
    "everydayFuelNeeded": MessageLookupByLibrary.simpleMessage(
      "Combustible necesario",
    ),
    "everydayFuelPrice": MessageLookupByLibrary.simpleMessage(
      "Precio del combustible",
    ),
    "everydayFuelTrip": MessageLookupByLibrary.simpleMessage(
      "Combustible y costo de viaje",
    ),
    "everydayFuelTripSubtitle": MessageLookupByLibrary.simpleMessage(
      "Calcula combustible necesario, costo total y por pasajero",
    ),
    "everydayInterestEarned": MessageLookupByLibrary.simpleMessage(
      "Interés generado",
    ),
    "everydayInterestSaved": MessageLookupByLibrary.simpleMessage(
      "Intereses ahorrados",
    ),
    "everydayItemA": MessageLookupByLibrary.simpleMessage("Artículo A"),
    "everydayItemACheaper": MessageLookupByLibrary.simpleMessage(
      "El artículo A cuesta menos por unidad.",
    ),
    "everydayItemB": MessageLookupByLibrary.simpleMessage("Artículo B"),
    "everydayItemBCheaper": MessageLookupByLibrary.simpleMessage(
      "El artículo B cuesta menos por unidad.",
    ),
    "everydayItemLabel": m3,
    "everydayLoanCompound": MessageLookupByLibrary.simpleMessage(
      "Préstamos e interés",
    ),
    "everydayLoanCompoundSubtitle": MessageLookupByLibrary.simpleMessage(
      "Cuota mensual, ahorro por pago extra e interés compuesto",
    ),
    "everydayLoanTab": MessageLookupByLibrary.simpleMessage("Préstamo"),
    "everydayMargin": MessageLookupByLibrary.simpleMessage(
      "Margen de beneficio",
    ),
    "everydayMarginTab": MessageLookupByLibrary.simpleMessage("Margen"),
    "everydayMarkup": MessageLookupByLibrary.simpleMessage("Recargo"),
    "everydayMoneyError": MessageLookupByLibrary.simpleMessage(
      "Introduce un importe no negativo con hasta dos decimales.",
    ),
    "everydayMonthlyContribution": MessageLookupByLibrary.simpleMessage(
      "Aportación mensual",
    ),
    "everydayMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "Cuota mensual",
    ),
    "everydayNonnegativeError": MessageLookupByLibrary.simpleMessage(
      "Introduce un número no negativo.",
    ),
    "everydayOnePersonPays": m4,
    "everydayOriginalPrice": MessageLookupByLibrary.simpleMessage(
      "Precio original",
    ),
    "everydayPackCount": MessageLookupByLibrary.simpleMessage(
      "Número de paquetes",
    ),
    "everydayPackageSize": MessageLookupByLibrary.simpleMessage(
      "Tamaño del paquete",
    ),
    "everydayPassengers": MessageLookupByLibrary.simpleMessage("Pasajeros"),
    "everydayPayoffTime": MessageLookupByLibrary.simpleMessage(
      "Tiempo de pago",
    ),
    "everydayPeople": MessageLookupByLibrary.simpleMessage(
      "Número de personas",
    ),
    "everydayPeoplePay": m5,
    "everydayPerPerson": MessageLookupByLibrary.simpleMessage("Por persona"),
    "everydayPercentChange": MessageLookupByLibrary.simpleMessage(
      "Cambio porcentual",
    ),
    "everydayPercentChangeTab": MessageLookupByLibrary.simpleMessage("Cambio"),
    "everydayPercentTools": MessageLookupByLibrary.simpleMessage(
      "Cambio porcentual y margen",
    ),
    "everydayPercentToolsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Cambio porcentual, recargo y margen de beneficio",
    ),
    "everydayPreTaxAmount": MessageLookupByLibrary.simpleMessage(
      "Precio sin impuesto",
    ),
    "everydayPrice": MessageLookupByLibrary.simpleMessage("Precio"),
    "everydayPrincipal": MessageLookupByLibrary.simpleMessage(
      "Importe del préstamo",
    ),
    "everydayProfit": MessageLookupByLibrary.simpleMessage("Beneficio"),
    "everydayQuickStats": MessageLookupByLibrary.simpleMessage(
      "Estadísticas rápidas y promedio",
    ),
    "everydayQuickStatsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Suma, media, mediana, mín./máx. y desviación estándar",
    ),
    "everydayRemoveItem": MessageLookupByLibrary.simpleMessage(
      "Eliminar artículo",
    ),
    "everydayResultDate": MessageLookupByLibrary.simpleMessage(
      "Fecha resultante",
    ),
    "everydaySavesPercent": m6,
    "everydaySellingPrice": MessageLookupByLibrary.simpleMessage(
      "Precio de venta",
    ),
    "everydaySizeError": MessageLookupByLibrary.simpleMessage(
      "Introduce un valor mayor que cero.",
    ),
    "everydayStartDate": MessageLookupByLibrary.simpleMessage(
      "Fecha de inicio",
    ),
    "everydayStartingBalance": MessageLookupByLibrary.simpleMessage(
      "Saldo inicial",
    ),
    "everydayTaxAddMode": MessageLookupByLibrary.simpleMessage(
      "Sumar impuesto",
    ),
    "everydayTaxAmount": MessageLookupByLibrary.simpleMessage(
      "Importe de impuestos",
    ),
    "everydayTaxInclusiveMode": MessageLookupByLibrary.simpleMessage(
      "Impuesto incluido",
    ),
    "everydayTaxPercent": MessageLookupByLibrary.simpleMessage("Impuesto (%)"),
    "everydayTermYears": MessageLookupByLibrary.simpleMessage("Plazo (años)"),
    "everydayTimeSaved": m7,
    "everydayTipAmount": MessageLookupByLibrary.simpleMessage(
      "Importe de la propina",
    ),
    "everydayTipPercent": MessageLookupByLibrary.simpleMessage("Propina (%)"),
    "everydayTipSplitter": MessageLookupByLibrary.simpleMessage(
      "Propina y división de cuenta",
    ),
    "everydayTipSplitterSubtitle": MessageLookupByLibrary.simpleMessage(
      "Divide cuentas, añade propina y redondea por persona",
    ),
    "everydayToValue": MessageLookupByLibrary.simpleMessage("Valor final"),
    "everydayTools": MessageLookupByLibrary.simpleMessage(
      "Herramientas diarias",
    ),
    "everydayTotalContributions": MessageLookupByLibrary.simpleMessage(
      "Total aportado",
    ),
    "everydayTotalDays": MessageLookupByLibrary.simpleMessage("Días totales"),
    "everydayTotalInterest": MessageLookupByLibrary.simpleMessage(
      "Interés total",
    ),
    "everydayTotalPayment": MessageLookupByLibrary.simpleMessage("Pago total"),
    "everydayTripDistance": MessageLookupByLibrary.simpleMessage(
      "Distancia del viaje",
    ),
    "everydayTripTotalCost": MessageLookupByLibrary.simpleMessage(
      "Costo total del viaje",
    ),
    "everydayUnitCost": m8,
    "everydayUnitPrice": MessageLookupByLibrary.simpleMessage(
      "Comparación de precio unitario",
    ),
    "everydayUnitPriceSubtitle": MessageLookupByLibrary.simpleMessage(
      "Compara el precio por kg, L o unidad entre envases",
    ),
    "everydayWeeksAndDays": MessageLookupByLibrary.simpleMessage(
      "Semanas y días",
    ),
    "everydayWeeksDays": m9,
    "everydayYearsMonths": m10,
    "everydayYouSave": MessageLookupByLibrary.simpleMessage("Ahorras"),
    "followSystemTheme": MessageLookupByLibrary.simpleMessage(
      "Seguir apariencia del sistema",
    ),
    "followSystemThemeDescription": MessageLookupByLibrary.simpleMessage(
      "Cambia automáticamente entre tus temas claro y oscuro elegidos",
    ),
    "formulaAlternate": MessageLookupByLibrary.simpleMessage("Alternativa"),
    "formulaAlternateName": MessageLookupByLibrary.simpleMessage(
      "Nombre del escenario alternativo",
    ),
    "formulaBaseline": MessageLookupByLibrary.simpleMessage("Base"),
    "formulaBaselineName": MessageLookupByLibrary.simpleMessage(
      "Nombre del escenario base",
    ),
    "formulaCopyComparison": MessageLookupByLibrary.simpleMessage(
      "Copiar comparación",
    ),
    "formulaCustomize": MessageLookupByLibrary.simpleMessage(
      "Personalizar etiquetas y escenarios",
    ),
    "formulaDelete": MessageLookupByLibrary.simpleMessage("Eliminar fórmula"),
    "formulaDeleteMessage": MessageLookupByLibrary.simpleMessage(
      "¿Eliminar esta fórmula guardada?",
    ),
    "formulaDifference": MessageLookupByLibrary.simpleMessage(
      "Diferencia (alternativa − base)",
    ),
    "formulaDuplicate": MessageLookupByLibrary.simpleMessage(
      "Duplicar fórmula",
    ),
    "formulaEdit": MessageLookupByLibrary.simpleMessage("Editar fórmula"),
    "formulaEmpty": MessageLookupByLibrary.simpleMessage(
      "Aún no hay fórmulas guardadas.",
    ),
    "formulaExampleBmi": MessageLookupByLibrary.simpleMessage("IMC"),
    "formulaExampleCompound": MessageLookupByLibrary.simpleMessage(
      "Interés compuesto",
    ),
    "formulaExampleDiscount": MessageLookupByLibrary.simpleMessage(
      "Precio con descuento",
    ),
    "formulaExampleFuel": MessageLookupByLibrary.simpleMessage(
      "Costo de combustible",
    ),
    "formulaExampleLoan": MessageLookupByLibrary.simpleMessage(
      "Cuota mensual de préstamo",
    ),
    "formulaExampleMargin": MessageLookupByLibrary.simpleMessage(
      "Margen de beneficio (%)",
    ),
    "formulaExampleOrderTotal": MessageLookupByLibrary.simpleMessage(
      "Total del pedido",
    ),
    "formulaExampleTax": MessageLookupByLibrary.simpleMessage(
      "Precio con impuestos",
    ),
    "formulaExamples": MessageLookupByLibrary.simpleMessage(
      "Ejemplos de fórmulas",
    ),
    "formulaExpression": MessageLookupByLibrary.simpleMessage("Expresión"),
    "formulaExpressionHint": MessageLookupByLibrary.simpleMessage(
      "Ejemplo: precio * cantidad",
    ),
    "formulaInputLabel": MessageLookupByLibrary.simpleMessage(
      "Etiqueta de entrada",
    ),
    "formulaInputUnit": MessageLookupByLibrary.simpleMessage("Unidad"),
    "formulaInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Introduce una expresión válida.",
    ),
    "formulaInvalidInput": MessageLookupByLibrary.simpleMessage(
      "Introduce un número válido.",
    ),
    "formulaInvalidName": MessageLookupByLibrary.simpleMessage(
      "Introduce un nombre de fórmula.",
    ),
    "formulaLimitReached": MessageLookupByLibrary.simpleMessage(
      "Puedes guardar hasta 30 fórmulas.",
    ),
    "formulaMoveDown": MessageLookupByLibrary.simpleMessage("Bajar"),
    "formulaMoveUp": MessageLookupByLibrary.simpleMessage("Subir"),
    "formulaName": MessageLookupByLibrary.simpleMessage("Nombre de la fórmula"),
    "formulaNamedDifference": m11,
    "formulaNew": MessageLookupByLibrary.simpleMessage("Nueva fórmula"),
    "formulaNoResult": MessageLookupByLibrary.simpleMessage("Sin resultado"),
    "formulaSave": MessageLookupByLibrary.simpleMessage("Guardar"),
    "formulaSaveFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudieron guardar las fórmulas.",
    ),
    "formulaSearch": MessageLookupByLibrary.simpleMessage("Buscar fórmulas"),
    "formulaTooManyInputs": MessageLookupByLibrary.simpleMessage(
      "Usa como máximo 12 variables con nombre.",
    ),
    "graphExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Introduce una función de x, como x^2 − 4.",
    ),
    "graphFindIntersection": MessageLookupByLibrary.simpleMessage(
      "Intersección",
    ),
    "graphFindRoot": MessageLookupByLibrary.simpleMessage("Buscar raíz"),
    "graphIntersectionNotFound": MessageLookupByLibrary.simpleMessage(
      "No se encontró intersección en este intervalo.",
    ),
    "graphIntersectionResult": MessageLookupByLibrary.simpleMessage(
      "Intersección aproximada",
    ),
    "graphInvalidRange": MessageLookupByLibrary.simpleMessage(
      "Introduce un intervalo finito con mínimo menor que máximo.",
    ),
    "graphInvalidVariables": MessageLookupByLibrary.simpleMessage(
      "Usa x y una respuesta anterior (Ans) como variables.",
    ),
    "graphKeyPoints": MessageLookupByLibrary.simpleMessage("Puntos clave"),
    "graphMaximum": MessageLookupByLibrary.simpleMessage("Máximo"),
    "graphMinimum": MessageLookupByLibrary.simpleMessage("Mínimo"),
    "graphNoValues": MessageLookupByLibrary.simpleMessage(
      "La función no tiene valores finitos en este intervalo.",
    ),
    "graphPlot": MessageLookupByLibrary.simpleMessage("Graficar"),
    "graphPlotHint": MessageLookupByLibrary.simpleMessage(
      "Toca o arrastra sobre la curva para inspeccionar valores.",
    ),
    "graphResetView": MessageLookupByLibrary.simpleMessage("Restablecer vista"),
    "graphRootNeedsBracket": MessageLookupByLibrary.simpleMessage(
      "Elige un intervalo con signos opuestos en sus extremos o una raíz en un extremo.",
    ),
    "graphRootNotFound": MessageLookupByLibrary.simpleMessage(
      "No se pudo verificar una raíz. Prueba un intervalo más pequeño donde la función sea continua.",
    ),
    "graphRootResult": MessageLookupByLibrary.simpleMessage("Raíz aproximada"),
    "graphSecondFunction": MessageLookupByLibrary.simpleMessage(
      "Segunda función g(x) (opcional)",
    ),
    "graphUndefined": MessageLookupByLibrary.simpleMessage("Indefinido"),
    "graphValueTable": MessageLookupByLibrary.simpleMessage("Tabla de valores"),
    "graphXMax": MessageLookupByLibrary.simpleMessage("x máximo"),
    "graphXMin": MessageLookupByLibrary.simpleMessage("x mínimo"),
    "graphYIntercept": MessageLookupByLibrary.simpleMessage(
      "Intersección en y",
    ),
    "graphZoomIn": MessageLookupByLibrary.simpleMessage("Acercar"),
    "graphZoomOut": MessageLookupByLibrary.simpleMessage("Alejar"),
    "hapticFeedback": MessageLookupByLibrary.simpleMessage("Respuesta háptica"),
    "hapticFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "Vibrar al usar los controles de la calculadora",
    ),
    "helpAndShortcuts": MessageLookupByLibrary.simpleMessage(
      "Consejos y atajos",
    ),
    "helpBasics": MessageLookupByLibrary.simpleMessage("Uso de la calculadora"),
    "helpConverter": MessageLookupByLibrary.simpleMessage(
      "Elige Conversor de unidades en Herramientas diarias, introduce un valor y envía el resultado a la calculadora.",
    ),
    "helpCopy": MessageLookupByLibrary.simpleMessage(
      "Toca el resultado para copiar el número. Tras pulsar =, usa el botón copiar junto a la ecuación para copiar el cálculo completo.",
    ),
    "helpCopyHistory": MessageLookupByLibrary.simpleMessage(
      "Usa Copiar todo el historial o Copiar cálculos coincidentes en texto plano. Elige Copiar como TSV para pegar en hojas de cálculo.",
    ),
    "helpEditOperands": MessageLookupByLibrary.simpleMessage(
      "Toca cualquiera de los números sobre la pantalla principal para corregirlo. Usa el botón copiar junto a una ecuación completada para copiar el cálculo.",
    ),
    "helpEverydayTools": MessageLookupByLibrary.simpleMessage(
      "Abre Herramientas diarias desde la barra superior para dividir cuentas, comparar precios unitarios o convertir unidades.",
    ),
    "helpHistory": MessageLookupByLibrary.simpleMessage(
      "El historial guarda hasta 100 cálculos. Toca una entrada para reutilizar su resultado o elige Editar cálculo en su menú. Desliza para eliminar y toca Deshacer para restaurar.",
    ),
    "helpKeyboard": MessageLookupByLibrary.simpleMessage("Atajos de teclado"),
    "helpPaste": MessageLookupByLibrary.simpleMessage(
      "Pegar acepta un único número finito, incluyendo separadores de miles o notación científica. Las expresiones y otro texto se rechazan.",
    ),
    "helpPercent": MessageLookupByLibrary.simpleMessage(
      "Usa + o − con % para ajustar un valor por un porcentaje. Por ejemplo, 200 + 10% = 220.",
    ),
    "helpPremiumFormulas": MessageLookupByLibrary.simpleMessage(
      "Abre una fórmula guardada para comparar valores. Elige Editar fórmula para cambiar la expresión, etiquetas, unidades o nombres de escenario.",
    ),
    "helpPremiumScientific": MessageLookupByLibrary.simpleMessage(
      "Elige Grados o Radianes en la calculadora científica antes de usar funciones trigonométricas.",
    ),
    "helpPremiumShortcut": MessageLookupByLibrary.simpleMessage(
      "Toca Herramientas Premium en la barra superior para abrir cualquier herramienta Premium.",
    ),
    "helpScientificAdvanced": MessageLookupByLibrary.simpleMessage(
      "Usa Ans para reutilizar tu último resultado científico, EXP para introducir un exponente y ENG para cambiar el formato. Abre Gráfica para trazar una función, ver valores o hallar raíces.",
    ),
    "helpUndo": MessageLookupByLibrary.simpleMessage(
      "Usa Deshacer para restaurar entradas recientes. Puedes cambiar agitar para deshacer y la vibración en Ajustes de entrada.",
    ),
    "highContrast": MessageLookupByLibrary.simpleMessage("Alto contraste"),
    "highContrastDescription": MessageLookupByLibrary.simpleMessage(
      "Usa un mayor contraste para números y controles conservando el tema seleccionado.",
    ),
    "history": MessageLookupByLibrary.simpleMessage("Historial"),
    "historyAverage": m12,
    "historyCalculationName": MessageLookupByLibrary.simpleMessage(
      "Nombre del cálculo",
    ),
    "historyCopyAsTsv": MessageLookupByLibrary.simpleMessage("Copiar como TSV"),
    "historyDeleted": MessageLookupByLibrary.simpleMessage("Cálculo eliminado"),
    "historyEarlier": MessageLookupByLibrary.simpleMessage("Anteriores"),
    "historyEditCalculation": MessageLookupByLibrary.simpleMessage(
      "Editar cálculo",
    ),
    "historyEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Los cálculos completados aparecerán aquí para buscarlos, fijarlos o reutilizarlos.",
    ),
    "historyEntryActions": MessageLookupByLibrary.simpleMessage(
      "Acciones de cálculo",
    ),
    "historyExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Prueba (2 + 3) × 4 o 200 + 10%.",
    ),
    "historyInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Introduce una expresión aritmética válida.",
    ),
    "historyNameCalculation": MessageLookupByLibrary.simpleMessage(
      "Nombrar cálculo",
    ),
    "historyNameTooLong": MessageLookupByLibrary.simpleMessage(
      "Usa un nombre más corto.",
    ),
    "historyPinCalculation": MessageLookupByLibrary.simpleMessage(
      "Fijar cálculo",
    ),
    "historyPinLimit": MessageLookupByLibrary.simpleMessage(
      "Puedes fijar hasta 25 cálculos.",
    ),
    "historyPinned": MessageLookupByLibrary.simpleMessage("Fijados"),
    "historyPinnedOnly": MessageLookupByLibrary.simpleMessage("Solo fijados"),
    "historyRenameCalculation": MessageLookupByLibrary.simpleMessage(
      "Renombrar cálculo",
    ),
    "historyToday": MessageLookupByLibrary.simpleMessage("Hoy"),
    "historyUnpinCalculation": MessageLookupByLibrary.simpleMessage(
      "Desfijar cálculo",
    ),
    "historyUseAverage": MessageLookupByLibrary.simpleMessage("Usar prom."),
    "historyUseSum": MessageLookupByLibrary.simpleMessage("Usar suma"),
    "historyVisibleSum": m13,
    "historyYesterday": MessageLookupByLibrary.simpleMessage("Ayer"),
    "increasePeople": MessageLookupByLibrary.simpleMessage("Aumentar personas"),
    "inputSettings": MessageLookupByLibrary.simpleMessage("Ajustes de entrada"),
    "invalidPaste": MessageLookupByLibrary.simpleMessage(
      "Copia un número válido para pegar.",
    ),
    "keypadDone": MessageLookupByLibrary.simpleMessage("Listo"),
    "keypadNext": MessageLookupByLibrary.simpleMessage("Siguiente"),
    "lightTheme": MessageLookupByLibrary.simpleMessage("Tema claro"),
    "linkCopied": m14,
    "memoryAdd": MessageLookupByLibrary.simpleMessage("Sumar a la memoria"),
    "memoryBar": MessageLookupByLibrary.simpleMessage("Teclas de memoria"),
    "memoryBarDescription": MessageLookupByLibrary.simpleMessage(
      "Muestra MC, MR, M+ y M− encima del teclado",
    ),
    "memoryClear": MessageLookupByLibrary.simpleMessage("Borrar memoria"),
    "memoryRecall": MessageLookupByLibrary.simpleMessage("Recuperar memoria"),
    "memoryStore": MessageLookupByLibrary.simpleMessage("Guardar en memoria"),
    "memorySubtract": MessageLookupByLibrary.simpleMessage(
      "Restar de la memoria",
    ),
    "multiply": MessageLookupByLibrary.simpleMessage("Multiplicar"),
    "noCalculationsYet": MessageLookupByLibrary.simpleMessage(
      "Aún no hay cálculos",
    ),
    "noHistoryMatches": MessageLookupByLibrary.simpleMessage(
      "No hay cálculos coincidentes",
    ),
    "operandChanged": MessageLookupByLibrary.simpleMessage(
      "El cálculo ha cambiado. Cierra este cuadro y toca el número de nuevo.",
    ),
    "pasteNumber": MessageLookupByLibrary.simpleMessage("Pegar número"),
    "pasted": MessageLookupByLibrary.simpleMessage("Número pegado"),
    "percent": MessageLookupByLibrary.simpleMessage("Porcentaje"),
    "premium": MessageLookupByLibrary.simpleMessage("SwiftSum Premium"),
    "premiumActive": MessageLookupByLibrary.simpleMessage(
      "Premium está activo.",
    ),
    "premiumAdFree": MessageLookupByLibrary.simpleMessage(
      "Calculadora sin anuncios",
    ),
    "premiumBuy": MessageLookupByLibrary.simpleMessage("Comprar Premium"),
    "premiumCheckPrice": MessageLookupByLibrary.simpleMessage(
      "Consultar precio en App Store",
    ),
    "premiumCheckPriceGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Consultar precio en Google Play",
    ),
    "premiumFailed": MessageLookupByLibrary.simpleMessage(
      "App Store no pudo completar la solicitud. Inténtalo de nuevo.",
    ),
    "premiumFailedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Google Play no pudo completar la solicitud. Inténtalo de nuevo.",
    ),
    "premiumFormulasDescription": MessageLookupByLibrary.simpleMessage(
      "Guarda tus fórmulas y compara dos conjuntos de valores",
    ),
    "premiumGraphDescription": MessageLookupByLibrary.simpleMessage(
      "Dibuja una o dos funciones y encuentra raíces e intersecciones",
    ),
    "premiumNotPurchased": MessageLookupByLibrary.simpleMessage(
      "No se encontró ninguna compra Premium para esta cuenta de Apple.",
    ),
    "premiumNotPurchasedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "No se encontró ninguna compra Premium para esta cuenta de Google.",
    ),
    "premiumOffer": MessageLookupByLibrary.simpleMessage(
      "Una compra única desbloquea todas las herramientas y elimina anuncios.",
    ),
    "premiumOfferToolsOnly": MessageLookupByLibrary.simpleMessage(
      "Una compra única desbloquea todas las herramientas.",
    ),
    "premiumPending": MessageLookupByLibrary.simpleMessage(
      "La compra está pendiente de aprobación.",
    ),
    "premiumPreview": MessageLookupByLibrary.simpleMessage("Vista previa"),
    "premiumPreviewHint": MessageLookupByLibrary.simpleMessage(
      "Toca una herramienta para ver una vista previa.",
    ),
    "premiumProgrammerDescription": MessageLookupByLibrary.simpleMessage(
      "Convierte entre HEX, DEC, OCT y BIN, con operaciones bit a bit",
    ),
    "premiumRestore": MessageLookupByLibrary.simpleMessage("Restaurar compras"),
    "premiumRestored": MessageLookupByLibrary.simpleMessage(
      "Compra Premium restaurada.",
    ),
    "premiumScientificDescription": MessageLookupByLibrary.simpleMessage(
      "Trigonometría, logaritmos, potencias y fracciones, con historial propio",
    ),
    "premiumTools": MessageLookupByLibrary.simpleMessage(
      "Herramientas Premium",
    ),
    "premiumUnavailable": MessageLookupByLibrary.simpleMessage(
      "Premium no está disponible temporalmente.",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Política de privacidad",
    ),
    "programmerBitwise": MessageLookupByLibrary.simpleMessage(
      "Operación bit a bit",
    ),
    "programmerInputBase": MessageLookupByLibrary.simpleMessage(
      "Base de entrada",
    ),
    "programmerMode": MessageLookupByLibrary.simpleMessage(
      "Conversor de bases (programador)",
    ),
    "programmerSecondValue": MessageLookupByLibrary.simpleMessage(
      "Segundo entero",
    ),
    "programmerValue": MessageLookupByLibrary.simpleMessage("Número entero"),
    "rateApp": MessageLookupByLibrary.simpleMessage("Valorar esta app"),
    "redo": MessageLookupByLibrary.simpleMessage("Rehacer"),
    "repeatEquals": MessageLookupByLibrary.simpleMessage("Repetir igual"),
    "repeatEqualsDescription": MessageLookupByLibrary.simpleMessage(
      "Pulsar = de nuevo repite la última operación",
    ),
    "reusableFormulas": MessageLookupByLibrary.simpleMessage(
      "Fórmulas reutilizables",
    ),
    "reuseResult": MessageLookupByLibrary.simpleMessage("Usar este resultado"),
    "roundUpPerPerson": MessageLookupByLibrary.simpleMessage(
      "Redondear hacia arriba por persona",
    ),
    "scientificArgumentSeparator": MessageLookupByLibrary.simpleMessage(
      "Separador de argumentos",
    ),
    "scientificCalculator": MessageLookupByLibrary.simpleMessage(
      "Calculadora científica",
    ),
    "scientificCloseParenthesis": MessageLookupByLibrary.simpleMessage(
      "Cerrar paréntesis",
    ),
    "scientificDegrees": MessageLookupByLibrary.simpleMessage("Grados"),
    "scientificDivideByZero": MessageLookupByLibrary.simpleMessage(
      "Cambia el divisor por un valor distinto de cero.",
    ),
    "scientificDomainError": MessageLookupByLibrary.simpleMessage(
      "Comprueba los valores permitidos para esta operación.",
    ),
    "scientificEngineeringNotation": MessageLookupByLibrary.simpleMessage(
      "Notación de ingeniería",
    ),
    "scientificErrorPosition": m15,
    "scientificEvaluate": MessageLookupByLibrary.simpleMessage("Calcular"),
    "scientificExponentEntry": MessageLookupByLibrary.simpleMessage(
      "Exponente científico",
    ),
    "scientificExpression": MessageLookupByLibrary.simpleMessage("Expresión"),
    "scientificExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Usa * para multiplicar. Prueba 2 * sin(30) + sqrt(9).",
    ),
    "scientificFactorial": MessageLookupByLibrary.simpleMessage("Factorial"),
    "scientificFraction": MessageLookupByLibrary.simpleMessage("Fracción"),
    "scientificGraph": MessageLookupByLibrary.simpleMessage("Gráfica"),
    "scientificHideKeyboard": MessageLookupByLibrary.simpleMessage(
      "Ocultar teclado del sistema",
    ),
    "scientificHistory": MessageLookupByLibrary.simpleMessage(
      "Historial científico",
    ),
    "scientificInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Introduce una expresión válida con resultado finito.",
    ),
    "scientificMissingParen": MessageLookupByLibrary.simpleMessage(
      "Añade un paréntesis de cierre.",
    ),
    "scientificNoAnswer": MessageLookupByLibrary.simpleMessage(
      "Calcula un resultado antes de usar Ans.",
    ),
    "scientificOpenParenthesis": MessageLookupByLibrary.simpleMessage(
      "Abrir paréntesis",
    ),
    "scientificOverflow": MessageLookupByLibrary.simpleMessage(
      "El resultado está fuera del rango admitido.",
    ),
    "scientificPower": MessageLookupByLibrary.simpleMessage("Potencia"),
    "scientificPreview": MessageLookupByLibrary.simpleMessage("Vista previa"),
    "scientificPreviousAnswer": MessageLookupByLibrary.simpleMessage(
      "Respuesta anterior",
    ),
    "scientificRadians": MessageLookupByLibrary.simpleMessage("Radianes"),
    "scientificResult": MessageLookupByLibrary.simpleMessage("Resultado"),
    "scientificShowKeyboard": MessageLookupByLibrary.simpleMessage(
      "Mostrar teclado del sistema",
    ),
    "scientificSyntaxError": MessageLookupByLibrary.simpleMessage(
      "Revisa la expresión cerca del cursor.",
    ),
    "scientificTooDeep": MessageLookupByLibrary.simpleMessage(
      "Usa menos operaciones anidadas.",
    ),
    "scientificTooLong": MessageLookupByLibrary.simpleMessage(
      "Acorta la expresión.",
    ),
    "scientificUnknownFunction": m16,
    "scientificUnknownVariable": m17,
    "searchHistory": MessageLookupByLibrary.simpleMessage(
      "Buscar en el historial",
    ),
    "sendFeedback": MessageLookupByLibrary.simpleMessage("Enviar comentarios"),
    "sendFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "Informa de un problema o propón una mejora por correo",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Ajustes"),
    "shakeToUndo": MessageLookupByLibrary.simpleMessage("Agitar para deshacer"),
    "shakeToUndoDescription": MessageLookupByLibrary.simpleMessage(
      "Deshacer la última entrada agitando el teléfono",
    ),
    "shortcutBackspace": MessageLookupByLibrary.simpleMessage(
      "Eliminar el último dígito",
    ),
    "shortcutClear": MessageLookupByLibrary.simpleMessage("Borrar entrada"),
    "shortcutEquals": MessageLookupByLibrary.simpleMessage("Calcular"),
    "shortcutHistory": MessageLookupByLibrary.simpleMessage(
      "Mostrar u ocultar historial",
    ),
    "shortcutNumbers": MessageLookupByLibrary.simpleMessage(
      "Números y teclado numérico",
    ),
    "shortcutOperators": MessageLookupByLibrary.simpleMessage(
      "Sumar, restar, multiplicar, dividir, porcentaje y punto decimal",
    ),
    "shortcutPaste": MessageLookupByLibrary.simpleMessage("Pegar un número"),
    "shortcutRedo": MessageLookupByLibrary.simpleMessage("Rehacer entrada"),
    "shortcutTools": MessageLookupByLibrary.simpleMessage(
      "Abrir herramientas diarias",
    ),
    "shortcutUndo": MessageLookupByLibrary.simpleMessage("Deshacer entrada"),
    "soundEffects": MessageLookupByLibrary.simpleMessage("Sonido de teclas"),
    "soundEffectsDescription": MessageLookupByLibrary.simpleMessage(
      "Reproduce un clic sutil al pulsar teclas de la calculadora",
    ),
    "statsAppendDisplay": m18,
    "statsCount": MessageLookupByLibrary.simpleMessage("Cantidad"),
    "statsEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Introduce o pega números arriba para ver las estadísticas.",
    ),
    "statsInputHint": m19,
    "statsInputLabel": MessageLookupByLibrary.simpleMessage(
      "Números (separados por comas, espacios o líneas)",
    ),
    "statsInputLabelSemicolon": MessageLookupByLibrary.simpleMessage(
      "Números (separados por punto y coma, espacios o líneas)",
    ),
    "statsMean": MessageLookupByLibrary.simpleMessage("Promedio (media)"),
    "statsMedian": MessageLookupByLibrary.simpleMessage("Mediana"),
    "statsMinMax": MessageLookupByLibrary.simpleMessage("Mín. / Máx."),
    "statsSampleValues": MessageLookupByLibrary.simpleMessage("Ejemplo"),
    "statsStdDev": MessageLookupByLibrary.simpleMessage("Desv. est. (σ)"),
    "statsSum": MessageLookupByLibrary.simpleMessage("Suma"),
    "subtract": MessageLookupByLibrary.simpleMessage("Restar"),
    "theme": MessageLookupByLibrary.simpleMessage("Tema"),
    "themeActiveLabel": m20,
    "themeFilterAll": MessageLookupByLibrary.simpleMessage("Todos"),
    "themeFilterDark": MessageLookupByLibrary.simpleMessage("Oscuro"),
    "themeFilterLight": MessageLookupByLibrary.simpleMessage("Claro"),
    "thousandsSeparator": MessageLookupByLibrary.simpleMessage(
      "Separador de miles",
    ),
    "thousandsSeparatorDescription": m21,
    "undo": MessageLookupByLibrary.simpleMessage("Deshacer"),
    "unitConverter": MessageLookupByLibrary.simpleMessage(
      "Conversor de unidades",
    ),
    "unitConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "Longitud, masa, volumen, temp., área, velocidad, datos, tiempo, energía y presión",
    ),
    "useCurrentDisplay": m22,
    "version": MessageLookupByLibrary.simpleMessage("Versión"),
  };
}
