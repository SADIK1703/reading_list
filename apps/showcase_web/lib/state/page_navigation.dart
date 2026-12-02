import 'dart:async';

import 'package:flutter/widgets.dart' show BuildContext, MediaQuery;
import 'package:flutter_riverpod/flutter_riverpod.dart' show WidgetRef;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'package:design_system/design_system.dart'
    show ScrollVisibilityController;

import '../motion/auto_scroll.dart';
import '../sections/section.dart';

part 'page_navigation.g.dart';

/// The page is a list: item 0 is the hero, then one item per [Section], then the footer.
int itemIndexOf(Section section) => section.index + 1;

/// Scrolls the page to an item by index.
@Riverpod(keepAlive: true)
AutoScroll autoScroll(Ref ref) => AutoScroll();

/// Which items are on screen and how far from the top.
@Riverpod(keepAlive: true)
ItemPositionsListener pagePositions(Ref ref) => ItemPositionsListener.create();

/// Whether the bottom bar is out of the way: it hides while the page scrolls.
@Riverpod(keepAlive: true)
ScrollVisibilityController pageScrollVisibility(Ref ref) {
  final controller = ScrollVisibilityController();
  ref.onDispose(controller.dispose);
  return controller;
}

/// The section currently under the top bar (null above the first one).
@Riverpod(keepAlive: true)
class ActiveSection extends _$ActiveSection {
  @override
  Section? build() {
    final positions = ref.watch(pagePositionsProvider).itemPositions;
    void sync() => state = _sectionAt(positions.value);
    positions.addListener(sync);
    ref.onDispose(() => positions.removeListener(sync));
    return _sectionAt(positions.value);
  }

  /// The last section whose top edge has passed the upper third of the viewport.
  static Section? _sectionAt(Iterable<ItemPosition> visible) {
    Section? active;
    var best = -1;
    for (final item in visible) {
      final i = item.index - 1;
      if (i >= 0 &&
          i < Section.values.length &&
          item.itemLeadingEdge <= 0.35 &&
          i > best) {
        best = i;
        active = Section.values[i];
      }
    }
    return active;
  }
}

extension PageNavigationRef on WidgetRef {
  /// Scrolls the page to [section].
  void goTo(BuildContext context, Section section) => unawaited(
    read(autoScrollProvider).toIndex(
      itemIndexOf(section),
      reduceMotion: MediaQuery.disableAnimationsOf(context),
    ),
  );
}
