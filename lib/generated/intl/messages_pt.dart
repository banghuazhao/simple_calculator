// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a pt locale. All the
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
  String get localeName => 'pt';

  static String m0(date) => "Taxas incluídas, de ${date}";

  static String m1(date) => "Taxas de ${date}";

  static String m2(item) => "${item} é o melhor custo-benefício.";

  static String m3(letter) => "Item ${letter}";

  static String m4(amount) => "1 pessoa paga ${amount}";

  static String m5(people, amount) => "${people} pessoas pagam ${amount}";

  static String m6(percent, savings, unit) =>
      "Economiza ${percent}% (${savings} por ${unit})";

  static String m7(time) => "Economiza ${time}";

  static String m8(price, unit) => "${price} por ${unit}";

  static String m9(weeks, days) =>
      "${Intl.plural(weeks, one: '1 semana', other: '${weeks} semanas')} ${Intl.plural(days, one: '1 dia', other: '${days} dias')}";

  static String m10(years, months) => "${years} a ${months} m";

  static String m11(alternate, baseline) =>
      "Diferença (${alternate} − ${baseline})";

  static String m12(average) => "Méd.: ${average}";

  static String m13(count, total) => "Soma (${count}): ${total}";

  static String m14(address) =>
      "Não foi possível abrir aqui. ${address} foi copiado";

  static String m15(message, position) => "${message} (caractere ${position})";

  static String m16(name) => "A função ${name} é desconhecida.";

  static String m17(name) => "Substitua ${name} por um número ou Ans.";

  static String m18(value) => "Adicionar visor (${value})";

  static String m19(example) => "ex.: ${example}";

  static String m20(name) => "Ativo: ${name}";

  static String m21(example) =>
      "Agrupa dígitos em números grandes, como ${example}";

  static String m22(value) => "Usar visor (${value})";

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
      "Como mudar de nível?",
    ),
    "How_to_change_level_explain": MessageLookupByLibrary.simpleMessage(
      "Você pode mudar o nível tocando nos botões esquerdo ou direito antes de começar ou após reiniciar.",
    ),
    "Image_Guru": MessageLookupByLibrary.simpleMessage("Image Guru"),
    "Instant_Face": MessageLookupByLibrary.simpleMessage("Instant Face"),
    "Minesweeper_Go": MessageLookupByLibrary.simpleMessage("Minesweeper Go"),
    "More": MessageLookupByLibrary.simpleMessage("Mais"),
    "MoreApps": MessageLookupByLibrary.simpleMessage("Mais apps"),
    "Onlynote": MessageLookupByLibrary.simpleMessage("Onlynote"),
    "Relaxing_Up": MessageLookupByLibrary.simpleMessage("Relaxing Up"),
    "Saving_Ambulance": MessageLookupByLibrary.simpleMessage(
      "Saving Ambulance",
    ),
    "Shows": MessageLookupByLibrary.simpleMessage("Shows"),
    "Simple_Calculator": MessageLookupByLibrary.simpleMessage(
      "Calculadora simples",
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
    "aboutAndSupport": MessageLookupByLibrary.simpleMessage("Suporte e sobre"),
    "adPrivacyOptions": MessageLookupByLibrary.simpleMessage(
      "Opções de privacidade de anúncios",
    ),
    "adPrivacyUnavailable": MessageLookupByLibrary.simpleMessage(
      "Não foi possível abrir as opções de privacidade. Verifique sua conexão e tente novamente.",
    ),
    "add": MessageLookupByLibrary.simpleMessage("Somar"),
    "allClear": MessageLookupByLibrary.simpleMessage("Limpar tudo"),
    "alwaysOnTop": MessageLookupByLibrary.simpleMessage(
      "Manter janela sempre no topo",
    ),
    "alwaysOnTopDescription": MessageLookupByLibrary.simpleMessage(
      "Mantém o SwiftSum acima das outras janelas no macOS",
    ),
    "background_music": MessageLookupByLibrary.simpleMessage("Música de fundo"),
    "backspace": MessageLookupByLibrary.simpleMessage("Apagar"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Backup e restauração",
    ),
    "backupCopied": MessageLookupByLibrary.simpleMessage(
      "Backup JSON copiado para a área de transferência.",
    ),
    "backupExport": MessageLookupByLibrary.simpleMessage("Exportar backup"),
    "backupExportDescription": MessageLookupByLibrary.simpleMessage(
      "Copiar histórico, fórmulas, temas e configurações em JSON",
    ),
    "backupImport": MessageLookupByLibrary.simpleMessage("Importar backup"),
    "backupImportAction": MessageLookupByLibrary.simpleMessage("Restaurar"),
    "backupImportDescription": MessageLookupByLibrary.simpleMessage(
      "Restaurar dados salvos a partir de um backup JSON",
    ),
    "backupImportFailed": MessageLookupByLibrary.simpleMessage(
      "JSON de backup inválido. Nada foi alterado.",
    ),
    "backupImportSuccess": MessageLookupByLibrary.simpleMessage(
      "Backup restaurado.",
    ),
    "backupPasteHint": MessageLookupByLibrary.simpleMessage(
      "Cole o backup JSON do SwiftSum",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "changeSign": MessageLookupByLibrary.simpleMessage("Alterar sinal"),
    "clear": MessageLookupByLibrary.simpleMessage("Limpar"),
    "clearAllHistory": MessageLookupByLibrary.simpleMessage("Limpar tudo"),
    "clearEntry": MessageLookupByLibrary.simpleMessage("Limpar entrada"),
    "clearHistoryMessage": MessageLookupByLibrary.simpleMessage(
      "Isso removerá todos os cálculos salvos.",
    ),
    "clearHistoryTitle": MessageLookupByLibrary.simpleMessage(
      "Limpar histórico?",
    ),
    "clearInput": MessageLookupByLibrary.simpleMessage("Limpar entrada"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Limpar pesquisa"),
    "clipboardUnavailable": MessageLookupByLibrary.simpleMessage(
      "A área de transferência está indisponível. Tente novamente.",
    ),
    "commaDecimal": MessageLookupByLibrary.simpleMessage("Vírgula decimal"),
    "commaDecimalDescription": MessageLookupByLibrary.simpleMessage(
      "Usa vírgula para decimais, como 1.234,56",
    ),
    "converterAcre": MessageLookupByLibrary.simpleMessage("Acres"),
    "converterAllUnits": MessageLookupByLibrary.simpleMessage(
      "Todas as conversões",
    ),
    "converterAmount": MessageLookupByLibrary.simpleMessage("Valor"),
    "converterArea": MessageLookupByLibrary.simpleMessage("Área"),
    "converterAtmosphere": MessageLookupByLibrary.simpleMessage("Atmosferas"),
    "converterBar": MessageLookupByLibrary.simpleMessage("Bar"),
    "converterBtu": MessageLookupByLibrary.simpleMessage("BTU"),
    "converterByte": MessageLookupByLibrary.simpleMessage("Bytes"),
    "converterCalorie": MessageLookupByLibrary.simpleMessage("Calorias"),
    "converterCelsius": MessageLookupByLibrary.simpleMessage("Celsius"),
    "converterCentimeter": MessageLookupByLibrary.simpleMessage("Centímetros"),
    "converterData": MessageLookupByLibrary.simpleMessage("Dados"),
    "converterDay": MessageLookupByLibrary.simpleMessage("Dias"),
    "converterEnergy": MessageLookupByLibrary.simpleMessage("Energia"),
    "converterFahrenheit": MessageLookupByLibrary.simpleMessage("Fahrenheit"),
    "converterFoot": MessageLookupByLibrary.simpleMessage("Pés"),
    "converterFrom": MessageLookupByLibrary.simpleMessage("De"),
    "converterGigabyte": MessageLookupByLibrary.simpleMessage("Gigabytes"),
    "converterGram": MessageLookupByLibrary.simpleMessage("Gramas"),
    "converterHectare": MessageLookupByLibrary.simpleMessage("Hectares"),
    "converterHour": MessageLookupByLibrary.simpleMessage("Horas"),
    "converterInch": MessageLookupByLibrary.simpleMessage("Polegadas"),
    "converterJoule": MessageLookupByLibrary.simpleMessage("Joules"),
    "converterKelvin": MessageLookupByLibrary.simpleMessage("Kelvin"),
    "converterKilobyte": MessageLookupByLibrary.simpleMessage("Kilobytes"),
    "converterKilocalorie": MessageLookupByLibrary.simpleMessage(
      "Quilocalorias",
    ),
    "converterKilogram": MessageLookupByLibrary.simpleMessage("Quilogramas"),
    "converterKilojoule": MessageLookupByLibrary.simpleMessage("Quilojoules"),
    "converterKilometer": MessageLookupByLibrary.simpleMessage("Quilômetros"),
    "converterKilopascal": MessageLookupByLibrary.simpleMessage("Quilopascais"),
    "converterKilowattHour": MessageLookupByLibrary.simpleMessage(
      "Quilowatts-hora",
    ),
    "converterKmPerHour": MessageLookupByLibrary.simpleMessage(
      "Quilômetros por hora",
    ),
    "converterKnot": MessageLookupByLibrary.simpleMessage("Nós"),
    "converterLength": MessageLookupByLibrary.simpleMessage("Comprimento"),
    "converterLiter": MessageLookupByLibrary.simpleMessage("Litros"),
    "converterMass": MessageLookupByLibrary.simpleMessage("Massa"),
    "converterMegabyte": MessageLookupByLibrary.simpleMessage("Megabytes"),
    "converterMeter": MessageLookupByLibrary.simpleMessage("Metros"),
    "converterMetersPerSecond": MessageLookupByLibrary.simpleMessage(
      "Metros por segundo",
    ),
    "converterMile": MessageLookupByLibrary.simpleMessage("Milhas"),
    "converterMilesPerHour": MessageLookupByLibrary.simpleMessage(
      "Milhas por hora",
    ),
    "converterMilligram": MessageLookupByLibrary.simpleMessage("Miligramas"),
    "converterMilliliter": MessageLookupByLibrary.simpleMessage("Mililitros"),
    "converterMillimeter": MessageLookupByLibrary.simpleMessage("Milímetros"),
    "converterMinute": MessageLookupByLibrary.simpleMessage("Minutos"),
    "converterMmHg": MessageLookupByLibrary.simpleMessage(
      "Milímetros de mercúrio",
    ),
    "converterOunce": MessageLookupByLibrary.simpleMessage("Onças"),
    "converterPinPair": MessageLookupByLibrary.simpleMessage(
      "Fixar par de unidades",
    ),
    "converterPinnedPairs": MessageLookupByLibrary.simpleMessage(
      "Atalhos rápidos",
    ),
    "converterPound": MessageLookupByLibrary.simpleMessage("Libras"),
    "converterPressure": MessageLookupByLibrary.simpleMessage("Pressão"),
    "converterPsi": MessageLookupByLibrary.simpleMessage("PSI"),
    "converterSecond": MessageLookupByLibrary.simpleMessage("Segundos"),
    "converterSpeed": MessageLookupByLibrary.simpleMessage("Velocidade"),
    "converterSquareCentimeter": MessageLookupByLibrary.simpleMessage(
      "Centímetros quadrados",
    ),
    "converterSquareFoot": MessageLookupByLibrary.simpleMessage(
      "Pés quadrados",
    ),
    "converterSquareInch": MessageLookupByLibrary.simpleMessage(
      "Polegadas quadradas",
    ),
    "converterSquareKilometer": MessageLookupByLibrary.simpleMessage(
      "Quilômetros quadrados",
    ),
    "converterSquareMeter": MessageLookupByLibrary.simpleMessage(
      "Metros quadrados",
    ),
    "converterSquareMile": MessageLookupByLibrary.simpleMessage(
      "Milhas quadradas",
    ),
    "converterSwap": MessageLookupByLibrary.simpleMessage("Inverter unidades"),
    "converterTablespoon": MessageLookupByLibrary.simpleMessage(
      "Colheres de sopa",
    ),
    "converterTeaspoon": MessageLookupByLibrary.simpleMessage(
      "Colheres de chá",
    ),
    "converterTemperature": MessageLookupByLibrary.simpleMessage("Temperatura"),
    "converterTerabyte": MessageLookupByLibrary.simpleMessage("Terabytes"),
    "converterTime": MessageLookupByLibrary.simpleMessage("Tempo"),
    "converterTo": MessageLookupByLibrary.simpleMessage("Para"),
    "converterTonne": MessageLookupByLibrary.simpleMessage(
      "Toneladas métricas",
    ),
    "converterUkFluidOunce": MessageLookupByLibrary.simpleMessage(
      "Onças fluidas imperiais",
    ),
    "converterUkGallon": MessageLookupByLibrary.simpleMessage(
      "Galões imperiais",
    ),
    "converterUnpinPair": MessageLookupByLibrary.simpleMessage(
      "Desafixar par de unidades",
    ),
    "converterUsCup": MessageLookupByLibrary.simpleMessage(
      "Xícaras americanas",
    ),
    "converterUsFluidOunce": MessageLookupByLibrary.simpleMessage(
      "Onças fluidas americanas",
    ),
    "converterUsGallon": MessageLookupByLibrary.simpleMessage(
      "Galões americanos",
    ),
    "converterVolume": MessageLookupByLibrary.simpleMessage("Volume"),
    "converterWattHour": MessageLookupByLibrary.simpleMessage("Watts-hora"),
    "converterWeek": MessageLookupByLibrary.simpleMessage("Semanas"),
    "converterYard": MessageLookupByLibrary.simpleMessage("Jardas"),
    "copied": MessageLookupByLibrary.simpleMessage("Copiado"),
    "copyAllHistory": MessageLookupByLibrary.simpleMessage(
      "Copiar todo o histórico",
    ),
    "copyCalculation": MessageLookupByLibrary.simpleMessage("Copiar cálculo"),
    "copyMatchingHistory": MessageLookupByLibrary.simpleMessage(
      "Copiar cálculos correspondentes",
    ),
    "copyResult": MessageLookupByLibrary.simpleMessage("Copiar resultado"),
    "copySummary": MessageLookupByLibrary.simpleMessage("Copiar resumo"),
    "currencyConverter": MessageLookupByLibrary.simpleMessage(
      "Conversor de moedas",
    ),
    "currencyConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "20 moedas com câmbio diário, também offline",
    ),
    "currencyCustomRate": MessageLookupByLibrary.simpleMessage(
      "Taxa personalizada",
    ),
    "currencyCustomRateActive": MessageLookupByLibrary.simpleMessage(
      "Usando taxa personalizada",
    ),
    "currencyOfflineRates": m0,
    "currencyPinPair": MessageLookupByLibrary.simpleMessage(
      "Fixar par de moedas",
    ),
    "currencyPopularConversions": MessageLookupByLibrary.simpleMessage(
      "Outras moedas",
    ),
    "currencyRate": MessageLookupByLibrary.simpleMessage("Taxa de câmbio"),
    "currencyRefreshFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível atualizar as taxas. Usando taxas salvas.",
    ),
    "currencyRefreshRates": MessageLookupByLibrary.simpleMessage(
      "Atualizar taxas",
    ),
    "currencyRefreshSuccess": MessageLookupByLibrary.simpleMessage(
      "Taxas de câmbio atualizadas.",
    ),
    "currencyResetRate": MessageLookupByLibrary.simpleMessage("Redefinir taxa"),
    "currencyUnpinPair": MessageLookupByLibrary.simpleMessage(
      "Desafixar par de moedas",
    ),
    "currencyUpdatedAt": m1,
    "customTheme": MessageLookupByLibrary.simpleMessage("Tema personalizado"),
    "customThemeApply": MessageLookupByLibrary.simpleMessage(
      "Aplicar tema personalizado",
    ),
    "customThemeBackground": MessageLookupByLibrary.simpleMessage("Fundo"),
    "customThemeContrastGood": MessageLookupByLibrary.simpleMessage(
      "Contraste: aprovado no WCAG AA",
    ),
    "customThemeDescription": MessageLookupByLibrary.simpleMessage(
      "Crie sua própria paleta com verificação de contraste",
    ),
    "customThemeFunctionKeys": MessageLookupByLibrary.simpleMessage(
      "Teclas de função",
    ),
    "customThemeNumberKeys": MessageLookupByLibrary.simpleMessage(
      "Teclas numéricas",
    ),
    "customThemeOperatorKeys": MessageLookupByLibrary.simpleMessage(
      "Teclas de operação",
    ),
    "darkTheme": MessageLookupByLibrary.simpleMessage("Tema escuro"),
    "decimalPoint": MessageLookupByLibrary.simpleMessage("Ponto decimal"),
    "decreasePeople": MessageLookupByLibrary.simpleMessage("Diminuir pessoas"),
    "deleteCalculation": MessageLookupByLibrary.simpleMessage(
      "Excluir cálculo",
    ),
    "divide": MessageLookupByLibrary.simpleMessage("Dividir"),
    "editFirstOperand": MessageLookupByLibrary.simpleMessage(
      "Editar primeiro número",
    ),
    "editSecondOperand": MessageLookupByLibrary.simpleMessage(
      "Editar segundo número",
    ),
    "equals": MessageLookupByLibrary.simpleMessage("Igual"),
    "error": MessageLookupByLibrary.simpleMessage("Erro"),
    "everydayAbsoluteChange": MessageLookupByLibrary.simpleMessage("Diferença"),
    "everydayAddItem": MessageLookupByLibrary.simpleMessage("Adicionar item"),
    "everydayAnnualRate": MessageLookupByLibrary.simpleMessage(
      "Taxa anual (%)",
    ),
    "everydayBestValue": m2,
    "everydayBill": MessageLookupByLibrary.simpleMessage("Valor da conta"),
    "everydayBillTotal": MessageLookupByLibrary.simpleMessage(
      "Total com gorjeta",
    ),
    "everydayBusinessDays": MessageLookupByLibrary.simpleMessage(
      "Dias úteis (seg–sex)",
    ),
    "everydayCategoryConverters": MessageLookupByLibrary.simpleMessage(
      "Conversão, viagem e dados",
    ),
    "everydayCategoryFinance": MessageLookupByLibrary.simpleMessage(
      "Finanças e negócios",
    ),
    "everydayCategoryShopping": MessageLookupByLibrary.simpleMessage(
      "Compras e refeições",
    ),
    "everydayCompoundMonthly": MessageLookupByLibrary.simpleMessage("Mensal"),
    "everydayCompoundQuarterly": MessageLookupByLibrary.simpleMessage(
      "Trimestral",
    ),
    "everydayCompoundTab": MessageLookupByLibrary.simpleMessage(
      "Juros compostos",
    ),
    "everydayCompoundYearly": MessageLookupByLibrary.simpleMessage("Anual"),
    "everydayCompoundingFrequency": MessageLookupByLibrary.simpleMessage(
      "Capitalização",
    ),
    "everydayCost": MessageLookupByLibrary.simpleMessage("Custo"),
    "everydayCostPerPerson": MessageLookupByLibrary.simpleMessage(
      "Custo por pessoa",
    ),
    "everydayCount": MessageLookupByLibrary.simpleMessage("Quantidade"),
    "everydayCountError": MessageLookupByLibrary.simpleMessage(
      "Digite um número inteiro positivo.",
    ),
    "everydayCurrentCalculatorValue": MessageLookupByLibrary.simpleMessage(
      "Valor atual da calculadora",
    ),
    "everydayDateAddTab": MessageLookupByLibrary.simpleMessage(
      "Somar ou subtrair",
    ),
    "everydayDateCalculator": MessageLookupByLibrary.simpleMessage(
      "Calculadora de datas",
    ),
    "everydayDateCalculatorSubtitle": MessageLookupByLibrary.simpleMessage(
      "Dias e dias úteis entre datas ou somar/subtrair dias",
    ),
    "everydayDateDifferenceTab": MessageLookupByLibrary.simpleMessage(
      "Entre datas",
    ),
    "everydayDaysOffset": MessageLookupByLibrary.simpleMessage(
      "Dias (negativo para subtrair)",
    ),
    "everydayDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "Desconto (%)",
    ),
    "everydayDiscountTax": MessageLookupByLibrary.simpleMessage(
      "Desconto e imposto",
    ),
    "everydayDiscountTaxSubtitle": MessageLookupByLibrary.simpleMessage(
      "Descontos acumulados mais imposto adicionado ou incluído",
    ),
    "everydayEach": MessageLookupByLibrary.simpleMessage("unidade"),
    "everydayEndDate": MessageLookupByLibrary.simpleMessage("Data final"),
    "everydayEqualPrice": MessageLookupByLibrary.simpleMessage(
      "Ambos os itens têm o mesmo preço unitário.",
    ),
    "everydayExtraDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "Desconto extra (%)",
    ),
    "everydayExtraMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "Pagamento mensal extra",
    ),
    "everydayFinalBalance": MessageLookupByLibrary.simpleMessage("Saldo final"),
    "everydayFinalPrice": MessageLookupByLibrary.simpleMessage("Preço final"),
    "everydayFromValue": MessageLookupByLibrary.simpleMessage("Valor inicial"),
    "everydayFuelEfficiency": MessageLookupByLibrary.simpleMessage(
      "Consumo de combustível",
    ),
    "everydayFuelNeeded": MessageLookupByLibrary.simpleMessage(
      "Combustível necessário",
    ),
    "everydayFuelPrice": MessageLookupByLibrary.simpleMessage(
      "Preço do combustível",
    ),
    "everydayFuelTrip": MessageLookupByLibrary.simpleMessage(
      "Combustível e custo de viagem",
    ),
    "everydayFuelTripSubtitle": MessageLookupByLibrary.simpleMessage(
      "Estime o combustível necessário, custo total e por passageiro",
    ),
    "everydayInterestEarned": MessageLookupByLibrary.simpleMessage(
      "Juros acumulados",
    ),
    "everydayInterestSaved": MessageLookupByLibrary.simpleMessage(
      "Juros economizados",
    ),
    "everydayItemA": MessageLookupByLibrary.simpleMessage("Item A"),
    "everydayItemACheaper": MessageLookupByLibrary.simpleMessage(
      "O Item A custa menos por unidade.",
    ),
    "everydayItemB": MessageLookupByLibrary.simpleMessage("Item B"),
    "everydayItemBCheaper": MessageLookupByLibrary.simpleMessage(
      "O Item B custa menos por unidade.",
    ),
    "everydayItemLabel": m3,
    "everydayLoanCompound": MessageLookupByLibrary.simpleMessage(
      "Empréstimo e juros",
    ),
    "everydayLoanCompoundSubtitle": MessageLookupByLibrary.simpleMessage(
      "Parcelas mensais, economia com amortização extra e juros compostos",
    ),
    "everydayLoanTab": MessageLookupByLibrary.simpleMessage("Empréstimo"),
    "everydayMargin": MessageLookupByLibrary.simpleMessage("Margem de lucro"),
    "everydayMarginTab": MessageLookupByLibrary.simpleMessage("Margem"),
    "everydayMarkup": MessageLookupByLibrary.simpleMessage("Markup"),
    "everydayMoneyError": MessageLookupByLibrary.simpleMessage(
      "Digite um valor não negativo com até duas casas decimais.",
    ),
    "everydayMonthlyContribution": MessageLookupByLibrary.simpleMessage(
      "Aporte mensal",
    ),
    "everydayMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "Parcela mensal",
    ),
    "everydayNonnegativeError": MessageLookupByLibrary.simpleMessage(
      "Digite um número não negativo.",
    ),
    "everydayOnePersonPays": m4,
    "everydayOriginalPrice": MessageLookupByLibrary.simpleMessage(
      "Preço original",
    ),
    "everydayPackCount": MessageLookupByLibrary.simpleMessage(
      "Quantidade de pacotes",
    ),
    "everydayPackageSize": MessageLookupByLibrary.simpleMessage(
      "Tamanho da embalagem",
    ),
    "everydayPassengers": MessageLookupByLibrary.simpleMessage("Passageiros"),
    "everydayPayoffTime": MessageLookupByLibrary.simpleMessage(
      "Prazo de quitação",
    ),
    "everydayPeople": MessageLookupByLibrary.simpleMessage("Número de pessoas"),
    "everydayPeoplePay": m5,
    "everydayPerPerson": MessageLookupByLibrary.simpleMessage("Por pessoa"),
    "everydayPercentChange": MessageLookupByLibrary.simpleMessage(
      "Variação percentual",
    ),
    "everydayPercentChangeTab": MessageLookupByLibrary.simpleMessage(
      "Variação",
    ),
    "everydayPercentTools": MessageLookupByLibrary.simpleMessage(
      "Variação percentual e margem",
    ),
    "everydayPercentToolsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Variação percentual, markup e margem de lucro",
    ),
    "everydayPreTaxAmount": MessageLookupByLibrary.simpleMessage(
      "Preço sem imposto",
    ),
    "everydayPrice": MessageLookupByLibrary.simpleMessage("Preço"),
    "everydayPrincipal": MessageLookupByLibrary.simpleMessage(
      "Valor do empréstimo",
    ),
    "everydayProfit": MessageLookupByLibrary.simpleMessage("Lucro"),
    "everydayQuickStats": MessageLookupByLibrary.simpleMessage(
      "Estatísticas rápidas e média",
    ),
    "everydayQuickStatsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Soma, média, mediana, mín./máx. e desvio padrão",
    ),
    "everydayRemoveItem": MessageLookupByLibrary.simpleMessage("Remover item"),
    "everydayResultDate": MessageLookupByLibrary.simpleMessage(
      "Data resultante",
    ),
    "everydaySavesPercent": m6,
    "everydaySellingPrice": MessageLookupByLibrary.simpleMessage(
      "Preço de venda",
    ),
    "everydaySizeError": MessageLookupByLibrary.simpleMessage(
      "Digite um valor maior que zero.",
    ),
    "everydayStartDate": MessageLookupByLibrary.simpleMessage("Data inicial"),
    "everydayStartingBalance": MessageLookupByLibrary.simpleMessage(
      "Valor inicial",
    ),
    "everydayTaxAddMode": MessageLookupByLibrary.simpleMessage("Somar imposto"),
    "everydayTaxAmount": MessageLookupByLibrary.simpleMessage(
      "Valor do imposto",
    ),
    "everydayTaxInclusiveMode": MessageLookupByLibrary.simpleMessage(
      "Imposto incluído",
    ),
    "everydayTaxPercent": MessageLookupByLibrary.simpleMessage("Imposto (%)"),
    "everydayTermYears": MessageLookupByLibrary.simpleMessage("Prazo (anos)"),
    "everydayTimeSaved": m7,
    "everydayTipAmount": MessageLookupByLibrary.simpleMessage(
      "Valor da gorjeta",
    ),
    "everydayTipPercent": MessageLookupByLibrary.simpleMessage("Gorjeta (%)"),
    "everydayTipSplitter": MessageLookupByLibrary.simpleMessage(
      "Gorjeta e divisão de conta",
    ),
    "everydayTipSplitterSubtitle": MessageLookupByLibrary.simpleMessage(
      "Divida contas, adicione gorjeta e arredonde por pessoa",
    ),
    "everydayToValue": MessageLookupByLibrary.simpleMessage("Valor final"),
    "everydayTools": MessageLookupByLibrary.simpleMessage(
      "Ferramentas do dia a dia",
    ),
    "everydayTotalContributions": MessageLookupByLibrary.simpleMessage(
      "Total investido",
    ),
    "everydayTotalDays": MessageLookupByLibrary.simpleMessage("Total de dias"),
    "everydayTotalInterest": MessageLookupByLibrary.simpleMessage(
      "Total de juros",
    ),
    "everydayTotalPayment": MessageLookupByLibrary.simpleMessage(
      "Pagamento total",
    ),
    "everydayTripDistance": MessageLookupByLibrary.simpleMessage(
      "Distância da viagem",
    ),
    "everydayTripTotalCost": MessageLookupByLibrary.simpleMessage(
      "Custo total da viagem",
    ),
    "everydayUnitCost": m8,
    "everydayUnitPrice": MessageLookupByLibrary.simpleMessage(
      "Comparador de preço unitário",
    ),
    "everydayUnitPriceSubtitle": MessageLookupByLibrary.simpleMessage(
      "Compare o preço por kg, L ou unidade entre embalagens",
    ),
    "everydayWeeksAndDays": MessageLookupByLibrary.simpleMessage(
      "Semanas e dias",
    ),
    "everydayWeeksDays": m9,
    "everydayYearsMonths": m10,
    "everydayYouSave": MessageLookupByLibrary.simpleMessage("Você economiza"),
    "followSystemTheme": MessageLookupByLibrary.simpleMessage(
      "Seguir aparência do sistema",
    ),
    "followSystemThemeDescription": MessageLookupByLibrary.simpleMessage(
      "Alterna automaticamente entre os temas claro e escuro escolhidos",
    ),
    "formulaAlternate": MessageLookupByLibrary.simpleMessage("Alternativa"),
    "formulaAlternateName": MessageLookupByLibrary.simpleMessage(
      "Nome do cenário alternativo",
    ),
    "formulaBaseline": MessageLookupByLibrary.simpleMessage("Base"),
    "formulaBaselineName": MessageLookupByLibrary.simpleMessage(
      "Nome do cenário base",
    ),
    "formulaCopyComparison": MessageLookupByLibrary.simpleMessage(
      "Copiar comparação",
    ),
    "formulaCustomize": MessageLookupByLibrary.simpleMessage(
      "Personalizar rótulos e cenários",
    ),
    "formulaDelete": MessageLookupByLibrary.simpleMessage("Excluir fórmula"),
    "formulaDeleteMessage": MessageLookupByLibrary.simpleMessage(
      "Excluir esta fórmula salva?",
    ),
    "formulaDifference": MessageLookupByLibrary.simpleMessage(
      "Diferença (alternativa − base)",
    ),
    "formulaDuplicate": MessageLookupByLibrary.simpleMessage(
      "Duplicar fórmula",
    ),
    "formulaEdit": MessageLookupByLibrary.simpleMessage("Editar fórmula"),
    "formulaEmpty": MessageLookupByLibrary.simpleMessage(
      "Nenhuma fórmula salva ainda.",
    ),
    "formulaExampleBmi": MessageLookupByLibrary.simpleMessage("IMC"),
    "formulaExampleCompound": MessageLookupByLibrary.simpleMessage(
      "Juros compostos",
    ),
    "formulaExampleDiscount": MessageLookupByLibrary.simpleMessage(
      "Preço com desconto",
    ),
    "formulaExampleFuel": MessageLookupByLibrary.simpleMessage(
      "Custo de combustível",
    ),
    "formulaExampleLoan": MessageLookupByLibrary.simpleMessage(
      "Parcela mensal de empréstimo",
    ),
    "formulaExampleMargin": MessageLookupByLibrary.simpleMessage(
      "Margem de lucro (%)",
    ),
    "formulaExampleOrderTotal": MessageLookupByLibrary.simpleMessage(
      "Total do pedido",
    ),
    "formulaExampleTax": MessageLookupByLibrary.simpleMessage(
      "Preço com imposto",
    ),
    "formulaExamples": MessageLookupByLibrary.simpleMessage(
      "Exemplos de fórmulas",
    ),
    "formulaExpression": MessageLookupByLibrary.simpleMessage("Expressão"),
    "formulaExpressionHint": MessageLookupByLibrary.simpleMessage(
      "Exemplo: preco * quantidade",
    ),
    "formulaInputLabel": MessageLookupByLibrary.simpleMessage(
      "Rótulo da entrada",
    ),
    "formulaInputUnit": MessageLookupByLibrary.simpleMessage("Unidade"),
    "formulaInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Digite uma expressão válida.",
    ),
    "formulaInvalidInput": MessageLookupByLibrary.simpleMessage(
      "Digite um número válido.",
    ),
    "formulaInvalidName": MessageLookupByLibrary.simpleMessage(
      "Digite um nome para a fórmula.",
    ),
    "formulaLimitReached": MessageLookupByLibrary.simpleMessage(
      "Você pode salvar até 30 fórmulas.",
    ),
    "formulaMoveDown": MessageLookupByLibrary.simpleMessage("Mover para baixo"),
    "formulaMoveUp": MessageLookupByLibrary.simpleMessage("Mover para cima"),
    "formulaName": MessageLookupByLibrary.simpleMessage("Nome da fórmula"),
    "formulaNamedDifference": m11,
    "formulaNew": MessageLookupByLibrary.simpleMessage("Nova fórmula"),
    "formulaNoResult": MessageLookupByLibrary.simpleMessage("Sem resultado"),
    "formulaSave": MessageLookupByLibrary.simpleMessage("Salvar"),
    "formulaSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível salvar as fórmulas.",
    ),
    "formulaSearch": MessageLookupByLibrary.simpleMessage("Pesquisar fórmulas"),
    "formulaTooManyInputs": MessageLookupByLibrary.simpleMessage(
      "Use no máximo 12 entradas nomeadas.",
    ),
    "graphExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Digite uma função de x, como x^2 − 4.",
    ),
    "graphFindIntersection": MessageLookupByLibrary.simpleMessage("Interseção"),
    "graphFindRoot": MessageLookupByLibrary.simpleMessage("Encontrar raiz"),
    "graphIntersectionNotFound": MessageLookupByLibrary.simpleMessage(
      "Nenhuma interseção encontrada neste intervalo.",
    ),
    "graphIntersectionResult": MessageLookupByLibrary.simpleMessage(
      "Interseção aproximada",
    ),
    "graphInvalidRange": MessageLookupByLibrary.simpleMessage(
      "Digite um intervalo finito com mínimo menor que máximo.",
    ),
    "graphInvalidVariables": MessageLookupByLibrary.simpleMessage(
      "Use x e uma resposta anterior (Ans) como variáveis.",
    ),
    "graphKeyPoints": MessageLookupByLibrary.simpleMessage("Pontos principais"),
    "graphMaximum": MessageLookupByLibrary.simpleMessage("Máximo"),
    "graphMinimum": MessageLookupByLibrary.simpleMessage("Mínimo"),
    "graphNoValues": MessageLookupByLibrary.simpleMessage(
      "A função não possui valores finitos neste intervalo.",
    ),
    "graphPlot": MessageLookupByLibrary.simpleMessage("Traçar"),
    "graphPlotHint": MessageLookupByLibrary.simpleMessage(
      "Toque ou arraste na curva para inspecionar valores.",
    ),
    "graphResetView": MessageLookupByLibrary.simpleMessage(
      "Redefinir visualização",
    ),
    "graphRootNeedsBracket": MessageLookupByLibrary.simpleMessage(
      "Escolha um intervalo com sinais opostos nas extremidades ou com raiz em uma extremidade.",
    ),
    "graphRootNotFound": MessageLookupByLibrary.simpleMessage(
      "Não foi possível verificar uma raiz. Tente um intervalo menor onde a função seja contínua.",
    ),
    "graphRootResult": MessageLookupByLibrary.simpleMessage("Raiz aproximada"),
    "graphSecondFunction": MessageLookupByLibrary.simpleMessage(
      "Segunda função g(x) (opcional)",
    ),
    "graphUndefined": MessageLookupByLibrary.simpleMessage("Indefinido"),
    "graphValueTable": MessageLookupByLibrary.simpleMessage(
      "Tabela de valores",
    ),
    "graphXMax": MessageLookupByLibrary.simpleMessage("x máximo"),
    "graphXMin": MessageLookupByLibrary.simpleMessage("x mínimo"),
    "graphYIntercept": MessageLookupByLibrary.simpleMessage("Intercepto em y"),
    "graphZoomIn": MessageLookupByLibrary.simpleMessage("Ampliar"),
    "graphZoomOut": MessageLookupByLibrary.simpleMessage("Reduzir"),
    "hapticFeedback": MessageLookupByLibrary.simpleMessage("Resposta tátil"),
    "hapticFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "Vibrar ao usar os controles da calculadora",
    ),
    "helpAndShortcuts": MessageLookupByLibrary.simpleMessage("Dicas e atalhos"),
    "helpBasics": MessageLookupByLibrary.simpleMessage(
      "Como usar a calculadora",
    ),
    "helpConverter": MessageLookupByLibrary.simpleMessage(
      "Escolha Conversor de unidades em Ferramentas do dia a dia, insira um valor e envie o resultado para a calculadora.",
    ),
    "helpCopy": MessageLookupByLibrary.simpleMessage(
      "Toque no resultado para copiar o número. Após pressionar =, use o botão copiar ao lado da equação para copiar o cálculo completo.",
    ),
    "helpCopyHistory": MessageLookupByLibrary.simpleMessage(
      "Use Copiar todo o histórico ou Copiar cálculos correspondentes em texto simples. Escolha Copiar como TSV para colar em planilhas.",
    ),
    "helpEditOperands": MessageLookupByLibrary.simpleMessage(
      "Toque em qualquer número acima do visor principal para corrigi-lo. Use o botão copiar ao lado de uma equação concluída.",
    ),
    "helpEverydayTools": MessageLookupByLibrary.simpleMessage(
      "Abra Ferramentas do dia a dia na barra superior para dividir contas, comparar preços unitários ou converter unidades.",
    ),
    "helpHistory": MessageLookupByLibrary.simpleMessage(
      "O histórico guarda até 100 cálculos. Toque em um item para reutilizar o resultado ou escolha Editar cálculo. Deslize para excluir e toque em Desfazer para restaurar.",
    ),
    "helpKeyboard": MessageLookupByLibrary.simpleMessage("Atalhos de teclado"),
    "helpPaste": MessageLookupByLibrary.simpleMessage(
      "Colar aceita um único número finito, incluindo separadores de milhar ou notação científica. Expressões e outros textos são rejeitados.",
    ),
    "helpPercent": MessageLookupByLibrary.simpleMessage(
      "Use + ou − com % para ajustar um valor por uma porcentagem. Por exemplo, 200 + 10% = 220.",
    ),
    "helpPremiumFormulas": MessageLookupByLibrary.simpleMessage(
      "Abra uma fórmula salva para comparar cenários. Escolha Editar fórmula para alterar expressão, rótulos, unidades ou nomes dos cenários.",
    ),
    "helpPremiumScientific": MessageLookupByLibrary.simpleMessage(
      "Escolha Graus ou Radianos na calculadora científica antes de usar funções trigonométricas.",
    ),
    "helpPremiumShortcut": MessageLookupByLibrary.simpleMessage(
      "Toque em Ferramentas Premium na barra superior para abrir qualquer ferramenta Premium.",
    ),
    "helpScientificAdvanced": MessageLookupByLibrary.simpleMessage(
      "Use Ans para reutilizar o último resultado científico, EXP para expoentes e ENG para notação de engenharia. Abra Gráfico para traçar funções, ver tabelas ou encontrar raízes.",
    ),
    "helpUndo": MessageLookupByLibrary.simpleMessage(
      "Use Desfazer para restaurar entradas recentes. Agitar para desfazer e resposta tátil podem ser ajustados em Configurações de entrada.",
    ),
    "highContrast": MessageLookupByLibrary.simpleMessage("Alto contraste"),
    "highContrastDescription": MessageLookupByLibrary.simpleMessage(
      "Melhora o contraste de números e controles mantendo o tema selecionado.",
    ),
    "history": MessageLookupByLibrary.simpleMessage("Histórico"),
    "historyAverage": m12,
    "historyCalculationName": MessageLookupByLibrary.simpleMessage(
      "Nome do cálculo",
    ),
    "historyCopyAsTsv": MessageLookupByLibrary.simpleMessage("Copiar como TSV"),
    "historyDeleted": MessageLookupByLibrary.simpleMessage("Cálculo excluído"),
    "historyEarlier": MessageLookupByLibrary.simpleMessage("Anteriores"),
    "historyEditCalculation": MessageLookupByLibrary.simpleMessage(
      "Editar cálculo",
    ),
    "historyEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Os cálculos concluídos aparecem aqui para pesquisar, fixar ou reutilizar.",
    ),
    "historyEntryActions": MessageLookupByLibrary.simpleMessage(
      "Ações do cálculo",
    ),
    "historyExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Tente (2 + 3) × 4 ou 200 + 10%.",
    ),
    "historyInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Digite uma expressão aritmética válida.",
    ),
    "historyNameCalculation": MessageLookupByLibrary.simpleMessage(
      "Nomear cálculo",
    ),
    "historyNameTooLong": MessageLookupByLibrary.simpleMessage(
      "Use um nome mais curto.",
    ),
    "historyPinCalculation": MessageLookupByLibrary.simpleMessage(
      "Fixar cálculo",
    ),
    "historyPinLimit": MessageLookupByLibrary.simpleMessage(
      "Você pode fixar até 25 cálculos.",
    ),
    "historyPinned": MessageLookupByLibrary.simpleMessage("Fixados"),
    "historyPinnedOnly": MessageLookupByLibrary.simpleMessage(
      "Somente fixados",
    ),
    "historyRenameCalculation": MessageLookupByLibrary.simpleMessage(
      "Renomear cálculo",
    ),
    "historyToday": MessageLookupByLibrary.simpleMessage("Hoje"),
    "historyUnpinCalculation": MessageLookupByLibrary.simpleMessage(
      "Desafixar cálculo",
    ),
    "historyUseAverage": MessageLookupByLibrary.simpleMessage("Usar méd."),
    "historyUseSum": MessageLookupByLibrary.simpleMessage("Usar soma"),
    "historyVisibleSum": m13,
    "historyYesterday": MessageLookupByLibrary.simpleMessage("Ontem"),
    "increasePeople": MessageLookupByLibrary.simpleMessage("Aumentar pessoas"),
    "inputSettings": MessageLookupByLibrary.simpleMessage(
      "Configurações de entrada",
    ),
    "invalidPaste": MessageLookupByLibrary.simpleMessage(
      "Copie um número válido para colar.",
    ),
    "keypadDone": MessageLookupByLibrary.simpleMessage("Concluir"),
    "keypadNext": MessageLookupByLibrary.simpleMessage("Próximo"),
    "lightTheme": MessageLookupByLibrary.simpleMessage("Tema claro"),
    "linkCopied": m14,
    "memoryAdd": MessageLookupByLibrary.simpleMessage("Somar à memória"),
    "memoryBar": MessageLookupByLibrary.simpleMessage("Teclas de memória"),
    "memoryBarDescription": MessageLookupByLibrary.simpleMessage(
      "Exibe MC, MR, M+ e M− acima do teclado",
    ),
    "memoryClear": MessageLookupByLibrary.simpleMessage("Limpar memória"),
    "memoryRecall": MessageLookupByLibrary.simpleMessage("Recuperar memória"),
    "memoryStore": MessageLookupByLibrary.simpleMessage("Guardar na memória"),
    "memorySubtract": MessageLookupByLibrary.simpleMessage(
      "Subtrair da memória",
    ),
    "multiply": MessageLookupByLibrary.simpleMessage("Multiplicar"),
    "noCalculationsYet": MessageLookupByLibrary.simpleMessage(
      "Nenhum cálculo ainda",
    ),
    "noHistoryMatches": MessageLookupByLibrary.simpleMessage(
      "Nenhum cálculo correspondente",
    ),
    "operandChanged": MessageLookupByLibrary.simpleMessage(
      "O cálculo mudou. Feche esta caixa e toque no número novamente.",
    ),
    "pasteNumber": MessageLookupByLibrary.simpleMessage("Colar número"),
    "pasted": MessageLookupByLibrary.simpleMessage("Número colado"),
    "percent": MessageLookupByLibrary.simpleMessage("Porcentagem"),
    "premium": MessageLookupByLibrary.simpleMessage("SwiftSum Premium"),
    "premiumActive": MessageLookupByLibrary.simpleMessage(
      "Premium está ativo.",
    ),
    "premiumAdFree": MessageLookupByLibrary.simpleMessage(
      "Calculadora sem anúncios",
    ),
    "premiumBuy": MessageLookupByLibrary.simpleMessage("Comprar Premium"),
    "premiumCheckPrice": MessageLookupByLibrary.simpleMessage(
      "Ver preço na App Store",
    ),
    "premiumCheckPriceGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Ver preço no Google Play",
    ),
    "premiumFailed": MessageLookupByLibrary.simpleMessage(
      "A App Store não pôde concluir a solicitação. Tente novamente.",
    ),
    "premiumFailedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "O Google Play não pôde concluir a solicitação. Tente novamente.",
    ),
    "premiumFormulasDescription": MessageLookupByLibrary.simpleMessage(
      "Salve suas fórmulas e compare dois conjuntos de valores",
    ),
    "premiumGraphDescription": MessageLookupByLibrary.simpleMessage(
      "Desenhe uma ou duas funções e encontre raízes e interseções",
    ),
    "premiumNotPurchased": MessageLookupByLibrary.simpleMessage(
      "Nenhuma compra Premium encontrada para esta conta Apple.",
    ),
    "premiumNotPurchasedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Nenhuma compra Premium encontrada para esta conta Google.",
    ),
    "premiumOffer": MessageLookupByLibrary.simpleMessage(
      "Uma compra única desbloqueia todas as ferramentas e remove anúncios.",
    ),
    "premiumOfferToolsOnly": MessageLookupByLibrary.simpleMessage(
      "Uma compra única desbloqueia todas as ferramentas.",
    ),
    "premiumPending": MessageLookupByLibrary.simpleMessage(
      "A compra está aguardando aprovação.",
    ),
    "premiumPreview": MessageLookupByLibrary.simpleMessage("Prévia"),
    "premiumPreviewHint": MessageLookupByLibrary.simpleMessage(
      "Toque em uma ferramenta para ver uma prévia.",
    ),
    "premiumProgrammerDescription": MessageLookupByLibrary.simpleMessage(
      "Converta entre HEX, DEC, OCT e BIN, com operações bit a bit",
    ),
    "premiumRestore": MessageLookupByLibrary.simpleMessage("Restaurar compras"),
    "premiumRestored": MessageLookupByLibrary.simpleMessage(
      "Compra Premium restaurada.",
    ),
    "premiumScientificDescription": MessageLookupByLibrary.simpleMessage(
      "Trigonometria, logaritmos, potências e frações, com histórico próprio",
    ),
    "premiumTools": MessageLookupByLibrary.simpleMessage("Ferramentas Premium"),
    "premiumUnavailable": MessageLookupByLibrary.simpleMessage(
      "Premium está temporariamente indisponível.",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Política de privacidade",
    ),
    "programmerBitwise": MessageLookupByLibrary.simpleMessage(
      "Operação bit a bit",
    ),
    "programmerInputBase": MessageLookupByLibrary.simpleMessage(
      "Base de entrada",
    ),
    "programmerMode": MessageLookupByLibrary.simpleMessage(
      "Conversor de bases (programador)",
    ),
    "programmerSecondValue": MessageLookupByLibrary.simpleMessage(
      "Segundo inteiro",
    ),
    "programmerValue": MessageLookupByLibrary.simpleMessage("Número inteiro"),
    "rateApp": MessageLookupByLibrary.simpleMessage("Avaliar este app"),
    "redo": MessageLookupByLibrary.simpleMessage("Refazer"),
    "repeatEquals": MessageLookupByLibrary.simpleMessage("Repetir igual"),
    "repeatEqualsDescription": MessageLookupByLibrary.simpleMessage(
      "Pressionar = novamente repete a última operação",
    ),
    "reusableFormulas": MessageLookupByLibrary.simpleMessage(
      "Fórmulas reutilizáveis",
    ),
    "reuseResult": MessageLookupByLibrary.simpleMessage("Usar este resultado"),
    "roundUpPerPerson": MessageLookupByLibrary.simpleMessage(
      "Arredondar para cima por pessoa",
    ),
    "scientificArgumentSeparator": MessageLookupByLibrary.simpleMessage(
      "Separador de argumentos",
    ),
    "scientificCalculator": MessageLookupByLibrary.simpleMessage(
      "Calculadora científica",
    ),
    "scientificCloseParenthesis": MessageLookupByLibrary.simpleMessage(
      "Fechar parêntese",
    ),
    "scientificDegrees": MessageLookupByLibrary.simpleMessage("Graus"),
    "scientificDivideByZero": MessageLookupByLibrary.simpleMessage(
      "Altere o divisor para um valor diferente de zero.",
    ),
    "scientificDomainError": MessageLookupByLibrary.simpleMessage(
      "Verifique os valores permitidos para esta operação.",
    ),
    "scientificEngineeringNotation": MessageLookupByLibrary.simpleMessage(
      "Notação de engenharia",
    ),
    "scientificErrorPosition": m15,
    "scientificEvaluate": MessageLookupByLibrary.simpleMessage("Calcular"),
    "scientificExponentEntry": MessageLookupByLibrary.simpleMessage(
      "Expoente científico",
    ),
    "scientificExpression": MessageLookupByLibrary.simpleMessage("Expressão"),
    "scientificExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "Use * para multiplicação. Tente 2 * sin(30) + sqrt(9).",
    ),
    "scientificFactorial": MessageLookupByLibrary.simpleMessage("Fatorial"),
    "scientificFraction": MessageLookupByLibrary.simpleMessage("Fração"),
    "scientificGraph": MessageLookupByLibrary.simpleMessage("Gráfico"),
    "scientificHideKeyboard": MessageLookupByLibrary.simpleMessage(
      "Ocultar teclado do sistema",
    ),
    "scientificHistory": MessageLookupByLibrary.simpleMessage(
      "Histórico científico",
    ),
    "scientificInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "Digite uma expressão válida com resultado finito.",
    ),
    "scientificMissingParen": MessageLookupByLibrary.simpleMessage(
      "Adicione um parêntese de fechamento.",
    ),
    "scientificNoAnswer": MessageLookupByLibrary.simpleMessage(
      "Calcule um resultado antes de usar Ans.",
    ),
    "scientificOpenParenthesis": MessageLookupByLibrary.simpleMessage(
      "Abrir parêntese",
    ),
    "scientificOverflow": MessageLookupByLibrary.simpleMessage(
      "O resultado está fora do intervalo suportado.",
    ),
    "scientificPower": MessageLookupByLibrary.simpleMessage("Potência"),
    "scientificPreview": MessageLookupByLibrary.simpleMessage("Prévia"),
    "scientificPreviousAnswer": MessageLookupByLibrary.simpleMessage(
      "Resposta anterior",
    ),
    "scientificRadians": MessageLookupByLibrary.simpleMessage("Radianos"),
    "scientificResult": MessageLookupByLibrary.simpleMessage("Resultado"),
    "scientificShowKeyboard": MessageLookupByLibrary.simpleMessage(
      "Mostrar teclado do sistema",
    ),
    "scientificSyntaxError": MessageLookupByLibrary.simpleMessage(
      "Verifique a expressão próxima ao cursor.",
    ),
    "scientificTooDeep": MessageLookupByLibrary.simpleMessage(
      "Use menos operações aninhadas.",
    ),
    "scientificTooLong": MessageLookupByLibrary.simpleMessage(
      "Encurte a expressão.",
    ),
    "scientificUnknownFunction": m16,
    "scientificUnknownVariable": m17,
    "searchHistory": MessageLookupByLibrary.simpleMessage(
      "Pesquisar histórico",
    ),
    "sendFeedback": MessageLookupByLibrary.simpleMessage("Enviar comentários"),
    "sendFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "Relate um problema ou sugira uma melhoria por e-mail",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Configurações"),
    "shakeToUndo": MessageLookupByLibrary.simpleMessage("Agitar para desfazer"),
    "shakeToUndoDescription": MessageLookupByLibrary.simpleMessage(
      "Desfazer a última entrada agitando o telefone",
    ),
    "shortcutBackspace": MessageLookupByLibrary.simpleMessage(
      "Apagar o último dígito",
    ),
    "shortcutClear": MessageLookupByLibrary.simpleMessage("Limpar entrada"),
    "shortcutEquals": MessageLookupByLibrary.simpleMessage("Calcular"),
    "shortcutHistory": MessageLookupByLibrary.simpleMessage(
      "Alternar histórico",
    ),
    "shortcutNumbers": MessageLookupByLibrary.simpleMessage(
      "Números e teclado numérico",
    ),
    "shortcutOperators": MessageLookupByLibrary.simpleMessage(
      "Somar, subtrair, multiplicar, dividir, porcentagem e separador decimal",
    ),
    "shortcutPaste": MessageLookupByLibrary.simpleMessage("Colar um número"),
    "shortcutRedo": MessageLookupByLibrary.simpleMessage("Refazer entrada"),
    "shortcutTools": MessageLookupByLibrary.simpleMessage(
      "Abrir ferramentas do dia a dia",
    ),
    "shortcutUndo": MessageLookupByLibrary.simpleMessage("Desfazer entrada"),
    "soundEffects": MessageLookupByLibrary.simpleMessage("Som das teclas"),
    "soundEffectsDescription": MessageLookupByLibrary.simpleMessage(
      "Reproduz um clique sutil ao pressionar as teclas",
    ),
    "statsAppendDisplay": m18,
    "statsCount": MessageLookupByLibrary.simpleMessage("Quantidade"),
    "statsEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Digite ou cole números acima para ver as estatísticas.",
    ),
    "statsInputHint": m19,
    "statsInputLabel": MessageLookupByLibrary.simpleMessage(
      "Números (separados por vírgula, espaço ou linha)",
    ),
    "statsInputLabelSemicolon": MessageLookupByLibrary.simpleMessage(
      "Números (separados por ponto e vírgula, espaço ou linha)",
    ),
    "statsMean": MessageLookupByLibrary.simpleMessage("Média"),
    "statsMedian": MessageLookupByLibrary.simpleMessage("Mediana"),
    "statsMinMax": MessageLookupByLibrary.simpleMessage("Mín. / Máx."),
    "statsSampleValues": MessageLookupByLibrary.simpleMessage("Exemplo"),
    "statsStdDev": MessageLookupByLibrary.simpleMessage("Desvio padrão (σ)"),
    "statsSum": MessageLookupByLibrary.simpleMessage("Soma"),
    "subtract": MessageLookupByLibrary.simpleMessage("Subtrair"),
    "theme": MessageLookupByLibrary.simpleMessage("Tema"),
    "themeActiveLabel": m20,
    "themeFilterAll": MessageLookupByLibrary.simpleMessage("Todos"),
    "themeFilterDark": MessageLookupByLibrary.simpleMessage("Escuro"),
    "themeFilterLight": MessageLookupByLibrary.simpleMessage("Claro"),
    "thousandsSeparator": MessageLookupByLibrary.simpleMessage(
      "Separador de milhar",
    ),
    "thousandsSeparatorDescription": m21,
    "undo": MessageLookupByLibrary.simpleMessage("Desfazer"),
    "unitConverter": MessageLookupByLibrary.simpleMessage(
      "Conversor de unidades",
    ),
    "unitConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "Comprimento, massa, volume, temp., área, velocidade, dados, tempo, energia e pressão",
    ),
    "useCurrentDisplay": m22,
    "version": MessageLookupByLibrary.simpleMessage("Versão"),
  };
}
