import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:showcase_web/content/content.dart';
import 'package:showcase_web/content/models.dart';
import 'package:showcase_web/sections/section.dart';
import 'package:showcase_web/landing_page.dart';
import 'package:showcase_web/state/page_navigation.dart';

import 'support/pump.dart';

void main() {
  setUpAll(loadAppFonts);

  testWidgets('renders every section in the overridden language', (
    tester,
  ) async {
    await pumpAt(tester, 1280, height: tallPage);
    expect(find.textContaining('Sadık'), findsWidgets);
    for (final s in ['About', 'Skills', 'Experience', 'Projects']) {
      expect(find.text(s), findsWidgets, reason: s);
    }
    expect(find.text('Voco Teknoloji A.Ş.'), findsOneWidget);
    expect(find.text('Reading List'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('language switch swaps the copy', (tester) async {
    await pumpAt(tester, 1280);
    await tester.tap(find.text('TR'));
    await tester.pumpAndSettle();
    expect(find.text('Hakkımda'), findsWidgets);
    expect(find.text('About'), findsNothing);
  });

  testWidgets('theme switch flips brightness', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpAt(tester, 1280);
    final before = Theme.of(tester.element(find.byType(Scaffold))).brightness;
    await tester.tap(find.bySemanticsLabel('Toggle theme'));
    await tester.pumpAndSettle();
    final after = Theme.of(tester.element(find.byType(Scaffold))).brightness;
    expect(after, isNot(before));
    semantics.dispose();
  });

  testWidgets('section nav only when there is room', (tester) async {
    await pumpAt(tester, 1280);
    expect(find.byKey(const Key('nav')), findsOneWidget);
    await pumpAt(tester, 390);
    expect(find.byKey(const Key('nav')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('no layout errors in either language at either width', (
    tester,
  ) async {
    for (final width in [1280.0, 390.0]) {
      await pumpAt(tester, width, height: tallPage);
      for (final label in ['TR', 'EN']) {
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$label @ $width');
      }
    }
  });

  testWidgets('links go through the overridden LinkOpener', (tester) async {
    final opener = FakeLinkOpener();
    await pumpAt(tester, 1280, opener: opener);
    await tester.tap(find.text('GitHub').first);
    await tester.pump();
    expect(opener.opened, [Profile.github]);
  });

  testWidgets('Reading List links to its source code', (tester) async {
    final opener = FakeLinkOpener();
    await pumpAt(tester, 1280, height: tallPage, opener: opener);
    await tester.tap(find.text('Source code'));
    await tester.pump();
    expect(opener.opened, ['https://github.com/SADIK1703/reading_list']);
  });

  testWidgets('scrolling updates the active section', (tester) async {
    await pumpAt(tester, 1280);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(LandingPage)),
    );
    expect(container.read(activeSectionProvider), isNull);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -2400));
    await tester.pumpAndSettle();
    expect(container.read(activeSectionProvider), isNotNull);
    expect(container.read(activeSectionProvider), isA<Section>());
  });

  testWidgets('nav links scroll to their section by index', (tester) async {
    await pumpAt(tester, 1280);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(LandingPage)),
    );
    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('nav')),
        matching: find.text('Experience'),
      ),
    );
    await tester.pumpAndSettle();
    expect(container.read(activeSectionProvider), Section.experience);
  });

  test('content is complete in both languages and links are safe', () {
    final all = <Localized>[
      ...aboutParagraphs,
      for (final g in skillGroups) g.title,
      for (final e in experiences) ...[
        e.role,
        e.period,
        e.place,
        e.summary,
        ...e.bullets,
      ],
      for (final p in projects) p.description,
    ];
    for (final l in all) {
      expect(l.tr.trim(), isNotEmpty);
      expect(l.en.trim(), isNotEmpty);
    }
    final urls = [
      Profile.github,
      Profile.linkedin,
      for (final p in projects)
        for (final l in p.links) l.url,
    ];
    for (final u in urls) {
      expect(Uri.parse(u).scheme, 'https', reason: u);
    }
  });
}
