// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => '箱詰め計画';

  @override
  String get appDescription => '90°にそろえた向きを比較し、同じ直方体の品物が箱にいくつ入るか確認します。';

  @override
  String get languageTooltip => '言語を選択';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get appearanceTooltip => '表示スタイルを選択';

  @override
  String get appearanceMaterial => 'マテリアル';

  @override
  String get appearanceFlat => 'フラット';

  @override
  String get appearanceSoft => 'ソフト';

  @override
  String get unitLabel => '単位';

  @override
  String get millimetres => 'ミリメートル (mm)';

  @override
  String get centimetres => 'センチメートル (cm)';

  @override
  String get inches => 'インチ (in)';

  @override
  String get unitless => '単位なし';

  @override
  String get boxDimensions => '箱の寸法';

  @override
  String get itemDimensions => '品物の寸法';

  @override
  String get boxLength => '箱の長さ';

  @override
  String get boxWidth => '箱の幅';

  @override
  String get boxHeight => '箱の高さ';

  @override
  String get itemLength => '品物の長さ';

  @override
  String get itemWidth => '品物の幅';

  @override
  String get itemHeight => '品物の高さ';

  @override
  String get calculateFit => '収納数を計算';

  @override
  String get reset => 'リセット';

  @override
  String get errorRequired => '値を入力してください';

  @override
  String get errorPositive => '正の数を入力してください';

  @override
  String get errorNumber => '有効な数値を入力してください';

  @override
  String get errorFinite => '有限の数値を入力してください';

  @override
  String get errorPrecision => '小数点以下3桁以内で入力してください';

  @override
  String get errorLimit => '1,000,000,000以下で入力してください';

  @override
  String get resultsTitle => '向き別の結果';

  @override
  String get bestFit => '最適な向き';

  @override
  String get orientation => '向き';

  @override
  String acrossLength(int count) {
    return '長さ方向: $count';
  }

  @override
  String acrossWidth(int count) {
    return '幅方向: $count';
  }

  @override
  String layers(int count) {
    return '段数: $count';
  }

  @override
  String totalItems(String count) {
    return '品物の合計: $count';
  }

  @override
  String unusedLength(String value) {
    return '余る長さ: $value';
  }

  @override
  String unusedWidth(String value) {
    return '余る幅: $value';
  }

  @override
  String unusedHeight(String value) {
    return '余る高さ: $value';
  }

  @override
  String get nothingFits => '入力した寸法では何も入りません';

  @override
  String get assumptionsTitle => '梱包前の確認';

  @override
  String get assumptions =>
      '使用可能な箱の内寸と、硬く同一の直方体品を単純な整列格子で配置する前提です。斜めの回転、圧縮、入れ子、仕切り、緩衝材、壁厚、荷重制限、異なる品物サイズは考慮しません。';

  @override
  String get helpTooltip => 'ヘルプと使い方';

  @override
  String get helpTitle => '箱詰め・収納プランナーガイド';

  @override
  String get helpProblemSolvedTitle => '解決する課題';

  @override
  String get helpProblemSolvedContent =>
      'すべての品物を同じ向きでまっすぐな格子状に並べたとき、同じ大きさの直方体の品物が直方体の箱にいくつ入るかを求めます。品物の90°回転の向きをすべて比べ、合計数の多い順に並べます。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '必要に応じて単位を選び、箱の長さ・幅・高さと品物の長さ・幅・高さを入力して「収納数を計算」をタップします。6つの値はすべて同じ単位で入力してください。「リセット」で値・結果・単位が初期状態に戻ります。';

  @override
  String get helpReadingResultsTitle => '結果の見方';

  @override
  String get helpReadingResultsContent =>
      '「向き別の結果」には、異なる品物の向きが 長さ × 幅 × 高さ の形で表示され、「最適な向き」が先頭に来ます。各カードには長さ方向、幅方向、段数、品物の合計と、箱に余る長さ・幅・高さが表示されます。どの向きでも1個も入らない場合は、その旨のお知らせが表示されます。';

  @override
  String get helpExampleTitle => '具体例';

  @override
  String get helpExampleContent =>
      '箱 100 × 60 × 40 cm、品物 30 × 20 × 10 cm。\n最適な向き: 20 × 30 × 10 — 長さ方向: 5、幅方向: 2、段数: 4、品物の合計: 40。余る長さ・幅・高さはすべて 0 cm です。30 × 20 × 10 の向きでは36個しか入りません。';

  @override
  String get helpLimitsTitle => '検証と制限事項';

  @override
  String get helpLimitsContent =>
      '6つの値はすべて必須で、それぞれ1,000,000,000以下の正の数、小数点以下3桁までです。小数点は 8.5 のようにピリオドで入力してください。桁区切りは使えないため、1,000 や 1 000 ではなく 1000 と入力し、ピリオドとカンマを混在させないでください。品物は変形しない同じ大きさのものとし、1つの向きでまっすぐな格子状に並べる前提です。向きの混在、斜め置き、緩衝材、箱の壁の厚さ、重さ、壊れやすさは考慮しません。単位は結果の表示用で、値は換算されません。';

  @override
  String get helpDataAndPrivacyTitle => 'ローカルデータと広告';

  @override
  String get helpDataAndPrivacyContent =>
      '計算は端末上で行われ、アプリが自動で送信することはありません。寸法と結果が端末の外に出るのは、「結果をコピー」または「結果を共有」をタップし、貼り付け先や送信先をご自身で選んだ場合だけです。最後に入力した寸法・単位と結果はこの端末に保存され、次回も表示されます。リセットすると削除されます。選択した言語と表示スタイルも端末に保存されます。画面下部に標準バナー広告が表示され、広告の読み込みにはインターネット接続が必要です。';

  @override
  String get adPrivacyOptions => '広告のプライバシー設定';

  @override
  String get adPrivacyError => 'プライバシー設定を開けません。後でもう一度お試しください。';

  @override
  String get copyResultTooltip => '結果をコピー';

  @override
  String get shareResultTooltip => '結果を共有';

  @override
  String get resultCopied => '結果をコピーしました';

  @override
  String get tryExample => '例を試す';

  @override
  String summaryBox(String value) {
    return '箱の寸法: $value';
  }

  @override
  String summaryItem(String value) {
    return '品物の寸法: $value';
  }

  @override
  String summaryBestFit(String value) {
    return '最適な向き: $value';
  }
}
