// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'language.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Language the page starts in (the browser's). Override it in tests or when
/// the page is embedded somewhere that dictates the language.

@ProviderFor(initialLanguage)
final initialLanguageProvider = InitialLanguageProvider._();

/// Language the page starts in (the browser's). Override it in tests or when
/// the page is embedded somewhere that dictates the language.

final class InitialLanguageProvider
    extends $FunctionalProvider<Lang, Lang, Lang>
    with $Provider<Lang> {
  /// Language the page starts in (the browser's). Override it in tests or when
  /// the page is embedded somewhere that dictates the language.
  InitialLanguageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialLanguageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialLanguageHash();

  @$internal
  @override
  $ProviderElement<Lang> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Lang create(Ref ref) {
    return initialLanguage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Lang value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Lang>(value),
    );
  }
}

String _$initialLanguageHash() => r'2a62757b1fb95a7aeecdef45cdd18e936bde6f05';

@ProviderFor(Language)
final languageProvider = LanguageProvider._();

final class LanguageProvider extends $NotifierProvider<Language, Lang> {
  LanguageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'languageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$languageHash();

  @$internal
  @override
  Language create() => Language();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Lang value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Lang>(value),
    );
  }
}

String _$languageHash() => r'013b33818ac461c3292cb501cc8ddaac6ddf65a1';

abstract class _$Language extends $Notifier<Lang> {
  Lang build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Lang, Lang>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Lang, Lang>,
              Lang,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
