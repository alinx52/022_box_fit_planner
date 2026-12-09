// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Box Fit Planner';

  @override
  String get appDescription =>
      'See how many identical rectangular items fit in a box using 90° aligned orientations.';

  @override
  String get languageTooltip => 'Choose language';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get appearanceTooltip => 'Choose appearance';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Flat';

  @override
  String get appearanceSoft => 'Soft';

  @override
  String get unitLabel => 'Unit';

  @override
  String get millimetres => 'Millimetres (mm)';

  @override
  String get centimetres => 'Centimetres (cm)';

  @override
  String get inches => 'Inches (in)';

  @override
  String get unitless => 'No unit';

  @override
  String get boxDimensions => 'Box dimensions';

  @override
  String get itemDimensions => 'Item dimensions';

  @override
  String get boxLength => 'Box length';

  @override
  String get boxWidth => 'Box width';

  @override
  String get boxHeight => 'Box height';

  @override
  String get itemLength => 'Item length';

  @override
  String get itemWidth => 'Item width';

  @override
  String get itemHeight => 'Item height';

  @override
  String get calculateFit => 'Calculate fit';

  @override
  String get reset => 'Reset';

  @override
  String get errorRequired => 'Enter a value';

  @override
  String get errorPositive => 'Enter a positive number';

  @override
  String get errorNumber => 'Enter a valid number';

  @override
  String get errorFinite => 'Enter a finite number';

  @override
  String get errorPrecision => 'Use no more than 3 decimal places';

  @override
  String get errorLimit => 'Enter 1,000,000,000 or less';

  @override
  String get resultsTitle => 'Orientation results';

  @override
  String get bestFit => 'Best fit';

  @override
  String get orientation => 'Orientation';

  @override
  String acrossLength(int count) {
    return 'Across length: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'Across width: $count';
  }

  @override
  String layers(int count) {
    return 'Layers: $count';
  }

  @override
  String totalItems(String count) {
    return 'Total items: $count';
  }

  @override
  String unusedLength(String value) {
    return 'Unused length: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Unused width: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Unused height: $value';
  }

  @override
  String get nothingFits => 'Nothing fits with the entered dimensions';

  @override
  String get assumptionsTitle => 'Before you pack';

  @override
  String get assumptions =>
      'Uses usable internal box dimensions and rigid, identical rectangular items in a simple aligned grid. It does not allow angled rotation, compression, nesting, dividers, padding, wall thickness, load limits, or mixed item sizes.';

  @override
  String get helpTooltip => 'Help & Guide';

  @override
  String get helpTitle => 'Box Fit Planner Guide';

  @override
  String get helpProblemSolvedTitle => 'Problem Solved';

  @override
  String get helpProblemSolvedContent =>
      'Finds how many identical rectangular items fit inside a rectangular box when all items face the same way in one aligned grid. It tries every 90° orientation of the item and ranks them by total items.';

  @override
  String get helpHowToUseTitle => 'How to Use';

  @override
  String get helpHowToUseContent =>
      'Optionally choose a unit, enter the box length, width and height and the item length, width and height, then tap Calculate fit. Use the same unit for all six values. Reset clears the values, results and unit.';

  @override
  String get helpReadingResultsTitle => 'Reading Results';

  @override
  String get helpReadingResultsContent =>
      'Orientation results lists each distinct item orientation as length × width × height, with Best fit first. Each card shows Across length, Across width, Layers, Total items and the unused length, width and height left in the box. If no orientation fits even one item, a nothing-fits notice appears.';

  @override
  String get helpExampleTitle => 'Example';

  @override
  String get helpExampleContent =>
      'Box 100 × 60 × 40 cm, item 30 × 20 × 10 cm.\nBest fit: 20 × 30 × 10 — Across length: 5, Across width: 2, Layers: 4, Total items: 40. Unused length, width and height are all 0 cm. The 30 × 20 × 10 orientation fits only 36.';

  @override
  String get helpLimitsTitle => 'Validation & Limitations';

  @override
  String get helpLimitsContent =>
      'All six values are required. Each must be a positive number up to 1,000,000,000 with at most 3 decimal places. For decimals, use a period, as in 8.5. Do not use thousands separators: enter 1000, not 1,000 or 1 000, and do not mix periods and commas. Items are treated as rigid and identical, all in one orientation in a straight grid: no mixed or angled placement, padding, wall thickness, weight or fragility. The unit only labels results; values are not converted.';

  @override
  String get helpDataAndPrivacyTitle => 'Local Data & Ads';

  @override
  String get helpDataAndPrivacyContent =>
      'Calculations run on your device and the app sends nothing by itself. Your dimensions and result leave the device only if you tap Copy result or Share result and choose where to paste or send them. Your latest dimensions, unit and result are saved on this device and restored next time; Reset removes them. Your language and appearance choices are also stored on the device. A standard banner ad appears at the bottom of the screen and needs an internet connection.';

  @override
  String get adPrivacyOptions => 'Ad privacy options';

  @override
  String get adPrivacyError =>
      'Privacy options are unavailable. Please try again later.';

  @override
  String get copyResultTooltip => 'Copy result';

  @override
  String get shareResultTooltip => 'Share result';

  @override
  String get resultCopied => 'Result copied';

  @override
  String get tryExample => 'Try example';

  @override
  String summaryBox(String value) {
    return 'Box dimensions: $value';
  }

  @override
  String summaryItem(String value) {
    return 'Item dimensions: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Best fit: $value';
  }
}
