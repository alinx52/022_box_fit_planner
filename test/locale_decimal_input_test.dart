import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:box_fit_planner/app.dart';
import 'package:box_fit_planner/l10n/app_localizations.dart';
import 'package:box_fit_planner/locale_decimal.dart';
import 'package:box_fit_planner/fit_calculator.dart';

const _commaLocales = [
  'es', 'fr', 'de', 'pt', 'pt_BR', 'it', 'nl', 'ru', 'id', 'vi', //
];

Future<void> _pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 4000);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
}

Future<void> _chooseLocale(WidgetTester tester, String tag) async {
  await tester.tap(find.byKey(const ValueKey('language')));
  await tester.pumpAndSettle();
  final item = find.byKey(ValueKey('locale-$tag'));
  await tester.ensureVisible(item);
  await tester.tap(item);
  await tester.pumpAndSettle();
}

Future<void> _calculate(WidgetTester tester, List<String> values) async {
  const keys = [
    'boxLength',
    'boxWidth',
    'boxHeight',
    'itemLength',
    'itemWidth',
    'itemHeight',
  ];
  for (var index = 0; index < keys.length; index++) {
    await tester.enterText(find.byKey(ValueKey(keys[index])), values[index]);
  }
  final button = find.byKey(const ValueKey('calculate-fit'));
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

String _bestOrientation(WidgetTester tester) =>
    tester.widget<Text>(find.byKey(const ValueKey('best-orientation'))).data!;

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('locale decimal separators', () {
    test('intl symbols give each locale its decimal separator', () {
      for (final locale in [
        'en', 'ko', 'ja', 'zh', 'zh_Hans', 'zh_Hant', 'ar', 'hi', //
        ..._commaLocales,
      ]) {
        expect(
          decimalSeparatorFor(locale),
          _commaLocales.contains(locale) ? ',' : '.',
          reason: locale,
        );
      }
    });

    test('thousands groups are rejected, never read as a decimal', () {
      expect(normalizeDecimalInput('1,000'), isNull);
      expect(normalizeDecimalInput('12,345,678'), isNull);
      expect(normalizeDecimalInput('8.5'), '8.5');
      expect(normalizeDecimalInput('8,5'), '8.5');
      expect(normalizeDecimalInput('8,5', decimalSeparator: ','), '8.5');
      expect(normalizeDecimalInput('1,000', decimalSeparator: ','), '1.000');
      expect(normalizeDecimalInput('1.000', decimalSeparator: ','), isNull);
      expect(normalizeDecimalInput('0.5', decimalSeparator: ','), '0.5');
      expect(normalizeDecimalInput('1.000,5', decimalSeparator: ','), isNull);
      expect(normalizeDecimalInput('1,000.5'), isNull);
      expect(normalizeDecimalInput('1 000', decimalSeparator: ','), isNull);
      expect(
        normalizeDecimalInput('1\u00a0000', decimalSeparator: ','),
        isNull,
      );
      expect(normalizeDecimalInput('١٠\u00a0٠٠٠'), isNull);
    });

    test('locale digits and the Arabic decimal mark are normalized', () {
      expect(normalizeDecimalInput('٢٤٠٠'), '2400');
      expect(normalizeDecimalInput('٨٫٥'), '8.5');
      expect(normalizeDecimalInput('۱۲'), '12');
      expect(normalizeDecimalInput('८.५'), '8.5');
    });

    test('help states each locale decimal rule', () {
      for (final file in Directory('lib/l10n').listSync().whereType<File>()) {
        if (!file.path.endsWith('.arb')) continue;
        final locale = file.uri.pathSegments.last.replaceAll(
          RegExp(r'^app_|\.arb$'),
          '',
        );
        final arb = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
        final limits = (arb['helpLimitsContent'] as String).replaceAll(
          '\u200e',
          '',
        );
        final comma = _commaLocales.contains(locale);
        expect(limits, contains(comma ? '8,5' : '8.5'), reason: locale);
        expect(limits, contains(comma ? '1.000' : '1,000'), reason: locale);
        expect(limits, contains('1000'), reason: locale);
        expect(limits, isNot(contains('\u2066')), reason: locale);
        expect(limits, isNot(contains('\u2069')), reason: locale);
      }
    });
  });

  test('results use the locale decimal separator, English unchanged', () {
    expect(formatMeasurement(0.5), '0.5');
    expect(formatMeasurement(8.125), '8.125');
    expect(formatMeasurement(8.5, decimalSeparator: ','), '8,5');
    expect(formatMeasurement(20, decimalSeparator: ','), '20');
  });

  testWidgets('English "1,000" is rejected, never read as 1', (tester) async {
    await _pumpApp(tester);
    await _calculate(tester, ['1,000', '60', '40', '30', '20', '10']);

    final en = lookupAppLocalizations(const Locale('en'));
    expect(find.text(en.errorNumber), findsOneWidget);
    expect(find.byKey(const ValueKey('best-orientation')), findsNothing);
    expect(find.text(en.resultsTitle), findsNothing);
  });

  testWidgets('German "8,5" is accepted as 8.5 and "1.000" is rejected', (
    tester,
  ) async {
    await _pumpApp(tester);
    await _chooseLocale(tester, 'de');
    await _calculate(tester, ['17', '1', '1', '8,5', '1', '1']);

    final de = lookupAppLocalizations(const Locale('de'));
    expect(find.text(de.errorNumber), findsNothing);
    expect(_bestOrientation(tester), '8,5 × 1 × 1');
    expect(find.text(de.totalItems('2')), findsOneWidget);

    await _calculate(tester, ['1.000', '1', '1', '8,5', '1', '1']);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('boxLength')),
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(de.errorNumber), findsOneWidget);
    // The previous valid result stays visible.
    expect(_bestOrientation(tester), '8,5 × 1 × 1');
  });

  testWidgets('Arabic-Indic digits are accepted', (tester) async {
    await _pumpApp(tester);
    await _chooseLocale(tester, 'ar');
    await _calculate(tester, ['١٠٠', '٦٠', '٤٠', '٣٠', '٢٠', '١٠']);

    final ar = lookupAppLocalizations(const Locale('ar'));
    expect(find.text(ar.errorNumber), findsNothing);
    expect(_bestOrientation(tester), '20 × 30 × 10');
    expect(find.text(ar.totalItems('40')), findsWidgets);
  });
}
