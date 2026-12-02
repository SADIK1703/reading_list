// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_navigation.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Scrolls the page to an item by index.

@ProviderFor(autoScroll)
final autoScrollProvider = AutoScrollProvider._();

/// Scrolls the page to an item by index.

final class AutoScrollProvider
    extends $FunctionalProvider<AutoScroll, AutoScroll, AutoScroll>
    with $Provider<AutoScroll> {
  /// Scrolls the page to an item by index.
  AutoScrollProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'autoScrollProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$autoScrollHash();

  @$internal
  @override
  $ProviderElement<AutoScroll> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AutoScroll create(Ref ref) {
    return autoScroll(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AutoScroll value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AutoScroll>(value),
    );
  }
}

String _$autoScrollHash() => r'7a00c15b8cc00c331cee066009a7136c19013713';

/// Which items are on screen and how far from the top.

@ProviderFor(pagePositions)
final pagePositionsProvider = PagePositionsProvider._();

/// Which items are on screen and how far from the top.

final class PagePositionsProvider
    extends
        $FunctionalProvider<
          ItemPositionsListener,
          ItemPositionsListener,
          ItemPositionsListener
        >
    with $Provider<ItemPositionsListener> {
  /// Which items are on screen and how far from the top.
  PagePositionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pagePositionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pagePositionsHash();

  @$internal
  @override
  $ProviderElement<ItemPositionsListener> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ItemPositionsListener create(Ref ref) {
    return pagePositions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ItemPositionsListener value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ItemPositionsListener>(value),
    );
  }
}

String _$pagePositionsHash() => r'b463475d0a3759986b64d1f3f4cd62488c768ea2';

/// Whether the bottom bar is out of the way: it hides while the page scrolls.

@ProviderFor(pageScrollVisibility)
final pageScrollVisibilityProvider = PageScrollVisibilityProvider._();

/// Whether the bottom bar is out of the way: it hides while the page scrolls.

final class PageScrollVisibilityProvider
    extends
        $FunctionalProvider<
          ScrollVisibilityController,
          ScrollVisibilityController,
          ScrollVisibilityController
        >
    with $Provider<ScrollVisibilityController> {
  /// Whether the bottom bar is out of the way: it hides while the page scrolls.
  PageScrollVisibilityProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pageScrollVisibilityProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pageScrollVisibilityHash();

  @$internal
  @override
  $ProviderElement<ScrollVisibilityController> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ScrollVisibilityController create(Ref ref) {
    return pageScrollVisibility(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScrollVisibilityController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScrollVisibilityController>(value),
    );
  }
}

String _$pageScrollVisibilityHash() =>
    r'54c6b43e96966d558efd1f6b3131ce83a220b702';

/// The section currently under the top bar (null above the first one).

@ProviderFor(ActiveSection)
final activeSectionProvider = ActiveSectionProvider._();

/// The section currently under the top bar (null above the first one).
final class ActiveSectionProvider
    extends $NotifierProvider<ActiveSection, Section?> {
  /// The section currently under the top bar (null above the first one).
  ActiveSectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeSectionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeSectionHash();

  @$internal
  @override
  ActiveSection create() => ActiveSection();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Section? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Section?>(value),
    );
  }
}

String _$activeSectionHash() => r'ab9ca60b9e752d5a79c79a8be3fff4fd10bfe220';

/// The section currently under the top bar (null above the first one).

abstract class _$ActiveSection extends $Notifier<Section?> {
  Section? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Section?, Section?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Section?, Section?>,
              Section?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
