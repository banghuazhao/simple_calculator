// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh locale. All the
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
  String get localeName => 'zh';

  static String m0(date) => "内置汇率（${date}）";

  static String m1(date) => "${date}的汇率";

  static String m2(item) => "${item} 最划算。";

  static String m3(letter) => "商品 ${letter}";

  static String m4(amount) => "1 人支付 ${amount}";

  static String m5(people, amount) => "${people} 人各支付 ${amount}";

  static String m6(percent, savings, unit) =>
      "节省 ${percent}%（每 ${unit} 省 ${savings}）";

  static String m7(time) => "缩短 ${time}";

  static String m8(price, unit) => "每 ${unit} ${price}";

  static String m9(weeks, days) => "${weeks}周 ${days}天";

  static String m10(years, months) => "${years}年 ${months}个月";

  static String m11(alternate, baseline) => "差值（${alternate} − ${baseline}）";

  static String m12(average) => "均值：${average}";

  static String m13(count, total) => "总计（${count} 项）：${total}";

  static String m14(address) => "无法直接打开，已复制 ${address}";

  static String m15(message, position) => "${message}（第 ${position} 个字符）";

  static String m16(name) => "未知函数 ${name}。";

  static String m17(name) => "请用数字或 Ans 替换 ${name}。";

  static String m18(value) => "添加当前值 (${value})";

  static String m19(example) => "例如：${example}";

  static String m20(name) => "当前：${name}";

  static String m21(example) => "在大数字中按千位分组，例如 ${example}";

  static String m22(value) => "使用当前数值（${value}）";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "Classic_15_Puzzle": MessageLookupByLibrary.simpleMessage("十五数字华容道"),
    "Classic_2048": MessageLookupByLibrary.simpleMessage("经典2048"),
    "Classic_Memory_Game": MessageLookupByLibrary.simpleMessage("经典记忆游戏"),
    "Classic_Minesweeper": MessageLookupByLibrary.simpleMessage("经典扫雷"),
    "Classic_Reversi": MessageLookupByLibrary.simpleMessage("经典黑白棋"),
    "Classic_Tic_Tac_Toe": MessageLookupByLibrary.simpleMessage("经典井字棋"),
    "Crazy_Pyramid": MessageLookupByLibrary.simpleMessage("疯狂金字塔"),
    "Easy_Unit": MessageLookupByLibrary.simpleMessage("易换算"),
    "Falling_Block_Puzzle": MessageLookupByLibrary.simpleMessage("经典俄罗斯掌机方块"),
    "Flappy_Fish": MessageLookupByLibrary.simpleMessage("飞扬的小鱼"),
    "Fling_Knife": MessageLookupByLibrary.simpleMessage("西瓜飞刀"),
    "Garden_Catch_Bugs": MessageLookupByLibrary.simpleMessage("抓虫子"),
    "How_to_change_level": MessageLookupByLibrary.simpleMessage("怎样调节游戏难度?"),
    "How_to_change_level_explain": MessageLookupByLibrary.simpleMessage(
      "您可以在游戏开始前或点击重置按钮后通过点击左右按钮来调节关卡.",
    ),
    "Image_Guru": MessageLookupByLibrary.simpleMessage("咕噜滤镜"),
    "Instant_Face": MessageLookupByLibrary.simpleMessage("Instant Face"),
    "Minesweeper_Go": MessageLookupByLibrary.simpleMessage("经典扫雷"),
    "More": MessageLookupByLibrary.simpleMessage("更多"),
    "MoreApps": MessageLookupByLibrary.simpleMessage("更多App"),
    "Onlynote": MessageLookupByLibrary.simpleMessage("极简备忘录"),
    "Relaxing_Up": MessageLookupByLibrary.simpleMessage("冥想Up"),
    "Saving_Ambulance": MessageLookupByLibrary.simpleMessage("拯救救护车"),
    "Simple_Calculator": MessageLookupByLibrary.simpleMessage("极简计算器"),
    "Simple_English_Dictionary": MessageLookupByLibrary.simpleMessage("极简英文字典"),
    "Solitaire_Guru": MessageLookupByLibrary.simpleMessage("纸牌大师"),
    "Space_Jumper": MessageLookupByLibrary.simpleMessage("你喜欢的跳跳乐"),
    "Sudoku_Lovers": MessageLookupByLibrary.simpleMessage("数独迷"),
    "TripMark": MessageLookupByLibrary.simpleMessage("旅行规划师"),
    "We_Play_Piano": MessageLookupByLibrary.simpleMessage("弹钢琴"),
    "World_Weather_Live": MessageLookupByLibrary.simpleMessage("极简天气"),
    "Yes_Habit": MessageLookupByLibrary.simpleMessage("签签习惯"),
    "aboutAndSupport": MessageLookupByLibrary.simpleMessage("支持与关于"),
    "adPrivacyOptions": MessageLookupByLibrary.simpleMessage("广告隐私选项"),
    "adPrivacyUnavailable": MessageLookupByLibrary.simpleMessage(
      "无法打开广告隐私选项，请检查网络后重试。",
    ),
    "add": MessageLookupByLibrary.simpleMessage("加上"),
    "allClear": MessageLookupByLibrary.simpleMessage("全部清除"),
    "alwaysOnTop": MessageLookupByLibrary.simpleMessage("窗口置顶"),
    "alwaysOnTopDescription": MessageLookupByLibrary.simpleMessage(
      "在 macOS 上让 SwiftSum 保持在其他窗口上方",
    ),
    "background_music": MessageLookupByLibrary.simpleMessage("背景音乐"),
    "backspace": MessageLookupByLibrary.simpleMessage("退格"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage("备份与恢复"),
    "backupCopied": MessageLookupByLibrary.simpleMessage("已将备份 JSON 复制到剪贴板。"),
    "backupExport": MessageLookupByLibrary.simpleMessage("导出备份"),
    "backupExportDescription": MessageLookupByLibrary.simpleMessage(
      "将历史记录、公式、主题和设置复制为 JSON",
    ),
    "backupImport": MessageLookupByLibrary.simpleMessage("导入备份"),
    "backupImportAction": MessageLookupByLibrary.simpleMessage("恢复"),
    "backupImportDescription": MessageLookupByLibrary.simpleMessage(
      "从 JSON 备份恢复已保存的数据",
    ),
    "backupImportFailed": MessageLookupByLibrary.simpleMessage(
      "无效的备份 JSON，未作任何更改。",
    ),
    "backupImportSuccess": MessageLookupByLibrary.simpleMessage("备份已恢复。"),
    "backupPasteHint": MessageLookupByLibrary.simpleMessage(
      "粘贴 SwiftSum JSON 备份",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("取消"),
    "changeSign": MessageLookupByLibrary.simpleMessage("切换正负号"),
    "clear": MessageLookupByLibrary.simpleMessage("清空"),
    "clearAllHistory": MessageLookupByLibrary.simpleMessage("全部清空"),
    "clearEntry": MessageLookupByLibrary.simpleMessage("清除当前输入"),
    "clearHistoryMessage": MessageLookupByLibrary.simpleMessage(
      "这将删除所有已保存的计算记录。",
    ),
    "clearHistoryTitle": MessageLookupByLibrary.simpleMessage("清空历史记录？"),
    "clearInput": MessageLookupByLibrary.simpleMessage("清除输入"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("清除搜索"),
    "clipboardUnavailable": MessageLookupByLibrary.simpleMessage(
      "剪贴板暂时不可用，请重试。",
    ),
    "commaDecimal": MessageLookupByLibrary.simpleMessage("逗号小数点"),
    "commaDecimalDescription": MessageLookupByLibrary.simpleMessage(
      "使用逗号作为小数点，例如 1.234,56",
    ),
    "converterAcre": MessageLookupByLibrary.simpleMessage("英亩"),
    "converterAllUnits": MessageLookupByLibrary.simpleMessage("全部单位换算"),
    "converterAmount": MessageLookupByLibrary.simpleMessage("数值"),
    "converterArea": MessageLookupByLibrary.simpleMessage("面积"),
    "converterAtmosphere": MessageLookupByLibrary.simpleMessage("标准大气压"),
    "converterBar": MessageLookupByLibrary.simpleMessage("巴 (bar)"),
    "converterBtu": MessageLookupByLibrary.simpleMessage("英热单位 (BTU)"),
    "converterByte": MessageLookupByLibrary.simpleMessage("字节"),
    "converterCalorie": MessageLookupByLibrary.simpleMessage("卡路里"),
    "converterCelsius": MessageLookupByLibrary.simpleMessage("摄氏度"),
    "converterCentimeter": MessageLookupByLibrary.simpleMessage("厘米"),
    "converterData": MessageLookupByLibrary.simpleMessage("数据存储"),
    "converterDay": MessageLookupByLibrary.simpleMessage("天"),
    "converterEnergy": MessageLookupByLibrary.simpleMessage("能量"),
    "converterFahrenheit": MessageLookupByLibrary.simpleMessage("华氏度"),
    "converterFoot": MessageLookupByLibrary.simpleMessage("英尺"),
    "converterFrom": MessageLookupByLibrary.simpleMessage("原单位"),
    "converterGigabyte": MessageLookupByLibrary.simpleMessage("吉字节"),
    "converterGram": MessageLookupByLibrary.simpleMessage("克"),
    "converterHectare": MessageLookupByLibrary.simpleMessage("公顷"),
    "converterHour": MessageLookupByLibrary.simpleMessage("小时"),
    "converterInch": MessageLookupByLibrary.simpleMessage("英寸"),
    "converterJoule": MessageLookupByLibrary.simpleMessage("焦耳"),
    "converterKelvin": MessageLookupByLibrary.simpleMessage("开尔文"),
    "converterKilobyte": MessageLookupByLibrary.simpleMessage("千字节"),
    "converterKilocalorie": MessageLookupByLibrary.simpleMessage("千卡（大卡）"),
    "converterKilogram": MessageLookupByLibrary.simpleMessage("千克"),
    "converterKilojoule": MessageLookupByLibrary.simpleMessage("千焦"),
    "converterKilometer": MessageLookupByLibrary.simpleMessage("千米"),
    "converterKilopascal": MessageLookupByLibrary.simpleMessage("千帕 (kPa)"),
    "converterKilowattHour": MessageLookupByLibrary.simpleMessage("千瓦时（度）"),
    "converterKmPerHour": MessageLookupByLibrary.simpleMessage("千米/小时"),
    "converterKnot": MessageLookupByLibrary.simpleMessage("节"),
    "converterLength": MessageLookupByLibrary.simpleMessage("长度"),
    "converterLiter": MessageLookupByLibrary.simpleMessage("升"),
    "converterMass": MessageLookupByLibrary.simpleMessage("质量"),
    "converterMegabyte": MessageLookupByLibrary.simpleMessage("兆字节"),
    "converterMeter": MessageLookupByLibrary.simpleMessage("米"),
    "converterMetersPerSecond": MessageLookupByLibrary.simpleMessage("米/秒"),
    "converterMile": MessageLookupByLibrary.simpleMessage("英里"),
    "converterMilesPerHour": MessageLookupByLibrary.simpleMessage("英里/小时"),
    "converterMilligram": MessageLookupByLibrary.simpleMessage("毫克"),
    "converterMilliliter": MessageLookupByLibrary.simpleMessage("毫升"),
    "converterMillimeter": MessageLookupByLibrary.simpleMessage("毫米"),
    "converterMinute": MessageLookupByLibrary.simpleMessage("分钟"),
    "converterMmHg": MessageLookupByLibrary.simpleMessage("毫米汞柱"),
    "converterOunce": MessageLookupByLibrary.simpleMessage("盎司"),
    "converterPinPair": MessageLookupByLibrary.simpleMessage("置顶单位组合"),
    "converterPinnedPairs": MessageLookupByLibrary.simpleMessage("常用预设"),
    "converterPound": MessageLookupByLibrary.simpleMessage("磅"),
    "converterPressure": MessageLookupByLibrary.simpleMessage("压强"),
    "converterPsi": MessageLookupByLibrary.simpleMessage("磅力/平方英寸 (PSI)"),
    "converterSecond": MessageLookupByLibrary.simpleMessage("秒"),
    "converterSpeed": MessageLookupByLibrary.simpleMessage("速度"),
    "converterSquareCentimeter": MessageLookupByLibrary.simpleMessage("平方厘米"),
    "converterSquareFoot": MessageLookupByLibrary.simpleMessage("平方英尺"),
    "converterSquareInch": MessageLookupByLibrary.simpleMessage("平方英寸"),
    "converterSquareKilometer": MessageLookupByLibrary.simpleMessage("平方公里"),
    "converterSquareMeter": MessageLookupByLibrary.simpleMessage("平方米"),
    "converterSquareMile": MessageLookupByLibrary.simpleMessage("平方英里"),
    "converterSwap": MessageLookupByLibrary.simpleMessage("交换单位"),
    "converterTablespoon": MessageLookupByLibrary.simpleMessage("汤匙"),
    "converterTeaspoon": MessageLookupByLibrary.simpleMessage("茶匙"),
    "converterTemperature": MessageLookupByLibrary.simpleMessage("温度"),
    "converterTerabyte": MessageLookupByLibrary.simpleMessage("太字节"),
    "converterTime": MessageLookupByLibrary.simpleMessage("时间"),
    "converterTo": MessageLookupByLibrary.simpleMessage("目标单位"),
    "converterTonne": MessageLookupByLibrary.simpleMessage("吨"),
    "converterUkFluidOunce": MessageLookupByLibrary.simpleMessage("英制液盎司"),
    "converterUkGallon": MessageLookupByLibrary.simpleMessage("英制加仑"),
    "converterUnpinPair": MessageLookupByLibrary.simpleMessage("取消置顶单位组合"),
    "converterUsCup": MessageLookupByLibrary.simpleMessage("美制杯"),
    "converterUsFluidOunce": MessageLookupByLibrary.simpleMessage("美制液体盎司"),
    "converterUsGallon": MessageLookupByLibrary.simpleMessage("美制加仑"),
    "converterVolume": MessageLookupByLibrary.simpleMessage("体积"),
    "converterWattHour": MessageLookupByLibrary.simpleMessage("瓦时"),
    "converterWeek": MessageLookupByLibrary.simpleMessage("周"),
    "converterYard": MessageLookupByLibrary.simpleMessage("码"),
    "copied": MessageLookupByLibrary.simpleMessage("已复制"),
    "copyAllHistory": MessageLookupByLibrary.simpleMessage("复制全部历史记录"),
    "copyCalculation": MessageLookupByLibrary.simpleMessage("复制计算过程"),
    "copyMatchingHistory": MessageLookupByLibrary.simpleMessage("复制匹配的计算记录"),
    "copyResult": MessageLookupByLibrary.simpleMessage("复制结果"),
    "copySummary": MessageLookupByLibrary.simpleMessage("复制摘要"),
    "currencyConverter": MessageLookupByLibrary.simpleMessage("汇率换算"),
    "currencyConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "20 种货币，每日汇率自动更新，离线也能用",
    ),
    "currencyCustomRate": MessageLookupByLibrary.simpleMessage("自定义汇率"),
    "currencyCustomRateActive": MessageLookupByLibrary.simpleMessage(
      "正在使用自定义汇率",
    ),
    "currencyOfflineRates": m0,
    "currencyPinPair": MessageLookupByLibrary.simpleMessage("置顶货币组合"),
    "currencyPopularConversions": MessageLookupByLibrary.simpleMessage(
      "其他常用货币",
    ),
    "currencyRate": MessageLookupByLibrary.simpleMessage("汇率"),
    "currencyRefreshFailed": MessageLookupByLibrary.simpleMessage(
      "无法刷新汇率，已继续使用已保存的汇率。",
    ),
    "currencyRefreshRates": MessageLookupByLibrary.simpleMessage("刷新汇率"),
    "currencyRefreshSuccess": MessageLookupByLibrary.simpleMessage("汇率已更新。"),
    "currencyResetRate": MessageLookupByLibrary.simpleMessage("重置汇率"),
    "currencyUnpinPair": MessageLookupByLibrary.simpleMessage("取消置顶货币组合"),
    "currencyUpdatedAt": m1,
    "customTheme": MessageLookupByLibrary.simpleMessage("自定义主题"),
    "customThemeApply": MessageLookupByLibrary.simpleMessage("应用自定义主题"),
    "customThemeBackground": MessageLookupByLibrary.simpleMessage("背景色"),
    "customThemeContrastGood": MessageLookupByLibrary.simpleMessage(
      "对比度检测：通过 WCAG AA",
    ),
    "customThemeDescription": MessageLookupByLibrary.simpleMessage(
      "自定义配色并实时检测对比度",
    ),
    "customThemeFunctionKeys": MessageLookupByLibrary.simpleMessage("功能键"),
    "customThemeNumberKeys": MessageLookupByLibrary.simpleMessage("数字键"),
    "customThemeOperatorKeys": MessageLookupByLibrary.simpleMessage("运算符键"),
    "darkTheme": MessageLookupByLibrary.simpleMessage("深色主题"),
    "decimalPoint": MessageLookupByLibrary.simpleMessage("小数点"),
    "decreasePeople": MessageLookupByLibrary.simpleMessage("减少人数"),
    "deleteCalculation": MessageLookupByLibrary.simpleMessage("删除计算记录"),
    "divide": MessageLookupByLibrary.simpleMessage("除以"),
    "editFirstOperand": MessageLookupByLibrary.simpleMessage("编辑第一个数字"),
    "editSecondOperand": MessageLookupByLibrary.simpleMessage("编辑第二个数字"),
    "equals": MessageLookupByLibrary.simpleMessage("等于"),
    "error": MessageLookupByLibrary.simpleMessage("错误"),
    "everydayAbsoluteChange": MessageLookupByLibrary.simpleMessage("变化量"),
    "everydayAddItem": MessageLookupByLibrary.simpleMessage("添加商品"),
    "everydayAnnualRate": MessageLookupByLibrary.simpleMessage("年利率（%）"),
    "everydayBestValue": m2,
    "everydayBill": MessageLookupByLibrary.simpleMessage("账单金额"),
    "everydayBillTotal": MessageLookupByLibrary.simpleMessage("含小费总额"),
    "everydayBusinessDays": MessageLookupByLibrary.simpleMessage("工作日（周一至周五）"),
    "everydayCategoryConverters": MessageLookupByLibrary.simpleMessage(
      "换算、出行与统计",
    ),
    "everydayCategoryFinance": MessageLookupByLibrary.simpleMessage("理财与商业"),
    "everydayCategoryShopping": MessageLookupByLibrary.simpleMessage("购物与餐饮"),
    "everydayCompoundMonthly": MessageLookupByLibrary.simpleMessage("按月"),
    "everydayCompoundQuarterly": MessageLookupByLibrary.simpleMessage("按季"),
    "everydayCompoundTab": MessageLookupByLibrary.simpleMessage("复利"),
    "everydayCompoundYearly": MessageLookupByLibrary.simpleMessage("按年"),
    "everydayCompoundingFrequency": MessageLookupByLibrary.simpleMessage(
      "复利频率",
    ),
    "everydayCost": MessageLookupByLibrary.simpleMessage("成本"),
    "everydayCostPerPerson": MessageLookupByLibrary.simpleMessage("人均油费"),
    "everydayCount": MessageLookupByLibrary.simpleMessage("件数"),
    "everydayCountError": MessageLookupByLibrary.simpleMessage("请输入正整数。"),
    "everydayCurrentCalculatorValue": MessageLookupByLibrary.simpleMessage(
      "当前计算器数值",
    ),
    "everydayDateAddTab": MessageLookupByLibrary.simpleMessage("日期推算"),
    "everydayDateCalculator": MessageLookupByLibrary.simpleMessage("日期计算器"),
    "everydayDateCalculatorSubtitle": MessageLookupByLibrary.simpleMessage(
      "计算日期间隔与工作日，或推算前后天数",
    ),
    "everydayDateDifferenceTab": MessageLookupByLibrary.simpleMessage("日期间隔"),
    "everydayDaysOffset": MessageLookupByLibrary.simpleMessage("天数（负数表示往前）"),
    "everydayDiscountPercent": MessageLookupByLibrary.simpleMessage("折扣（%）"),
    "everydayDiscountTax": MessageLookupByLibrary.simpleMessage("折扣与税费"),
    "everydayDiscountTaxSubtitle": MessageLookupByLibrary.simpleMessage(
      "折上折计算，支持加税与含税反推税前价",
    ),
    "everydayEach": MessageLookupByLibrary.simpleMessage("件"),
    "everydayEndDate": MessageLookupByLibrary.simpleMessage("结束日期"),
    "everydayEqualPrice": MessageLookupByLibrary.simpleMessage("两件商品的单价相同。"),
    "everydayExtraDiscountPercent": MessageLookupByLibrary.simpleMessage(
      "折上折（%）",
    ),
    "everydayExtraMonthlyPayment": MessageLookupByLibrary.simpleMessage(
      "每月额外还款",
    ),
    "everydayFinalBalance": MessageLookupByLibrary.simpleMessage("最终余额"),
    "everydayFinalPrice": MessageLookupByLibrary.simpleMessage("最终价格"),
    "everydayFromValue": MessageLookupByLibrary.simpleMessage("起始值"),
    "everydayFuelEfficiency": MessageLookupByLibrary.simpleMessage("油耗表现"),
    "everydayFuelNeeded": MessageLookupByLibrary.simpleMessage("所需油量"),
    "everydayFuelPrice": MessageLookupByLibrary.simpleMessage("油价"),
    "everydayFuelTrip": MessageLookupByLibrary.simpleMessage("油耗与出行费用"),
    "everydayFuelTripSubtitle": MessageLookupByLibrary.simpleMessage(
      "估算所需油量、总油费及同行人均分摊",
    ),
    "everydayInterestEarned": MessageLookupByLibrary.simpleMessage("复利收益"),
    "everydayInterestSaved": MessageLookupByLibrary.simpleMessage("节省利息"),
    "everydayItemA": MessageLookupByLibrary.simpleMessage("商品 A"),
    "everydayItemACheaper": MessageLookupByLibrary.simpleMessage("商品 A 的单价更低。"),
    "everydayItemB": MessageLookupByLibrary.simpleMessage("商品 B"),
    "everydayItemBCheaper": MessageLookupByLibrary.simpleMessage("商品 B 的单价更低。"),
    "everydayItemLabel": m3,
    "everydayLoanCompound": MessageLookupByLibrary.simpleMessage("贷款与复利"),
    "everydayLoanCompoundSubtitle": MessageLookupByLibrary.simpleMessage(
      "月供还款、提前额外还款节省利息与复利增长",
    ),
    "everydayLoanTab": MessageLookupByLibrary.simpleMessage("贷款"),
    "everydayMargin": MessageLookupByLibrary.simpleMessage("利润率"),
    "everydayMarginTab": MessageLookupByLibrary.simpleMessage("利润率"),
    "everydayMarkup": MessageLookupByLibrary.simpleMessage("加价率"),
    "everydayMoneyError": MessageLookupByLibrary.simpleMessage(
      "请输入非负金额，最多保留两位小数。",
    ),
    "everydayMonthlyContribution": MessageLookupByLibrary.simpleMessage("每月定投"),
    "everydayMonthlyPayment": MessageLookupByLibrary.simpleMessage("每月还款"),
    "everydayNonnegativeError": MessageLookupByLibrary.simpleMessage(
      "请输入非负数字。",
    ),
    "everydayOnePersonPays": m4,
    "everydayOriginalPrice": MessageLookupByLibrary.simpleMessage("原价"),
    "everydayPackCount": MessageLookupByLibrary.simpleMessage("每组数量"),
    "everydayPackageSize": MessageLookupByLibrary.simpleMessage("包装规格"),
    "everydayPassengers": MessageLookupByLibrary.simpleMessage("同行人数"),
    "everydayPayoffTime": MessageLookupByLibrary.simpleMessage("还清周期"),
    "everydayPeople": MessageLookupByLibrary.simpleMessage("人数"),
    "everydayPeoplePay": m5,
    "everydayPerPerson": MessageLookupByLibrary.simpleMessage("每人应付"),
    "everydayPercentChange": MessageLookupByLibrary.simpleMessage("变化百分比"),
    "everydayPercentChangeTab": MessageLookupByLibrary.simpleMessage("变化率"),
    "everydayPercentTools": MessageLookupByLibrary.simpleMessage("百分比变化与利润率"),
    "everydayPercentToolsSubtitle": MessageLookupByLibrary.simpleMessage(
      "涨跌幅、加价率与利润率计算",
    ),
    "everydayPreTaxAmount": MessageLookupByLibrary.simpleMessage("税前价格"),
    "everydayPrice": MessageLookupByLibrary.simpleMessage("价格"),
    "everydayPrincipal": MessageLookupByLibrary.simpleMessage("贷款金额"),
    "everydayProfit": MessageLookupByLibrary.simpleMessage("利润"),
    "everydayQuickStats": MessageLookupByLibrary.simpleMessage("快速统计与平均值"),
    "everydayQuickStatsSubtitle": MessageLookupByLibrary.simpleMessage(
      "一键计算总和、平均值、中位数、极值与标准差",
    ),
    "everydayRemoveItem": MessageLookupByLibrary.simpleMessage("移除商品"),
    "everydayResultDate": MessageLookupByLibrary.simpleMessage("目标日期"),
    "everydaySavesPercent": m6,
    "everydaySellingPrice": MessageLookupByLibrary.simpleMessage("售价"),
    "everydaySizeError": MessageLookupByLibrary.simpleMessage("请输入大于零的规格。"),
    "everydayStartDate": MessageLookupByLibrary.simpleMessage("开始日期"),
    "everydayStartingBalance": MessageLookupByLibrary.simpleMessage("初始本金"),
    "everydayTaxAddMode": MessageLookupByLibrary.simpleMessage("额外加税"),
    "everydayTaxAmount": MessageLookupByLibrary.simpleMessage("税费"),
    "everydayTaxInclusiveMode": MessageLookupByLibrary.simpleMessage("价格含税"),
    "everydayTaxPercent": MessageLookupByLibrary.simpleMessage("税率（%）"),
    "everydayTermYears": MessageLookupByLibrary.simpleMessage("期限（年）"),
    "everydayTimeSaved": m7,
    "everydayTipAmount": MessageLookupByLibrary.simpleMessage("小费金额"),
    "everydayTipPercent": MessageLookupByLibrary.simpleMessage("小费 (%)"),
    "everydayTipSplitter": MessageLookupByLibrary.simpleMessage("小费和账单分摊"),
    "everydayTipSplitterSubtitle": MessageLookupByLibrary.simpleMessage(
      "AA 制分账、小费计算与每人向上取整",
    ),
    "everydayToValue": MessageLookupByLibrary.simpleMessage("目标值"),
    "everydayTools": MessageLookupByLibrary.simpleMessage("日常工具"),
    "everydayTotalContributions": MessageLookupByLibrary.simpleMessage("累计投入"),
    "everydayTotalDays": MessageLookupByLibrary.simpleMessage("总天数"),
    "everydayTotalInterest": MessageLookupByLibrary.simpleMessage("总利息"),
    "everydayTotalPayment": MessageLookupByLibrary.simpleMessage("还款总额"),
    "everydayTripDistance": MessageLookupByLibrary.simpleMessage("行驶里程"),
    "everydayTripTotalCost": MessageLookupByLibrary.simpleMessage("行程总油费"),
    "everydayUnitCost": m8,
    "everydayUnitPrice": MessageLookupByLibrary.simpleMessage("单价比较"),
    "everydayUnitPriceSubtitle": MessageLookupByLibrary.simpleMessage(
      "跨规格换算并对比每千克、每升或单件价格",
    ),
    "everydayWeeksAndDays": MessageLookupByLibrary.simpleMessage("周和天"),
    "everydayWeeksDays": m9,
    "everydayYearsMonths": m10,
    "everydayYouSave": MessageLookupByLibrary.simpleMessage("节省金额"),
    "followSystemTheme": MessageLookupByLibrary.simpleMessage("跟随系统外观"),
    "followSystemThemeDescription": MessageLookupByLibrary.simpleMessage(
      "根据系统浅色或深色模式自动切换主题",
    ),
    "formulaAlternate": MessageLookupByLibrary.simpleMessage("备选方案"),
    "formulaAlternateName": MessageLookupByLibrary.simpleMessage("备选方案名称"),
    "formulaBaseline": MessageLookupByLibrary.simpleMessage("基准方案"),
    "formulaBaselineName": MessageLookupByLibrary.simpleMessage("基准方案名称"),
    "formulaCopyComparison": MessageLookupByLibrary.simpleMessage("复制方案比较"),
    "formulaCustomize": MessageLookupByLibrary.simpleMessage("自定义标签和方案"),
    "formulaDelete": MessageLookupByLibrary.simpleMessage("删除公式"),
    "formulaDeleteMessage": MessageLookupByLibrary.simpleMessage("删除此已保存的公式吗？"),
    "formulaDifference": MessageLookupByLibrary.simpleMessage("差值（备选 − 基准）"),
    "formulaDuplicate": MessageLookupByLibrary.simpleMessage("复制公式"),
    "formulaEdit": MessageLookupByLibrary.simpleMessage("编辑公式"),
    "formulaEmpty": MessageLookupByLibrary.simpleMessage("尚未保存公式。"),
    "formulaExampleBmi": MessageLookupByLibrary.simpleMessage("身体质量指数 (BMI)"),
    "formulaExampleCompound": MessageLookupByLibrary.simpleMessage("复利终值"),
    "formulaExampleDiscount": MessageLookupByLibrary.simpleMessage("折后价格"),
    "formulaExampleFuel": MessageLookupByLibrary.simpleMessage("行程油费"),
    "formulaExampleLoan": MessageLookupByLibrary.simpleMessage("每月贷款还款"),
    "formulaExampleMargin": MessageLookupByLibrary.simpleMessage("利润率（%）"),
    "formulaExampleOrderTotal": MessageLookupByLibrary.simpleMessage("订单总额"),
    "formulaExampleTax": MessageLookupByLibrary.simpleMessage("含税价格"),
    "formulaExamples": MessageLookupByLibrary.simpleMessage("公式示例"),
    "formulaExpression": MessageLookupByLibrary.simpleMessage("表达式"),
    "formulaExpressionHint": MessageLookupByLibrary.simpleMessage(
      "例如 price * quantity",
    ),
    "formulaInputLabel": MessageLookupByLibrary.simpleMessage("输入项标签"),
    "formulaInputUnit": MessageLookupByLibrary.simpleMessage("单位"),
    "formulaInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "请输入有效的表达式。",
    ),
    "formulaInvalidInput": MessageLookupByLibrary.simpleMessage("请输入有效的数字。"),
    "formulaInvalidName": MessageLookupByLibrary.simpleMessage("请输入公式名称。"),
    "formulaLimitReached": MessageLookupByLibrary.simpleMessage(
      "最多可保存 30 个公式。",
    ),
    "formulaMoveDown": MessageLookupByLibrary.simpleMessage("下移"),
    "formulaMoveUp": MessageLookupByLibrary.simpleMessage("上移"),
    "formulaName": MessageLookupByLibrary.simpleMessage("公式名称"),
    "formulaNamedDifference": m11,
    "formulaNew": MessageLookupByLibrary.simpleMessage("新建公式"),
    "formulaNoResult": MessageLookupByLibrary.simpleMessage("无结果"),
    "formulaSave": MessageLookupByLibrary.simpleMessage("保存"),
    "formulaSaveFailed": MessageLookupByLibrary.simpleMessage("无法保存公式。"),
    "formulaSearch": MessageLookupByLibrary.simpleMessage("搜索公式"),
    "formulaTooManyInputs": MessageLookupByLibrary.simpleMessage(
      "最多可使用 12 个命名变量。",
    ),
    "graphExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "请输入 x 的函数，例如 x^2 − 4。",
    ),
    "graphFindIntersection": MessageLookupByLibrary.simpleMessage("求交点"),
    "graphFindRoot": MessageLookupByLibrary.simpleMessage("求根"),
    "graphIntersectionNotFound": MessageLookupByLibrary.simpleMessage(
      "此区间内未找到交点。",
    ),
    "graphIntersectionResult": MessageLookupByLibrary.simpleMessage("近似交点"),
    "graphInvalidRange": MessageLookupByLibrary.simpleMessage(
      "请输入有限区间，且最小值小于最大值。",
    ),
    "graphInvalidVariables": MessageLookupByLibrary.simpleMessage(
      "请使用 x 和上次结果（Ans）作为变量。",
    ),
    "graphKeyPoints": MessageLookupByLibrary.simpleMessage("关键点"),
    "graphMaximum": MessageLookupByLibrary.simpleMessage("最大值"),
    "graphMinimum": MessageLookupByLibrary.simpleMessage("最小值"),
    "graphNoValues": MessageLookupByLibrary.simpleMessage("此区间内没有有限的函数值。"),
    "graphPlot": MessageLookupByLibrary.simpleMessage("绘制"),
    "graphPlotHint": MessageLookupByLibrary.simpleMessage("点按或拖动曲线以查看数值。"),
    "graphResetView": MessageLookupByLibrary.simpleMessage("重置视图"),
    "graphRootNeedsBracket": MessageLookupByLibrary.simpleMessage(
      "请选择两端函数值异号或端点为根的区间。",
    ),
    "graphRootNotFound": MessageLookupByLibrary.simpleMessage(
      "无法验证根。请尝试函数连续的更小区间。",
    ),
    "graphRootResult": MessageLookupByLibrary.simpleMessage("近似根"),
    "graphSecondFunction": MessageLookupByLibrary.simpleMessage(
      "第二个函数 g(x)（可选）",
    ),
    "graphUndefined": MessageLookupByLibrary.simpleMessage("未定义"),
    "graphValueTable": MessageLookupByLibrary.simpleMessage("数值表"),
    "graphXMax": MessageLookupByLibrary.simpleMessage("x 最大值"),
    "graphXMin": MessageLookupByLibrary.simpleMessage("x 最小值"),
    "graphYIntercept": MessageLookupByLibrary.simpleMessage("y 截距"),
    "graphZoomIn": MessageLookupByLibrary.simpleMessage("放大"),
    "graphZoomOut": MessageLookupByLibrary.simpleMessage("缩小"),
    "hapticFeedback": MessageLookupByLibrary.simpleMessage("触感反馈"),
    "hapticFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "操作计算器时振动",
    ),
    "helpAndShortcuts": MessageLookupByLibrary.simpleMessage("使用提示与快捷键"),
    "helpBasics": MessageLookupByLibrary.simpleMessage("计算器使用方法"),
    "helpConverter": MessageLookupByLibrary.simpleMessage(
      "在日常工具中选择单位换算，输入数值后可将结果发送回计算器。",
    ),
    "helpCopy": MessageLookupByLibrary.simpleMessage(
      "点击结果可复制数字。按下 = 后，使用算式旁的复制按钮可复制完整计算。",
    ),
    "helpCopyHistory": MessageLookupByLibrary.simpleMessage(
      "使用复制全部历史记录或复制匹配的计算来复制纯文本。选择复制为 TSV 可将相同记录粘贴到电子表格的各列中。",
    ),
    "helpEditOperands": MessageLookupByLibrary.simpleMessage(
      "点击主显示区域上方的任一数字即可更正。使用已完成算式旁的复制按钮可复制计算。",
    ),
    "helpEverydayTools": MessageLookupByLibrary.simpleMessage(
      "从工具栏打开日常工具，即可分摊账单、比较单价或换算单位。",
    ),
    "helpHistory": MessageLookupByLibrary.simpleMessage(
      "历史记录最多保存 100 条计算。点击条目可使用其结果，也可在操作菜单中选择编辑计算来重新计算。轻扫可删除，点击撤销可恢复。",
    ),
    "helpKeyboard": MessageLookupByLibrary.simpleMessage("键盘快捷键"),
    "helpPaste": MessageLookupByLibrary.simpleMessage(
      "粘贴仅接受单个有限数值，包括分组正确的千位分隔数字或科学计数法。计算表达式和其他文本将被拒绝。",
    ),
    "helpPercent": MessageLookupByLibrary.simpleMessage(
      "用 + 或 − 和 % 按百分比调整数值。例如，200 + 10% = 220。",
    ),
    "helpPremiumFormulas": MessageLookupByLibrary.simpleMessage(
      "打开已保存的公式来比较输入。选择编辑公式可更改表达式、输入项标签或单位以及方案名称。",
    ),
    "helpPremiumScientific": MessageLookupByLibrary.simpleMessage(
      "使用三角函数前，请在科学计算器中选择“角度”或“弧度”。",
    ),
    "helpPremiumShortcut": MessageLookupByLibrary.simpleMessage(
      "点按计算器工具栏中的“高级版工具”，即可打开任一高级功能。",
    ),
    "helpScientificAdvanced": MessageLookupByLibrary.simpleMessage(
      "用 Ans 使用上次科学计算结果，用 EXP 输入指数，用 ENG 切换结果格式。打开函数图像可绘制函数、查看数值或在区间内求根。",
    ),
    "helpUndo": MessageLookupByLibrary.simpleMessage(
      "使用“撤销”恢复最近的输入。您可以在输入设置中调整摇动撤销和触感反馈。",
    ),
    "highContrast": MessageLookupByLibrary.simpleMessage("高对比度"),
    "highContrastDescription": MessageLookupByLibrary.simpleMessage(
      "增强数字和控件的对比度。您选择的主题将被保留。",
    ),
    "history": MessageLookupByLibrary.simpleMessage("历史记录"),
    "historyAverage": m12,
    "historyCalculationName": MessageLookupByLibrary.simpleMessage("计算名称"),
    "historyCopyAsTsv": MessageLookupByLibrary.simpleMessage("复制为 TSV"),
    "historyDeleted": MessageLookupByLibrary.simpleMessage("已删除计算记录"),
    "historyEarlier": MessageLookupByLibrary.simpleMessage("更早"),
    "historyEditCalculation": MessageLookupByLibrary.simpleMessage("编辑计算"),
    "historyEmptyHint": MessageLookupByLibrary.simpleMessage(
      "已完成的计算会显示在这里，方便搜索、置顶或再次使用。",
    ),
    "historyEntryActions": MessageLookupByLibrary.simpleMessage("计算记录操作"),
    "historyExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "试试 (2 + 3) × 4 或 200 + 10%。",
    ),
    "historyInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "请输入有效的算术表达式。",
    ),
    "historyNameCalculation": MessageLookupByLibrary.simpleMessage("为计算命名"),
    "historyNameTooLong": MessageLookupByLibrary.simpleMessage("请使用更短的名称。"),
    "historyPinCalculation": MessageLookupByLibrary.simpleMessage("置顶计算"),
    "historyPinLimit": MessageLookupByLibrary.simpleMessage("最多可置顶 25 条计算。"),
    "historyPinned": MessageLookupByLibrary.simpleMessage("已置顶"),
    "historyPinnedOnly": MessageLookupByLibrary.simpleMessage("仅看置顶"),
    "historyRenameCalculation": MessageLookupByLibrary.simpleMessage("重命名计算"),
    "historyToday": MessageLookupByLibrary.simpleMessage("今天"),
    "historyUnpinCalculation": MessageLookupByLibrary.simpleMessage("取消置顶计算"),
    "historyUseAverage": MessageLookupByLibrary.simpleMessage("使用均值"),
    "historyUseSum": MessageLookupByLibrary.simpleMessage("使用总计"),
    "historyVisibleSum": m13,
    "historyYesterday": MessageLookupByLibrary.simpleMessage("昨天"),
    "increasePeople": MessageLookupByLibrary.simpleMessage("增加人数"),
    "inputSettings": MessageLookupByLibrary.simpleMessage("输入设置"),
    "invalidPaste": MessageLookupByLibrary.simpleMessage("请先复制有效数字再粘贴。"),
    "keypadDone": MessageLookupByLibrary.simpleMessage("完成"),
    "keypadNext": MessageLookupByLibrary.simpleMessage("下一项"),
    "lightTheme": MessageLookupByLibrary.simpleMessage("浅色主题"),
    "linkCopied": m14,
    "memoryAdd": MessageLookupByLibrary.simpleMessage("加入记忆"),
    "memoryBar": MessageLookupByLibrary.simpleMessage("记忆按键"),
    "memoryBarDescription": MessageLookupByLibrary.simpleMessage(
      "在键盘上方显示 MC、MR、M+ 和 M−",
    ),
    "memoryClear": MessageLookupByLibrary.simpleMessage("清除记忆"),
    "memoryRecall": MessageLookupByLibrary.simpleMessage("读取记忆"),
    "memoryStore": MessageLookupByLibrary.simpleMessage("存入内存"),
    "memorySubtract": MessageLookupByLibrary.simpleMessage("从记忆中减去"),
    "multiply": MessageLookupByLibrary.simpleMessage("乘以"),
    "noCalculationsYet": MessageLookupByLibrary.simpleMessage("暂无计算记录"),
    "noHistoryMatches": MessageLookupByLibrary.simpleMessage("没有匹配的计算记录"),
    "operandChanged": MessageLookupByLibrary.simpleMessage(
      "计算已更改。请关闭此窗口，再次点击要编辑的数字。",
    ),
    "pasteNumber": MessageLookupByLibrary.simpleMessage("粘贴数字"),
    "pasted": MessageLookupByLibrary.simpleMessage("已粘贴数字"),
    "percent": MessageLookupByLibrary.simpleMessage("百分比"),
    "premium": MessageLookupByLibrary.simpleMessage("SwiftSum 高级版"),
    "premiumActive": MessageLookupByLibrary.simpleMessage("高级版已启用。"),
    "premiumAdFree": MessageLookupByLibrary.simpleMessage("无广告计算器"),
    "premiumBuy": MessageLookupByLibrary.simpleMessage("购买高级版"),
    "premiumCheckPrice": MessageLookupByLibrary.simpleMessage(
      "查看 App Store 价格",
    ),
    "premiumCheckPriceGooglePlay": MessageLookupByLibrary.simpleMessage(
      "查看 Google Play 价格",
    ),
    "premiumFailed": MessageLookupByLibrary.simpleMessage(
      "App Store 无法完成请求，请重试。",
    ),
    "premiumFailedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Google Play 无法完成请求，请重试。",
    ),
    "premiumFormulasDescription": MessageLookupByLibrary.simpleMessage(
      "保存自己的公式，并比较两组数值的结果",
    ),
    "premiumGraphDescription": MessageLookupByLibrary.simpleMessage(
      "绘制一到两个函数，求根和交点",
    ),
    "premiumNotPurchased": MessageLookupByLibrary.simpleMessage(
      "未找到此 Apple 账户的高级版购买记录。",
    ),
    "premiumNotPurchasedGooglePlay": MessageLookupByLibrary.simpleMessage(
      "未找到此 Google 账户的高级版购买记录。",
    ),
    "premiumOffer": MessageLookupByLibrary.simpleMessage(
      "一次性购买即可解锁下面全部功能并移除广告。",
    ),
    "premiumOfferToolsOnly": MessageLookupByLibrary.simpleMessage(
      "一次性购买即可解锁下面全部功能。",
    ),
    "premiumPending": MessageLookupByLibrary.simpleMessage("购买正在等待批准。"),
    "premiumPreview": MessageLookupByLibrary.simpleMessage("预览"),
    "premiumPreviewHint": MessageLookupByLibrary.simpleMessage("点按任一功能可预览。"),
    "premiumProgrammerDescription": MessageLookupByLibrary.simpleMessage(
      "十六、十、八、二进制互转，支持位运算",
    ),
    "premiumRestore": MessageLookupByLibrary.simpleMessage("恢复购买"),
    "premiumRestored": MessageLookupByLibrary.simpleMessage("已恢复高级版购买。"),
    "premiumScientificDescription": MessageLookupByLibrary.simpleMessage(
      "三角函数、对数、乘方和分数，并单独保存历史",
    ),
    "premiumTools": MessageLookupByLibrary.simpleMessage("高级版工具"),
    "premiumUnavailable": MessageLookupByLibrary.simpleMessage("高级版暂时不可用。"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("隐私政策"),
    "programmerBitwise": MessageLookupByLibrary.simpleMessage("位运算"),
    "programmerInputBase": MessageLookupByLibrary.simpleMessage("输入进制"),
    "programmerMode": MessageLookupByLibrary.simpleMessage("程序员进制转换"),
    "programmerSecondValue": MessageLookupByLibrary.simpleMessage("第二个整数"),
    "programmerValue": MessageLookupByLibrary.simpleMessage("整数值"),
    "rateApp": MessageLookupByLibrary.simpleMessage("给这个 App 评分"),
    "redo": MessageLookupByLibrary.simpleMessage("重做"),
    "repeatEquals": MessageLookupByLibrary.simpleMessage("连续按等号重复运算"),
    "repeatEqualsDescription": MessageLookupByLibrary.simpleMessage(
      "再次按 = 重复上一次运算",
    ),
    "reusableFormulas": MessageLookupByLibrary.simpleMessage("可重用公式"),
    "reuseResult": MessageLookupByLibrary.simpleMessage("使用此结果"),
    "roundUpPerPerson": MessageLookupByLibrary.simpleMessage("人均向上取整"),
    "scientificArgumentSeparator": MessageLookupByLibrary.simpleMessage(
      "参数分隔符",
    ),
    "scientificCalculator": MessageLookupByLibrary.simpleMessage("科学计算器"),
    "scientificCloseParenthesis": MessageLookupByLibrary.simpleMessage("右括号"),
    "scientificDegrees": MessageLookupByLibrary.simpleMessage("角度"),
    "scientificDivideByZero": MessageLookupByLibrary.simpleMessage(
      "请将除数改为非零值。",
    ),
    "scientificDomainError": MessageLookupByLibrary.simpleMessage(
      "请检查此运算允许的数值范围。",
    ),
    "scientificEngineeringNotation": MessageLookupByLibrary.simpleMessage(
      "工程记数法",
    ),
    "scientificErrorPosition": m15,
    "scientificEvaluate": MessageLookupByLibrary.simpleMessage("计算"),
    "scientificExponentEntry": MessageLookupByLibrary.simpleMessage("科学记数法指数"),
    "scientificExpression": MessageLookupByLibrary.simpleMessage("表达式"),
    "scientificExpressionHelp": MessageLookupByLibrary.simpleMessage(
      "使用 * 表示乘法，例如 2 * sin(30) + sqrt(9)。",
    ),
    "scientificFactorial": MessageLookupByLibrary.simpleMessage("阶乘"),
    "scientificFraction": MessageLookupByLibrary.simpleMessage("分数"),
    "scientificGraph": MessageLookupByLibrary.simpleMessage("函数图像"),
    "scientificHideKeyboard": MessageLookupByLibrary.simpleMessage("隐藏系统键盘"),
    "scientificHistory": MessageLookupByLibrary.simpleMessage("科学计算历史"),
    "scientificInvalidExpression": MessageLookupByLibrary.simpleMessage(
      "请输入有效且结果为有限数值的表达式。",
    ),
    "scientificMissingParen": MessageLookupByLibrary.simpleMessage("请添加右括号。"),
    "scientificNoAnswer": MessageLookupByLibrary.simpleMessage(
      "请先计算结果，再使用 Ans。",
    ),
    "scientificOpenParenthesis": MessageLookupByLibrary.simpleMessage("左括号"),
    "scientificOverflow": MessageLookupByLibrary.simpleMessage("结果超出支持范围。"),
    "scientificPower": MessageLookupByLibrary.simpleMessage("乘方"),
    "scientificPreview": MessageLookupByLibrary.simpleMessage("预览"),
    "scientificPreviousAnswer": MessageLookupByLibrary.simpleMessage("上次结果"),
    "scientificRadians": MessageLookupByLibrary.simpleMessage("弧度"),
    "scientificResult": MessageLookupByLibrary.simpleMessage("结果"),
    "scientificShowKeyboard": MessageLookupByLibrary.simpleMessage("显示系统键盘"),
    "scientificSyntaxError": MessageLookupByLibrary.simpleMessage(
      "请检查光标附近的表达式。",
    ),
    "scientificTooDeep": MessageLookupByLibrary.simpleMessage("请减少嵌套运算层数。"),
    "scientificTooLong": MessageLookupByLibrary.simpleMessage("请缩短表达式。"),
    "scientificUnknownFunction": m16,
    "scientificUnknownVariable": m17,
    "searchHistory": MessageLookupByLibrary.simpleMessage("搜索历史记录"),
    "sendFeedback": MessageLookupByLibrary.simpleMessage("意见反馈"),
    "sendFeedbackDescription": MessageLookupByLibrary.simpleMessage(
      "发邮件告诉我们问题或建议",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("设置"),
    "shakeToUndo": MessageLookupByLibrary.simpleMessage("摇动撤销"),
    "shakeToUndoDescription": MessageLookupByLibrary.simpleMessage(
      "摇动手机以撤销上一步输入",
    ),
    "shortcutBackspace": MessageLookupByLibrary.simpleMessage("删除最后一位数字"),
    "shortcutClear": MessageLookupByLibrary.simpleMessage("清除输入"),
    "shortcutEquals": MessageLookupByLibrary.simpleMessage("计算结果"),
    "shortcutHistory": MessageLookupByLibrary.simpleMessage("打开或隐藏历史记录"),
    "shortcutNumbers": MessageLookupByLibrary.simpleMessage("数字键与数字小键盘"),
    "shortcutOperators": MessageLookupByLibrary.simpleMessage(
      "加、减、乘、除、百分比和小数点",
    ),
    "shortcutPaste": MessageLookupByLibrary.simpleMessage("粘贴数字"),
    "shortcutRedo": MessageLookupByLibrary.simpleMessage("重做输入"),
    "shortcutTools": MessageLookupByLibrary.simpleMessage("打开日常工具"),
    "shortcutUndo": MessageLookupByLibrary.simpleMessage("撤销输入"),
    "soundEffects": MessageLookupByLibrary.simpleMessage("按键音"),
    "soundEffectsDescription": MessageLookupByLibrary.simpleMessage(
      "按下计算器按键时播放轻柔按键音",
    ),
    "statsAppendDisplay": m18,
    "statsCount": MessageLookupByLibrary.simpleMessage("数量"),
    "statsEmptyHint": MessageLookupByLibrary.simpleMessage(
      "在上方输入或粘贴数字，即可实时查看统计结果。",
    ),
    "statsInputHint": m19,
    "statsInputLabel": MessageLookupByLibrary.simpleMessage(
      "输入数字（支持空格、逗号或换行分隔）",
    ),
    "statsInputLabelSemicolon": MessageLookupByLibrary.simpleMessage(
      "输入数字（支持空格、分号或换行分隔）",
    ),
    "statsMean": MessageLookupByLibrary.simpleMessage("平均值"),
    "statsMedian": MessageLookupByLibrary.simpleMessage("中位数"),
    "statsMinMax": MessageLookupByLibrary.simpleMessage("最小 / 最大"),
    "statsSampleValues": MessageLookupByLibrary.simpleMessage("示例数据"),
    "statsStdDev": MessageLookupByLibrary.simpleMessage("标准差 (σ)"),
    "statsSum": MessageLookupByLibrary.simpleMessage("总和"),
    "subtract": MessageLookupByLibrary.simpleMessage("减去"),
    "theme": MessageLookupByLibrary.simpleMessage("主题"),
    "themeActiveLabel": m20,
    "themeFilterAll": MessageLookupByLibrary.simpleMessage("全部"),
    "themeFilterDark": MessageLookupByLibrary.simpleMessage("深色"),
    "themeFilterLight": MessageLookupByLibrary.simpleMessage("浅色"),
    "thousandsSeparator": MessageLookupByLibrary.simpleMessage("千位分隔符"),
    "thousandsSeparatorDescription": m21,
    "undo": MessageLookupByLibrary.simpleMessage("撤销"),
    "unitConverter": MessageLookupByLibrary.simpleMessage("单位换算"),
    "unitConverterSubtitle": MessageLookupByLibrary.simpleMessage(
      "长度、质量、体积、温度、面积、速度、数据、时间、能量与压强",
    ),
    "useCurrentDisplay": m22,
    "version": MessageLookupByLibrary.simpleMessage("版本"),
  };
}
