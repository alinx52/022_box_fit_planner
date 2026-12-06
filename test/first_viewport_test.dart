import 'package:box_fit_planner/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // 640 and 740 dp tall phones minus the 50 dp standard banner, which debug
  // tests do not render.
  for (final height in [590.0, 690.0]) {
    testWidgets('Calculate fit is in the first viewport at 360x$height dp', (
      tester,
    ) async {
      tester.view.physicalSize = Size(360 * 3, height * 3);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      final button = tester.getRect(
        find.byKey(const ValueKey('calculate-fit')),
      );
      // The pinned footer starts at its help button row.
      final footerTop = tester
          .getRect(find.byIcon(Icons.help_outline).first)
          .top;
      expect(button.bottom, lessThanOrEqualTo(footerTop));
    });
  }
}
