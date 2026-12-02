import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/pump.dart';

void main() {
  setUpAll(loadAppFonts);

  // Edges of the size classes (599/600, 839/840, 1199/1200) plus extremes.
  const widths = [
    320.0,
    390.0,
    599.0,
    600.0,
    839.0,
    840.0,
    1199.0,
    1200.0,
    1920.0,
  ];

  testWidgets('no layout errors at any size-class edge', (tester) async {
    for (final width in widths) {
      await pumpAt(tester, width, height: tallPage);
      expect(tester.takeException(), isNull, reason: 'width $width');
    }
  });

  testWidgets('text is held to 120% however large the device setting is', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await pumpAt(tester, 390);
    final scaler = MediaQuery.textScalerOf(
      tester.element(find.byType(Scaffold)),
    );
    expect(scaler.scale(10), closeTo(12, 1e-9));
  });

  testWidgets('no layout errors with the largest allowed text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    for (final width in [320.0, 390.0, 840.0, 1280.0]) {
      await pumpAt(tester, width, height: tallPage);
      expect(tester.takeException(), isNull, reason: 'text x2 @ $width');
    }
  });

  testWidgets('section links appear from the expanded size up', (tester) async {
    await pumpAt(tester, 839);
    expect(find.byKey(const Key('nav')), findsNothing);
    await pumpAt(tester, 840);
    expect(find.byKey(const Key('nav')), findsOneWidget);
  });
}
