import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:box_fit_planner/fit_calculator.dart';
import 'package:box_fit_planner/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

const _helpKeys = [
  'helpProblemSolvedContent',
  'helpHowToUseContent',
  'helpReadingResultsContent',
  'helpExampleContent',
  'helpLimitsContent',
  'helpDataAndPrivacyContent',
];

String _plain(String value) =>
    value.replaceAll(RegExp('[\u200e\u2066-\u2069]'), '');

void main() {
  test('help example numbers are produced by the calculator', () {
    final results = calculateFits(
      const Dimensions(100, 60, 40),
      const Dimensions(30, 20, 10),
    );
    final best = results.first;
    expect(best.orientation.identity, '20.0|30.0|10.0');
    expect(best.acrossLength, 5);
    expect(best.acrossWidth, 2);
    expect(best.layers, 4);
    expect(best.total, BigInt.from(40));
    expect(best.unusedLength, 0);
    expect(best.unusedWidth, 0);
    expect(best.unusedHeight, 0);
    final asEntered = results.firstWhere(
      (result) => result.orientation.identity == '30.0|20.0|10.0',
    );
    expect(asEntered.total, BigInt.from(36));
  });

  test('every locale help example matches its own result labels', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      final example = _plain(l10n.helpExampleContent);
      final tag = locale.toLanguageTag();
      for (final expected in [
        '100 × 60 × 40 cm',
        '30 × 20 × 10 cm',
        '20 × 30 × 10',
        l10n.bestFit,
        l10n.acrossLength(5),
        l10n.acrossWidth(2),
        l10n.layers(4),
        l10n.totalItems('40'),
        '0 cm',
        '36',
      ]) {
        expect(example, contains(expected), reason: '$tag: $expected');
      }
      expect(
        l10n.helpHowToUseContent,
        contains(l10n.calculateFit),
        reason: tag,
      );
      expect(l10n.helpHowToUseContent, contains(l10n.reset), reason: tag);
    }
  });

  test('privacy help discloses that copy and share export the result', () {
    // The result can leave the device through the user's own Copy result or
    // Share result tap, so the data notice must say so instead of claiming
    // that nothing is ever sent.
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      final notice = _plain(l10n.helpDataAndPrivacyContent);
      final tag = locale.toLanguageTag();
      expect(notice, contains(l10n.copyResultTooltip), reason: tag);
      expect(notice, contains(l10n.shareResultTooltip), reason: tag);
    }
    final en = lookupAppLocalizations(const Locale('en'));
    expect(en.helpDataAndPrivacyContent, isNot(contains('nothing is sent')));
  });

  test('help never describes features the app does not have', () {
    final arbFiles = Directory('lib/l10n')
        .listSync()
        .whereType<File>()
        .where((file) => file.path.endsWith('.arb'));
    for (final file in arbFiles) {
      final arb = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      for (final key in _helpKeys) {
        final value = arb[key] as String;
        // No volume-utilization percentage or old 30 × 20 × 10 box example.
        expect(value, isNot(contains('%')), reason: '${file.path} $key');
        expect(
          value.toLowerCase(),
          isNot(contains('30 x 20 x 10')),
          reason: '${file.path} $key',
        );
      }
      if (!file.path.endsWith('app_en.arb')) {
        expect(
          arb['helpExampleContent'],
          isNot(contains('Best fit')),
          reason: '${file.path} must not fall back to English',
        );
      }
    }
  });
}
