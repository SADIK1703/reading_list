import 'dart:ui' show PlatformDispatcher;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../content/models.dart';

part 'language.g.dart';

/// Language the page starts in (the browser's). Override it in tests or when
/// the page is embedded somewhere that dictates the language.
@Riverpod(keepAlive: true)
Lang initialLanguage(Ref ref) =>
    PlatformDispatcher.instance.locale.languageCode == 'tr' ? Lang.tr : Lang.en;

@Riverpod(keepAlive: true)
class Language extends _$Language {
  @override
  Lang build() => ref.watch(initialLanguageProvider);

  void select(Lang lang) => state = lang;
}

extension LocalizedRef on WidgetRef {
  /// [text] in the current language; the widget rebuilds when it changes.
  String t(Localized text) => text.of(watch(languageProvider));
}
