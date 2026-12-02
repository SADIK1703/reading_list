import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:showcase_web/landing_page.dart';
import 'package:showcase_web/sections/section.dart';
import 'package:showcase_web/state/page_navigation.dart';
import 'package:showcase_web/theme/layout.dart';
import 'package:showcase_web/widgets/bottom_tab_bar.dart';
import 'package:showcase_web/widgets/top_bar.dart';

import 'support/pump.dart';

ProviderContainer containerOf(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(LandingPage)));

Finder inBar(String text) =>
    find.descendant(of: find.byType(BottomTabBar), matching: find.text(text));

void main() {
  setUpAll(loadAppFonts);

  testWidgets('phones get a bottom tab bar; a tap scrolls to the section', (
    tester,
  ) async {
    await pumpAt(tester, 390);
    expect(inBar('Projects'), findsOneWidget);
    await tester.tap(inBar('Projects'));
    await tester.pumpAndSettle();
    expect(containerOf(tester).read(activeSectionProvider), Section.projects);
  });

  testWidgets('the bar slides away while the page scrolls and returns', (
    tester,
  ) async {
    await pumpAt(tester, 390);
    final visibility = containerOf(tester).read(pageScrollVisibilityProvider);
    final restY = tester.getTopLeft(find.byType(BottomTabBar)).dy;
    expect(visibility.value, isTrue);
    await tester.drag(find.byType(LandingPage), const Offset(0, -300));
    await tester.pump();
    expect(visibility.value, isFalse);
    await tester.pump(const Duration(milliseconds: 250));
    expect(
      tester.getTopLeft(inBar('Projects')).dy,
      greaterThan(restY + bottomBarHeight),
    );
    await tester.pumpAndSettle();
    expect(visibility.value, isTrue);
  });

  testWidgets('no bottom bar from the expanded size up', (tester) async {
    await pumpAt(tester, 1280);
    expect(find.byType(BottomTabBar), findsNothing);
  });

  testWidgets('lays out cleanly on a small phone', (tester) async {
    await pumpAt(tester, 320, height: 568);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the top bar grows by the (half-ignored) device inset', (
    tester,
  ) async {
    tester.view
      ..padding = const FakeViewPadding(top: 47, bottom: 34)
      ..viewPadding = const FakeViewPadding(top: 47, bottom: 34);
    addTearDown(tester.view.resetPadding);
    addTearDown(tester.view.resetViewPadding);
    await pumpAt(tester, 390);
    expect(tester.getSize(find.byType(TopBar)).height, topBarHeight + 23.5);
  });

  testWidgets('the bottom bar grows by the (half-ignored) device inset', (
    tester,
  ) async {
    tester.view
      ..padding = const FakeViewPadding(top: 47, bottom: 34)
      ..viewPadding = const FakeViewPadding(top: 47, bottom: 34);
    addTearDown(tester.view.resetPadding);
    addTearDown(tester.view.resetViewPadding);
    await pumpAt(tester, 390);
    final bar = tester.getRect(find.byType(BackdropFilter));
    expect(bar.height, bottomBarHeight);
    // Floats above the screen edge by the gap plus half the device inset.
    expect(900 - bar.bottom, bottomBarGap + 17);
  });
}
