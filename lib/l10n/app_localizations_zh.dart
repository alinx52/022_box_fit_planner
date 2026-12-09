// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '装箱规划器';

  @override
  String get appDescription => '比较所有 90° 对齐方向，查看箱中可放入多少个相同长方体物品。';

  @override
  String get languageTooltip => '选择语言';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get appearanceTooltip => '选择外观';

  @override
  String get appearanceMaterial => '质感';

  @override
  String get appearanceFlat => '扁平';

  @override
  String get appearanceSoft => '柔和';

  @override
  String get unitLabel => '单位';

  @override
  String get millimetres => '毫米 (mm)';

  @override
  String get centimetres => '厘米 (cm)';

  @override
  String get inches => '英寸 (in)';

  @override
  String get unitless => '无单位';

  @override
  String get boxDimensions => '箱子尺寸';

  @override
  String get itemDimensions => '物品尺寸';

  @override
  String get boxLength => '箱子长度';

  @override
  String get boxWidth => '箱子宽度';

  @override
  String get boxHeight => '箱子高度';

  @override
  String get itemLength => '物品长度';

  @override
  String get itemWidth => '物品宽度';

  @override
  String get itemHeight => '物品高度';

  @override
  String get calculateFit => '计算装入数量';

  @override
  String get reset => '重置';

  @override
  String get errorRequired => '请输入数值';

  @override
  String get errorPositive => '请输入正数';

  @override
  String get errorNumber => '请输入有效数字';

  @override
  String get errorFinite => '请输入有限数字';

  @override
  String get errorPrecision => '小数位不得超过 3 位';

  @override
  String get errorLimit => '请输入不超过 1,000,000,000 的数值';

  @override
  String get resultsTitle => '方向结果';

  @override
  String get bestFit => '最佳方案';

  @override
  String get orientation => '方向';

  @override
  String acrossLength(int count) {
    return '沿长度: $count';
  }

  @override
  String acrossWidth(int count) {
    return '沿宽度: $count';
  }

  @override
  String layers(int count) {
    return '层数: $count';
  }

  @override
  String totalItems(String count) {
    return '物品总数: $count';
  }

  @override
  String unusedLength(String value) {
    return '剩余长度: $value';
  }

  @override
  String unusedWidth(String value) {
    return '剩余宽度: $value';
  }

  @override
  String unusedHeight(String value) {
    return '剩余高度: $value';
  }

  @override
  String get nothingFits => '按输入尺寸无法放入任何物品';

  @override
  String get assumptionsTitle => '装箱前须知';

  @override
  String get assumptions =>
      '使用箱子的可用内部尺寸，并假定相同的刚性长方体物品按简单对齐网格摆放。不考虑斜向旋转、压缩、套叠、隔板、填充物、壁厚、承重限制或不同尺寸的物品。';

  @override
  String get helpTooltip => '帮助与指南';

  @override
  String get helpTitle => '箱包装载规划指南';

  @override
  String get helpProblemSolvedTitle => '解决的问题';

  @override
  String get helpProblemSolvedContent =>
      '当所有物品朝同一方向排成整齐网格时，计算尺寸相同的长方体物品能装入长方体箱子多少件。应用会比较物品每种 90° 摆放方向，并按物品总数排序。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '可先选择单位，然后输入箱子的长度、宽度、高度和物品的长度、宽度、高度，再点按“计算装入数量”。六个数值请使用同一单位。“重置”会清除数值和结果，并恢复默认单位。';

  @override
  String get helpReadingResultsTitle => '查看结果';

  @override
  String get helpReadingResultsContent =>
      '“方向结果”以 长 × 宽 × 高 的形式列出每种不同的物品方向，“最佳方案”排在最前。每张卡片显示沿长度、沿宽度、层数、物品总数，以及箱内剩余长度、宽度和高度。如果任何方向都放不下一件物品，会显示无法放入的提示。';

  @override
  String get helpExampleTitle => '示例';

  @override
  String get helpExampleContent =>
      '箱子 100 × 60 × 40 cm，物品 30 × 20 × 10 cm。\n最佳方案：20 × 30 × 10 — 沿长度: 5，沿宽度: 2，层数: 4，物品总数: 40。剩余长度、宽度和高度均为 0 cm。30 × 20 × 10 方向只能装入 36 件。';

  @override
  String get helpLimitsTitle => '验证与限制';

  @override
  String get helpLimitsContent =>
      '六个数值均为必填，每个都必须是不超过 1,000,000,000 的正数，最多 3 位小数。小数请用句点表示，例如 8.5。不能使用千位分隔符：请输入 1000，而不是 1,000 或 1 000，也不要混用句点和逗号。假设物品坚固、尺寸相同，并以同一方向排成整齐网格；不考虑混合方向、斜放、缓冲材料、箱壁厚度、重量或易碎性。单位仅用于标注结果，不会换算数值。';

  @override
  String get helpDataAndPrivacyTitle => '本地数据与广告';

  @override
  String get helpDataAndPrivacyContent =>
      '计算在设备上完成，应用不会自行发送任何内容。只有当您点按“复制结果”或“分享结果”并自行选择粘贴或发送位置时，尺寸和结果才会离开设备。最近输入的尺寸、单位和结果会保存在此设备上，下次打开时恢复；点击重置即可删除。您选择的语言和外观也保存在设备上。屏幕底部会显示标准横幅广告，加载广告需要联网。';

  @override
  String get adPrivacyOptions => '广告隐私选项';

  @override
  String get adPrivacyError => '暂时无法打开隐私选项，请稍后重试。';

  @override
  String get copyResultTooltip => '复制结果';

  @override
  String get shareResultTooltip => '分享结果';

  @override
  String get resultCopied => '结果已复制';

  @override
  String get tryExample => '试用示例';

  @override
  String summaryBox(String value) {
    return '箱子尺寸: $value';
  }

  @override
  String summaryItem(String value) {
    return '物品尺寸: $value';
  }

  @override
  String summaryBestFit(String value) {
    return '最佳方案: $value';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get appTitle => '装箱规划器';

  @override
  String get appDescription => '比较所有 90° 对齐方向，查看箱中可放入多少个相同长方体物品。';

  @override
  String get languageTooltip => '选择语言';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get appearanceTooltip => '选择外观';

  @override
  String get appearanceMaterial => '质感';

  @override
  String get appearanceFlat => '扁平';

  @override
  String get appearanceSoft => '柔和';

  @override
  String get unitLabel => '单位';

  @override
  String get millimetres => '毫米 (mm)';

  @override
  String get centimetres => '厘米 (cm)';

  @override
  String get inches => '英寸 (in)';

  @override
  String get unitless => '无单位';

  @override
  String get boxDimensions => '箱子尺寸';

  @override
  String get itemDimensions => '物品尺寸';

  @override
  String get boxLength => '箱子长度';

  @override
  String get boxWidth => '箱子宽度';

  @override
  String get boxHeight => '箱子高度';

  @override
  String get itemLength => '物品长度';

  @override
  String get itemWidth => '物品宽度';

  @override
  String get itemHeight => '物品高度';

  @override
  String get calculateFit => '计算装入数量';

  @override
  String get reset => '重置';

  @override
  String get errorRequired => '请输入数值';

  @override
  String get errorPositive => '请输入正数';

  @override
  String get errorNumber => '请输入有效数字';

  @override
  String get errorFinite => '请输入有限数字';

  @override
  String get errorPrecision => '小数位不得超过 3 位';

  @override
  String get errorLimit => '请输入不超过 1,000,000,000 的数值';

  @override
  String get resultsTitle => '方向结果';

  @override
  String get bestFit => '最佳方案';

  @override
  String get orientation => '方向';

  @override
  String acrossLength(int count) {
    return '沿长度: $count';
  }

  @override
  String acrossWidth(int count) {
    return '沿宽度: $count';
  }

  @override
  String layers(int count) {
    return '层数: $count';
  }

  @override
  String totalItems(String count) {
    return '物品总数: $count';
  }

  @override
  String unusedLength(String value) {
    return '剩余长度: $value';
  }

  @override
  String unusedWidth(String value) {
    return '剩余宽度: $value';
  }

  @override
  String unusedHeight(String value) {
    return '剩余高度: $value';
  }

  @override
  String get nothingFits => '按输入尺寸无法放入任何物品';

  @override
  String get assumptionsTitle => '装箱前须知';

  @override
  String get assumptions =>
      '使用箱子的可用内部尺寸，并假定相同的刚性长方体物品按简单对齐网格摆放。不考虑斜向旋转、压缩、套叠、隔板、填充物、壁厚、承重限制或不同尺寸的物品。';

  @override
  String get helpTooltip => '帮助与指南';

  @override
  String get helpTitle => '箱包装载规划指南';

  @override
  String get helpProblemSolvedTitle => '解决的问题';

  @override
  String get helpProblemSolvedContent =>
      '当所有物品朝同一方向排成整齐网格时，计算尺寸相同的长方体物品能装入长方体箱子多少件。应用会比较物品每种 90° 摆放方向，并按物品总数排序。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '可先选择单位，然后输入箱子的长度、宽度、高度和物品的长度、宽度、高度，再点按“计算装入数量”。六个数值请使用同一单位。“重置”会清除数值和结果，并恢复默认单位。';

  @override
  String get helpReadingResultsTitle => '查看结果';

  @override
  String get helpReadingResultsContent =>
      '“方向结果”以 长 × 宽 × 高 的形式列出每种不同的物品方向，“最佳方案”排在最前。每张卡片显示沿长度、沿宽度、层数、物品总数，以及箱内剩余长度、宽度和高度。如果任何方向都放不下一件物品，会显示无法放入的提示。';

  @override
  String get helpExampleTitle => '示例';

  @override
  String get helpExampleContent =>
      '箱子 100 × 60 × 40 cm，物品 30 × 20 × 10 cm。\n最佳方案：20 × 30 × 10 — 沿长度: 5，沿宽度: 2，层数: 4，物品总数: 40。剩余长度、宽度和高度均为 0 cm。30 × 20 × 10 方向只能装入 36 件。';

  @override
  String get helpLimitsTitle => '验证与限制';

  @override
  String get helpLimitsContent =>
      '六个数值均为必填，每个都必须是不超过 1,000,000,000 的正数，最多 3 位小数。小数请用句点表示，例如 8.5。不能使用千位分隔符：请输入 1000，而不是 1,000 或 1 000，也不要混用句点和逗号。假设物品坚固、尺寸相同，并以同一方向排成整齐网格；不考虑混合方向、斜放、缓冲材料、箱壁厚度、重量或易碎性。单位仅用于标注结果，不会换算数值。';

  @override
  String get helpDataAndPrivacyTitle => '本地数据与广告';

  @override
  String get helpDataAndPrivacyContent =>
      '计算在设备上完成，应用不会自行发送任何内容。只有当您点按“复制结果”或“分享结果”并自行选择粘贴或发送位置时，尺寸和结果才会离开设备。最近输入的尺寸、单位和结果会保存在此设备上，下次打开时恢复；点击重置即可删除。您选择的语言和外观也保存在设备上。屏幕底部会显示标准横幅广告，加载广告需要联网。';

  @override
  String get adPrivacyOptions => '广告隐私选项';

  @override
  String get adPrivacyError => '暂时无法打开隐私选项，请稍后重试。';

  @override
  String get copyResultTooltip => '复制结果';

  @override
  String get shareResultTooltip => '分享结果';

  @override
  String get resultCopied => '结果已复制';

  @override
  String get tryExample => '试用示例';

  @override
  String summaryBox(String value) {
    return '箱子尺寸: $value';
  }

  @override
  String summaryItem(String value) {
    return '物品尺寸: $value';
  }

  @override
  String summaryBestFit(String value) {
    return '最佳方案: $value';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => '裝箱規劃器';

  @override
  String get appDescription => '比較所有 90° 對齊方向，查看箱中可放入多少個相同長方體物品。';

  @override
  String get languageTooltip => '選擇語言';

  @override
  String get privacyPolicy => '隱私權政策';

  @override
  String get appearanceTooltip => '選擇外觀';

  @override
  String get appearanceMaterial => '質感';

  @override
  String get appearanceFlat => '扁平';

  @override
  String get appearanceSoft => '柔和';

  @override
  String get unitLabel => '單位';

  @override
  String get millimetres => '毫米 (mm)';

  @override
  String get centimetres => '公分 (cm)';

  @override
  String get inches => '英吋 (in)';

  @override
  String get unitless => '無單位';

  @override
  String get boxDimensions => '箱子尺寸';

  @override
  String get itemDimensions => '物品尺寸';

  @override
  String get boxLength => '箱子長度';

  @override
  String get boxWidth => '箱子寬度';

  @override
  String get boxHeight => '箱子高度';

  @override
  String get itemLength => '物品長度';

  @override
  String get itemWidth => '物品寬度';

  @override
  String get itemHeight => '物品高度';

  @override
  String get calculateFit => '計算裝入數量';

  @override
  String get reset => '重設';

  @override
  String get errorRequired => '請輸入數值';

  @override
  String get errorPositive => '請輸入正數';

  @override
  String get errorNumber => '請輸入有效數字';

  @override
  String get errorFinite => '請輸入有限數字';

  @override
  String get errorPrecision => '小數位不得超過 3 位';

  @override
  String get errorLimit => '請輸入不超過 1,000,000,000 的數值';

  @override
  String get resultsTitle => '方向結果';

  @override
  String get bestFit => '最佳方案';

  @override
  String get orientation => '方向';

  @override
  String acrossLength(int count) {
    return '沿長度: $count';
  }

  @override
  String acrossWidth(int count) {
    return '沿寬度: $count';
  }

  @override
  String layers(int count) {
    return '層數: $count';
  }

  @override
  String totalItems(String count) {
    return '物品總數: $count';
  }

  @override
  String unusedLength(String value) {
    return '剩餘長度: $value';
  }

  @override
  String unusedWidth(String value) {
    return '剩餘寬度: $value';
  }

  @override
  String unusedHeight(String value) {
    return '剩餘高度: $value';
  }

  @override
  String get nothingFits => '依輸入尺寸無法放入任何物品';

  @override
  String get assumptionsTitle => '裝箱前須知';

  @override
  String get assumptions =>
      '使用箱子的可用內部尺寸，並假定相同的剛性長方體物品按簡單對齊網格擺放。不考慮斜向旋轉、壓縮、套疊、隔板、填充物、壁厚、承重限制或不同尺寸的物品。';

  @override
  String get helpTooltip => '說明與指南';

  @override
  String get helpTitle => '裝箱收納規劃指南';

  @override
  String get helpProblemSolvedTitle => '解決的問題';

  @override
  String get helpProblemSolvedContent =>
      '當所有物品朝同一方向排成整齊網格時，計算尺寸相同的長方體物品能裝入長方體箱子多少件。應用程式會比較物品每種 90° 擺放方向，並依物品總數排序。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '可先選擇單位，接著輸入箱子的長度、寬度、高度和物品的長度、寬度、高度，再點按「計算裝入數量」。六個數值請使用同一單位。「重設」會清除數值和結果，並恢復預設單位。';

  @override
  String get helpReadingResultsTitle => '查看結果';

  @override
  String get helpReadingResultsContent =>
      '「方向結果」以 長 × 寬 × 高 的形式列出每種不同的物品方向，「最佳方案」排在最前。每張卡片顯示沿長度、沿寬度、層數、物品總數，以及箱內剩餘長度、寬度和高度。如果任何方向都放不下一件物品，會顯示無法放入的提示。';

  @override
  String get helpExampleTitle => '範例';

  @override
  String get helpExampleContent =>
      '箱子 100 × 60 × 40 cm，物品 30 × 20 × 10 cm。\n最佳方案：20 × 30 × 10 — 沿長度: 5，沿寬度: 2，層數: 4，物品總數: 40。剩餘長度、寬度和高度皆為 0 cm。30 × 20 × 10 方向只能裝入 36 件。';

  @override
  String get helpLimitsTitle => '驗證與限制';

  @override
  String get helpLimitsContent =>
      '六個數值皆為必填，每個都必須是不超過 1,000,000,000 的正數，最多 3 位小數。小數請用句點表示，例如 8.5。不能使用千位分隔符號：請輸入 1000，而不是 1,000 或 1 000，也不要混用句點和逗號。假設物品堅固、尺寸相同，並以同一方向排成整齊網格；不考慮混合方向、斜放、緩衝材料、箱壁厚度、重量或易碎性。單位僅用於標示結果，不會換算數值。';

  @override
  String get helpDataAndPrivacyTitle => '本機資料與廣告';

  @override
  String get helpDataAndPrivacyContent =>
      '計算在裝置上完成，應用程式不會自行傳送任何內容。只有當您點選「複製結果」或「分享結果」並自行選擇貼上或傳送位置時，尺寸和結果才會離開裝置。最近輸入的尺寸、單位和結果會儲存在此裝置上，下次開啟時恢復；點選重設即可刪除。您選擇的語言和外觀也儲存在裝置上。畫面底部會顯示標準橫幅廣告，載入廣告需要網路連線。';

  @override
  String get adPrivacyOptions => '廣告隱私選項';

  @override
  String get adPrivacyError => '暫時無法開啟隱私選項，請稍後再試。';

  @override
  String get copyResultTooltip => '複製結果';

  @override
  String get shareResultTooltip => '分享結果';

  @override
  String get resultCopied => '已複製結果';

  @override
  String get tryExample => '試用範例';

  @override
  String summaryBox(String value) {
    return '箱子尺寸: $value';
  }

  @override
  String summaryItem(String value) {
    return '物品尺寸: $value';
  }

  @override
  String summaryBestFit(String value) {
    return '最佳方案: $value';
  }
}
