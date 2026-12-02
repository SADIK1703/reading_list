import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:design_lab/app.dart';
import 'package:design_lab/content/content.dart';
import 'package:design_lab/content/models.dart';
import 'package:design_lab/theme/landing_theme.dart';

Future<void> pumpAt(WidgetTester tester, double width) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = Size(width, 1600);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const LandingApp());
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('renders every section in English by default', (tester) async {
    await pumpAt(tester, 1280);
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

  testWidgets('section nav only on wide layouts', (tester) async {
    await pumpAt(tester, 1280);
    expect(find.byKey(const Key('nav')), findsOneWidget);
    await pumpAt(tester, 390);
    expect(find.byKey(const Key('nav')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('every design renders without layout errors', (tester) async {
    for (final width in [1280.0, 390.0]) {
      await pumpAt(tester, width);
      for (final d in Design.values) {
        await tester.tap(find.text(d.label));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '${d.label} @ $width');
      }
    }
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
