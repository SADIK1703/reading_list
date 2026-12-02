import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:showcase_web/content/models.dart';
import 'package:showcase_web/state/language.dart';
import 'package:showcase_web/state/theme_mode.dart';

ProviderContainer containerWith(Lang initial) {
  final container = ProviderContainer(
    overrides: [initialLanguageProvider.overrideWithValue(initial)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('language starts at the overridden initial value and can change', () {
    final c = containerWith(Lang.tr);
    expect(c.read(languageProvider), Lang.tr);
    c.read(languageProvider.notifier).select(Lang.en);
    expect(c.read(languageProvider), Lang.en);
  });

  test('theme mode follows the system until chosen', () {
    final c = containerWith(Lang.en);
    expect(c.read(appThemeModeProvider), ThemeMode.system);
    c.read(appThemeModeProvider.notifier).select(ThemeMode.dark);
    expect(c.read(appThemeModeProvider), ThemeMode.dark);
  });
}
