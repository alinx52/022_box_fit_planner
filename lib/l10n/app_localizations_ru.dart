// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Планировщик коробки';

  @override
  String get appDescription =>
      'Сравните все ориентации под 90°, чтобы узнать, сколько одинаковых прямоугольных предметов помещается в коробку.';

  @override
  String get languageTooltip => 'Выбрать язык';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get appearanceTooltip => 'Выбрать оформление';

  @override
  String get appearanceMaterial => 'Материальный';

  @override
  String get appearanceFlat => 'Плоский';

  @override
  String get appearanceSoft => 'Мягкий';

  @override
  String get unitLabel => 'Единица';

  @override
  String get millimetres => 'Миллиметры (мм)';

  @override
  String get centimetres => 'Сантиметры (см)';

  @override
  String get inches => 'Дюймы (in)';

  @override
  String get unitless => 'Без единиц';

  @override
  String get boxDimensions => 'Размеры коробки';

  @override
  String get itemDimensions => 'Размеры предмета';

  @override
  String get boxLength => 'Длина коробки';

  @override
  String get boxWidth => 'Ширина коробки';

  @override
  String get boxHeight => 'Высота коробки';

  @override
  String get itemLength => 'Длина предмета';

  @override
  String get itemWidth => 'Ширина предмета';

  @override
  String get itemHeight => 'Высота предмета';

  @override
  String get calculateFit => 'Рассчитать вместимость';

  @override
  String get reset => 'Сбросить';

  @override
  String get errorRequired => 'Введите значение';

  @override
  String get errorPositive => 'Введите положительное число';

  @override
  String get errorNumber => 'Введите допустимое число';

  @override
  String get errorFinite => 'Введите конечное число';

  @override
  String get errorPrecision => 'Используйте не более 3 знаков после запятой';

  @override
  String get errorLimit => 'Введите не более 1 000 000 000';

  @override
  String get resultsTitle => 'Результаты по ориентациям';

  @override
  String get bestFit => 'Лучший вариант';

  @override
  String get orientation => 'Ориентация';

  @override
  String acrossLength(int count) {
    return 'По длине: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'По ширине: $count';
  }

  @override
  String layers(int count) {
    return 'Слои: $count';
  }

  @override
  String totalItems(String count) {
    return 'Всего предметов: $count';
  }

  @override
  String unusedLength(String value) {
    return 'Остаток по длине: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Остаток по ширине: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Остаток по высоте: $value';
  }

  @override
  String get nothingFits => 'При введённых размерах ничего не помещается';

  @override
  String get assumptionsTitle => 'Перед упаковкой';

  @override
  String get assumptions =>
      'Используются полезные внутренние размеры коробки и одинаковые жёсткие прямоугольные предметы в простой выровненной сетке. Не учитываются наклонный поворот, сжатие, вложение, перегородки, прокладки, толщина стенок, предельная нагрузка и разные размеры предметов.';

  @override
  String get helpTooltip => 'Справка и руководство';

  @override
  String get helpTitle => 'Руководство по укладке в коробки';

  @override
  String get helpProblemSolvedTitle => 'Решаемая задача';

  @override
  String get helpProblemSolvedContent =>
      'Рассчитывает, сколько одинаковых прямоугольных предметов поместится в прямоугольную коробку, если все они уложены одинаково ровной сеткой. Проверяется каждая ориентация предмета с поворотом на 90°, варианты сортируются по общему числу предметов.';

  @override
  String get helpHowToUseTitle => 'Как использовать';

  @override
  String get helpHowToUseContent =>
      'При желании выберите единицу, введите длину, ширину и высоту коробки и предмета и нажмите «Рассчитать вместимость». Используйте одну единицу для всех шести значений. «Сбросить» очищает значения, результаты и единицу.';

  @override
  String get helpReadingResultsTitle => 'Чтение результатов';

  @override
  String get helpReadingResultsContent =>
      'В разделе «Результаты по ориентациям» каждая отличающаяся ориентация предмета показана как длина × ширина × высота, «Лучший вариант» идёт первым. На каждой карточке указаны «По длине», «По ширине», «Слои», «Всего предметов» и остаток по длине, ширине и высоте коробки. Если ни в одной ориентации не помещается ни одного предмета, появляется соответствующее сообщение.';

  @override
  String get helpExampleTitle => 'Пример';

  @override
  String get helpExampleContent =>
      'Коробка 100 × 60 × 40 cm, предмет 30 × 20 × 10 cm.\nЛучший вариант: 20 × 30 × 10 — По длине: 5, По ширине: 2, Слои: 4, Всего предметов: 40. Остаток по длине, ширине и высоте — 0 cm. В ориентации 30 × 20 × 10 помещается только 36.';

  @override
  String get helpLimitsTitle => 'Проверка и ограничения';

  @override
  String get helpLimitsContent =>
      'Все шесть значений обязательны. Каждое должно быть положительным числом не больше 1 000 000 000 и не более чем с 3 знаками после запятой. Дробную часть отделяйте запятой, например 8,5. Не разделяйте разряды: вводите 1000, а не 1.000 или 1 000, и не используйте точку и запятую в одном числе. Предметы считаются жёсткими и одинаковыми, все уложены в одной ориентации ровной сеткой: без смешанных или наклонных положений, уплотнителя, толщины стенок, веса и хрупкости. Единица только подписывает результаты; значения не пересчитываются.';

  @override
  String get helpDataAndPrivacyTitle => 'Локальные данные и реклама';

  @override
  String get helpDataAndPrivacyContent =>
      'Расчёты выполняются на устройстве, и приложение само ничего не отправляет. Размеры и результат покидают устройство, только если вы нажмёте «Копировать результат» или «Поделиться результатом» и сами выберете, куда их вставить или отправить. Последние размеры, единица измерения и результат сохраняются на этом устройстве и восстанавливаются при следующем запуске; кнопка «Сбросить» удаляет их. Выбранные язык и оформление также сохраняются на устройстве. Внизу экрана показывается стандартный рекламный баннер, для загрузки которого нужен интернет.';

  @override
  String get adPrivacyOptions => 'Конфиденциальность рекламы';

  @override
  String get adPrivacyError =>
      'Настройки конфиденциальности недоступны. Повторите попытку позже.';

  @override
  String get copyResultTooltip => 'Копировать результат';

  @override
  String get shareResultTooltip => 'Поделиться результатом';

  @override
  String get resultCopied => 'Результат скопирован';

  @override
  String get tryExample => 'Попробовать пример';

  @override
  String summaryBox(String value) {
    return 'Размеры коробки: $value';
  }

  @override
  String summaryItem(String value) {
    return 'Размеры предмета: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Лучший вариант: $value';
  }
}
