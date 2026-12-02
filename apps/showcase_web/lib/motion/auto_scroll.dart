import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'motion.dart';

/// How an automatic scroll travels.
enum ScrollStyle {
  /// Animated with the chosen [Motion].
  smooth,

  /// Jumps straight there.
  instant,
}

/// Scrolls a positioned list to an item by index. Defaults suit "go to section".
class AutoScroll {
  /// Give this to the list's `itemScrollController`.
  final controller = ItemScrollController();

  /// Scrolls so item [index] sits [alignment] (0 = top, 1 = bottom) down the
  /// viewport. Jumps instead when [reduceMotion] is set or [style] is instant.
  Future<void> toIndex(
    int index, {
    ScrollStyle style = ScrollStyle.smooth,
    Motion speed = Motion.page,
    double alignment = 0.02,
    bool reduceMotion = false,
  }) async {
    if (!controller.isAttached) return;
    if (reduceMotion || style == ScrollStyle.instant) {
      controller.jumpTo(index: index, alignment: alignment);
      return;
    }
    await controller.scrollTo(
      index: index,
      alignment: alignment,
      duration: speed.duration,
      curve: speed.curve,
    );
  }
}
