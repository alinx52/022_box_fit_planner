import 'dart:async';

import 'package:box_fit_planner/app.dart';
import 'package:box_fit_planner/l10n/app_localizations.dart';
import 'package:box_fit_planner/session_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/types.dart';

/// Holds the first write until released, so a later write could finish first
/// if saves were not serialized.
base class _SlowFirstWritePreferences extends InMemorySharedPreferencesAsync {
  _SlowFirstWritePreferences() : super.empty();

  final _firstWrite = Completer<void>();
  var _writes = 0;

  void releaseFirstWrite() => _firstWrite.complete();

  @override
  Future<bool> setString(
    String key,
    String value,
    SharedPreferencesOptions options,
  ) async {
    if (_writes++ == 0) await _firstWrite.future;
    return super.setString(key, value, options);
  }
}

const _fieldKeys = [
  'boxLength',
  'boxWidth',
  'boxHeight',
  'itemLength',
  'itemWidth',
  'itemHeight',
];

const _exampleSummary =
    'Box dimensions: 100 × 60 × 40 cm\n'
    'Item dimensions: 30 × 20 × 10 cm\n'
    'Best fit: 20 × 30 × 10 cm\n'
    'Across length: 5\n'
    'Across width: 2\n'
    'Layers: 4\n'
    'Total items: 40\n'
    'Unused length: 0 cm\n'
    'Unused width: 0 cm\n'
    'Unused height: 0 cm';

