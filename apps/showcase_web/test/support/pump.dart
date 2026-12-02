import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:showcase_web/app.dart';
import 'package:showcase_web/content/models.dart';
import 'package:showcase_web/state/language.dart';
import 'package:showcase_web/state/link_opener.dart';

class FakeLinkOpener implements LinkOpener {
  final opened = <String>[];

  @override
  Future<void> open(String url) async => opened.add(url);
}

/// Pumps the whole app at a viewport size, in English unless overridden.
Future<void> pumpAt(
  WidgetTester tester,
  double width, {
  double height = 900,
  LinkOpener? opener,
}) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = Size(width, height);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        initialLanguageProvider.overrideWithValue(Lang.en),
        if (opener != null) linkOpenerProvider.overrideWithValue(opener),
      ],
      child: const LandingApp(),
    ),
  );
  await tester.pumpAndSettle();
}

/// Tall enough that the lazily built page list builds every item.
const tallPage = 12000.0;

/// Tests render with a placeholder font unless the real ones are loaded;
/// layout checks only mean something with the real glyph widths.
Future<void> loadAppFonts() async {
  for (final (family, file) in [
    ('Geist', 'Geist.ttf'),
    ('GeistMono', 'GeistMono.ttf'),
  ]) {
    final bytes = await File('assets/fonts/$file').readAsBytes();
    final loader = FontLoader(family)
      ..addFont(Future.value(ByteData.view(bytes.buffer)));
    await loader.load();
  }
}
