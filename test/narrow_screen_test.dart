import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:box_fit_planner/app.dart';
import 'package:box_fit_planner/design_system.dart';
import 'package:box_fit_planner/home_page.dart';
import 'package:box_fit_planner/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  // Layout overflow on common narrow phones fails the test automatically.
  for (final width in [320.0, 360.0]) {
    testWidgets('first screen fits a $width dp wide phone', (tester) async {
      tester.view.physicalSize = Size(width * 3, 2400);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      expect(find.byType(MaterialApp), findsOneWidget);
    });
  }

  // Store screenshot phone-02 inputs, rendered with long and RTL locales.
  const exampleInputs = {
    'boxLength': '100',
    'boxWidth': '60',
    'boxHeight': '40',
    'itemLength': '30',
    'itemWidth': '20',
    'itemHeight': '10',
  };
  const locales = [
    Locale('en'),
    Locale('de'),
    Locale('fr'),
    Locale('nl'),
    Locale('ru'),
    Locale('ar'),
    Locale('hi'),
  ];

  for (final width in [320.0, 360.0]) {
    for (final locale in locales) {
      testWidgets('result view fits $width dp in ${locale.toLanguageTag()}', (
        tester,
      ) async {
        // Tall surface so every result card is laid out and checked.
        tester.view.physicalSize = Size(width * 3, 3600 * 3);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: buildAppTheme(Brightness.light),
            home: HomePage(
              locale: locale,
              onLocaleChanged: (_) {},
              designStyle: appDesignStyle,
              onDesignStyleChanged: (_) {},
            ),
          ),
        );
        await tester.pump();
        for (final entry in exampleInputs.entries) {
          await tester.enterText(find.byKey(ValueKey(entry.key)), entry.value);
        }
        await tester.tap(find.byKey(const ValueKey('calculate-fit')));
        await tester.pumpAndSettle();

        expect(find.byKey(const ValueKey('best-orientation')), findsOneWidget);
        expect(find.text('20 × 30 × 10'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }
}