void main() {
  late List<MethodCall> platformCalls;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    AppSessionStore.resetWriteQueue();
    platformCalls = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          platformCalls.add(call);
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  final en = lookupAppLocalizations(const Locale('en'));
  final tryExample = find.byKey(const ValueKey('try-example'));

  Future<void> launch(WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
  }

  Future<void> relaunch(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await launch(tester);
  }

  String fieldText(WidgetTester tester, String key) =>
      tester.widget<TextField>(find.byKey(ValueKey(key))).controller!.text;

  List<String> haptics() => [
    for (final call in platformCalls)
      if (call.method == 'HapticFeedback.vibrate') call.arguments as String,
  ];

  Future<void> tapCalculate(WidgetTester tester) async {
    await tester.tap(find.byKey(const ValueKey('calculate-fit')));
    await tester.pumpAndSettle();
  }

  testWidgets('try example fills the HelpPage example and shows its result', (
    tester,
  ) async {
    await launch(tester);
    expect(tryExample, findsOneWidget);
    expect(find.text(en.tryExample), findsOneWidget);

    await tester.tap(tryExample);
    await tester.pumpAndSettle();

    expect(
      [for (final key in _fieldKeys) fieldText(tester, key)],
      ['100', '60', '40', '30', '20', '10'],
    );
    expect(find.text(en.centimetres), findsOneWidget);
    expect(find.text(en.resultsTitle), findsOneWidget);
    expect(find.byKey(const ValueKey('best-orientation')), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('best-orientation'))).data,
      '20 × 30 × 10',
    );
    expect(find.text(en.totalItems('40'), skipOffstage: false), findsWidgets);
    expect(tryExample, findsNothing);
    expect(haptics(), contains('HapticFeedbackType.mediumImpact'));
  });

  testWidgets('try example hides once the user types a value', (tester) async {
    await launch(tester);
    expect(tryExample, findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('boxLength')), '5');
    await tester.pumpAndSettle();
    expect(tryExample, findsNothing);
  });

  testWidgets('copy puts a localized plain-text summary on the clipboard', (
    tester,
  ) async {
    await launch(tester);
    await tester.tap(tryExample);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('share-result')), findsOneWidget);
    expect(find.byTooltip(en.shareResultTooltip), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('copy-result')));
    await tester.pump();

    final copy = platformCalls.lastWhere(
      (call) => call.method == 'Clipboard.setData',
    );
    expect((copy.arguments as Map)['text'], _exampleSummary);
    expect(find.text(en.resultCopied), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets(
    'share hands only the visible summary to the system sheet on tap',
    (tester) async {
      const shareChannel = MethodChannel('dev.fluttercommunity.plus/share');
      final shareCalls = <MethodCall>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(shareChannel, (call) async {
            shareCalls.add(call);
            return 'dev.fluttercommunity.plus/share/unavailable';
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(shareChannel, null),
      );

      await launch(tester);
      await tester.tap(tryExample);
      await tester.pumpAndSettle();

      // Calculating and saving never exports anything by itself.
      expect(shareCalls, isEmpty);

      await tester.tap(find.byKey(const ValueKey('share-result')));
      await tester.pumpAndSettle();

      // One user-initiated hand-off to the OS share sheet, carrying exactly the
      // same plain-text summary the user can copy, and nothing else.
      expect(shareCalls, hasLength(1));
      final args = Map<String, Object?>.from(
        shareCalls.single.arguments as Map,
      );
      expect(args['text'], _exampleSummary);
      expect(args['uri'], isNull);
      expect(args['paths'] ?? const [], isEmpty);
      expect(haptics(), contains('HapticFeedbackType.selectionClick'));
    },
  );

  testWidgets('copy text follows the selected language', (tester) async {
    await launch(tester);
    await tester.tap(find.byKey(const ValueKey('language')));
    await tester.pumpAndSettle();
    final option = find.byKey(const ValueKey('locale-de'));
    await tester.ensureVisible(option);
    await tester.tap(option);
    await tester.pumpAndSettle();

    await tester.tap(tryExample);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('copy-result')));
    await tester.pump();

    final de = lookupAppLocalizations(const Locale('de'));
    final text =
        (platformCalls
                    .lastWhere((call) => call.method == 'Clipboard.setData')
                    .arguments
                as Map)['text']
            as String;
    expect(text, startsWith(de.summaryBox('100 × 60 × 40 cm')));
    expect(text, contains(de.totalItems('40')));
    expect(text, isNot(contains('Box dimensions')));
    expect(find.text(de.resultCopied), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets('inputs, unit and result are restored after relaunch', (
    tester,
  ) async {
    await launch(tester);
    final values = ['50', '40', '30', '10', '10', '10'];
    for (var index = 0; index < _fieldKeys.length; index++) {
      await tester.enterText(
        find.byKey(ValueKey(_fieldKeys[index])),
        values[index],
      );
    }
    await tester.tap(find.byKey(const ValueKey('unit-selector')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(en.inches).last);
    await tester.pumpAndSettle();
    await tapCalculate(tester);
    expect(find.text(en.totalItems('60'), skipOffstage: false), findsWidgets);

    await relaunch(tester);

    expect([for (final key in _fieldKeys) fieldText(tester, key)], values);
    expect(find.text(en.inches), findsOneWidget);
    expect(find.text(en.resultsTitle), findsOneWidget);
    expect(find.text(en.totalItems('60'), skipOffstage: false), findsWidgets);
    expect(tryExample, findsNothing);
  });

  testWidgets('typed inputs without a result are restored too', (tester) async {
    await launch(tester);
    await tester.enterText(find.byKey(const ValueKey('boxWidth')), '12.5');
    await tester.pump(const Duration(seconds: 1));

    await relaunch(tester);

    expect(fieldText(tester, 'boxWidth'), '12.5');
    expect(find.text(en.resultsTitle), findsNothing);
  });

  testWidgets('an edit made just before leaving the page is not lost', (
    tester,
  ) async {
    await launch(tester);
    await tester.enterText(find.byKey(const ValueKey('boxLength')), '77');
    // Leave well before the 400 ms debounce would have saved the edit.
    await tester.pump(const Duration(milliseconds: 50));

    await relaunch(tester);

    expect(fieldText(tester, 'boxLength'), '77');
  });

  testWidgets('backgrounding the app saves a pending edit immediately', (
    tester,
  ) async {
    await launch(tester);
    await tester.enterText(find.byKey(const ValueKey('boxHeight')), '42');
    await tester.pump(const Duration(milliseconds: 50));
    expect(await AppSessionStore.load(), isNull);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();

    final saved = await AppSessionStore.load();
    expect((saved?['fields'] as Map?)?['boxHeight'], '42');
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });

  test('overlapping saves leave the latest state on disk', () async {
    final slow = _SlowFirstWritePreferences();
    SharedPreferencesAsyncPlatform.instance = slow;

    final older = AppSessionStore.save({'unit': 'cm'});
    final newer = AppSessionStore.save({'unit': 'in'});
    await Future<void>.delayed(Duration.zero);
    slow.releaseFirstWrite();
    await Future.wait([older, newer]);

    expect((await AppSessionStore.load())?['unit'], 'in');

    final saveBeforeClear = AppSessionStore.save({'unit': 'mm'});
    await Future.wait([saveBeforeClear, AppSessionStore.clear()]);
    expect(await AppSessionStore.load(), isNull);
  });

  testWidgets('reset clears the saved session', (tester) async {
    await launch(tester);
    await tester.tap(tryExample);
    await tester.pumpAndSettle();
    expect(await AppSessionStore.load(), isNotNull);

    await tester.tap(find.byKey(const ValueKey('reset')));
    await tester.pumpAndSettle();
    expect(await AppSessionStore.load(), isNull);
    expect(tryExample, findsOneWidget);

    await relaunch(tester);
    expect(fieldText(tester, 'boxLength'), isEmpty);
    expect(find.text(en.resultsTitle), findsNothing);
    expect(tryExample, findsOneWidget);
  });

  testWidgets('haptics mark unit choice, results and blocked actions', (
    tester,
  ) async {
    await launch(tester);

    await tapCalculate(tester);
    expect(haptics(), ['HapticFeedbackType.heavyImpact']);
    expect(find.text(en.errorRequired), findsWidgets);

    platformCalls.clear();
    await tester.tap(find.byKey(const ValueKey('unit-selector')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(en.millimetres).last);
    await tester.pumpAndSettle();
    expect(haptics(), ['HapticFeedbackType.selectionClick']);

    platformCalls.clear();
    for (final key in _fieldKeys) {
      await tester.enterText(find.byKey(ValueKey(key)), '10');
    }
    await tester.pumpAndSettle();
    expect(haptics(), isEmpty);
    await tapCalculate(tester);
    expect(haptics(), ['HapticFeedbackType.mediumImpact']);
  });
}
