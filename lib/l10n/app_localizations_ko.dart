// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => '상자 맞춤 계산기';

  @override
  String get appDescription =>
      '90°로 정렬한 방향을 비교해 상자에 들어가는 동일한 직육면체 물품 수를 확인하세요.';

  @override
  String get languageTooltip => '언어 선택';

  @override
  String get privacyPolicy => '개인정보처리방침';

  @override
  String get appearanceTooltip => '화면 스타일 선택';

  @override
  String get appearanceMaterial => '머티리얼';

  @override
  String get appearanceFlat => '플랫';

  @override
  String get appearanceSoft => '소프트';

  @override
  String get unitLabel => '단위';

  @override
  String get millimetres => '밀리미터(mm)';

  @override
  String get centimetres => '센티미터(cm)';

  @override
  String get inches => '인치(in)';

  @override
  String get unitless => '단위 없음';

  @override
  String get boxDimensions => '상자 치수';

  @override
  String get itemDimensions => '물품 치수';

  @override
  String get boxLength => '상자 길이';

  @override
  String get boxWidth => '상자 너비';

  @override
  String get boxHeight => '상자 높이';

  @override
  String get itemLength => '물품 길이';

  @override
  String get itemWidth => '물품 너비';

  @override
  String get itemHeight => '물품 높이';

  @override
  String get calculateFit => '맞춤 계산';

  @override
  String get reset => '초기화';

  @override
  String get errorRequired => '값을 입력하세요';

  @override
  String get errorPositive => '양수를 입력하세요';

  @override
  String get errorNumber => '올바른 숫자를 입력하세요';

  @override
  String get errorFinite => '유한한 숫자를 입력하세요';

  @override
  String get errorPrecision => '소수점 이하 3자리까지만 입력하세요';

  @override
  String get errorLimit => '1,000,000,000 이하로 입력하세요';

  @override
  String get resultsTitle => '방향별 결과';

  @override
  String get bestFit => '최적 맞춤';

  @override
  String get orientation => '방향';

  @override
  String acrossLength(int count) {
    return '길이 방향: $count';
  }

  @override
  String acrossWidth(int count) {
    return '너비 방향: $count';
  }

  @override
  String layers(int count) {
    return '층수: $count';
  }

  @override
  String totalItems(String count) {
    return '총 물품 수: $count';
  }

  @override
  String unusedLength(String value) {
    return '남는 길이: $value';
  }

  @override
  String unusedWidth(String value) {
    return '남는 너비: $value';
  }

  @override
  String unusedHeight(String value) {
    return '남는 높이: $value';
  }

  @override
  String get nothingFits => '입력한 치수로는 아무것도 들어가지 않습니다';

  @override
  String get assumptionsTitle => '포장 전 확인';

  @override
  String get assumptions =>
      '사용 가능한 상자 내부 치수와 단단하고 동일한 직육면체 물품을 단순 정렬 격자로 배치한다고 가정합니다. 비스듬한 회전, 압축, 중첩, 칸막이, 완충재, 벽 두께, 하중 제한 또는 서로 다른 물품 크기는 고려하지 않습니다.';

  @override
  String get helpTooltip => '도움말 및 안내';

  @override
  String get helpTitle => '상자 적재 플래너 안내';

  @override
  String get helpProblemSolvedTitle => '해결하는 문제';

  @override
  String get helpProblemSolvedContent =>
      '모든 물품을 같은 방향으로 반듯한 격자에 놓을 때, 크기가 같은 직육면체 물품이 직육면체 상자에 몇 개 들어가는지 계산합니다. 물품의 90° 회전 방향을 모두 비교해 총 물품 수가 많은 순으로 보여 줍니다.';

  @override
  String get helpHowToUseTitle => '사용 방법';

  @override
  String get helpHowToUseContent =>
      '필요하면 단위를 고르고 상자 길이·너비·높이와 물품 길이·너비·높이를 입력한 뒤 맞춤 계산을 누르세요. 여섯 값은 모두 같은 단위로 입력합니다. 초기화를 누르면 값, 결과, 단위가 처음 상태로 돌아갑니다.';

  @override
  String get helpReadingResultsTitle => '결과 확인';

  @override
  String get helpReadingResultsContent =>
      '방향별 결과에는 서로 다른 물품 방향이 길이 × 너비 × 높이 형식으로 표시되며 최적 맞춤이 맨 위에 옵니다. 각 카드에는 길이 방향, 너비 방향, 층수, 총 물품 수와 상자에 남는 길이·너비·높이가 나옵니다. 어떤 방향으로도 한 개가 들어가지 않으면 아무것도 들어가지 않는다는 안내가 표시됩니다.';

  @override
  String get helpExampleTitle => '대표 예시';

  @override
  String get helpExampleContent =>
      '상자 100 × 60 × 40 cm, 물품 30 × 20 × 10 cm.\n최적 맞춤: 20 × 30 × 10 — 길이 방향: 5, 너비 방향: 2, 층수: 4, 총 물품 수: 40. 남는 길이·너비·높이는 모두 0 cm입니다. 30 × 20 × 10 방향은 36개만 들어갑니다.';

  @override
  String get helpLimitsTitle => '검증 및 제한사항';

  @override
  String get helpLimitsContent =>
      '여섯 값은 모두 필수이며, 각각 1,000,000,000 이하의 양수이고 소수점 이하 3자리까지만 허용됩니다. 소수점은 8.5처럼 마침표로 입력하세요. 천 단위 구분 기호는 쓸 수 없으므로 1,000이나 1 000이 아니라 1000으로 입력하고, 마침표와 쉼표를 함께 쓰지 마세요. 물품은 단단하고 크기가 같으며 한 방향으로 반듯한 격자에 놓인다고 가정합니다. 방향 섞기, 기울여 놓기, 완충재, 상자 벽 두께, 무게, 파손 위험은 반영하지 않습니다. 단위는 결과 표시용이며 값을 변환하지 않습니다.';

  @override
  String get helpDataAndPrivacyTitle => '로컬 데이터 및 광고';

  @override
  String get helpDataAndPrivacyContent =>
      '계산은 기기에서 이루어지며 앱이 스스로 전송하는 것은 없습니다. 치수와 결과는 ‘결과 복사’ 또는 ‘결과 공유’를 눌러 붙여 넣거나 보낼 곳을 직접 선택한 경우에만 기기 밖으로 나갑니다. 마지막으로 입력한 치수, 단위와 결과는 이 기기에 저장되어 다음에 다시 표시되며, 초기화를 누르면 삭제됩니다. 선택한 언어와 화면 스타일도 기기에 저장됩니다. 화면 하단에 표준 배너 광고가 표시되며 광고를 불러오려면 인터넷 연결이 필요합니다.';

  @override
  String get adPrivacyOptions => '광고 개인정보 설정';

  @override
  String get adPrivacyError => '개인정보 설정을 열 수 없습니다. 나중에 다시 시도하세요.';

  @override
  String get copyResultTooltip => '결과 복사';

  @override
  String get shareResultTooltip => '결과 공유';

  @override
  String get resultCopied => '결과를 복사했습니다';

  @override
  String get tryExample => '예시로 해 보기';

  @override
  String summaryBox(String value) {
    return '상자 치수: $value';
  }

  @override
  String summaryItem(String value) {
    return '물품 치수: $value';
  }

  @override
  String summaryBestFit(String value) {
    return '최적 맞춤: $value';
  }
}
