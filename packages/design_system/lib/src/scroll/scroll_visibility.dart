import 'dart:async';

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/widgets.dart';

/// When a [ScrollVisibilityController] hides what it controls.
enum ScrollHide {
  /// Hidden while the page moves, shown again once it has been still for
  /// [ScrollVisibilityController.idleDelay]. (Default.)
  whileScrolling,

  /// Hidden when scrolling down, shown as soon as scrolling goes up (or the
  /// page is at the top).
  onScrollDown,
}

/// Turns scroll notifications into a visible/hidden flag for bars that should
/// get out of the way. Listen to it (it is a `ValueListenable<bool>`) and feed
/// it from a `NotificationListener<ScrollNotification>` via [handle].
class ScrollVisibilityController extends ChangeNotifier
    implements ValueListenable<bool> {
  ScrollVisibilityController({
    this.mode = ScrollHide.whileScrolling,
    this.idleDelay = const Duration(milliseconds: 350),
    this.threshold = 2,
  });

  final ScrollHide mode;

  /// How long the page must be still before [ScrollHide.whileScrolling] shows again.
  final Duration idleDelay;

  /// Smallest movement (pixels per notification) that counts as scrolling.
  final double threshold;

  bool _visible = true;
  Timer? _idle;

  @override
  bool get value => _visible;

  void _set(bool visible) {
    if (_visible == visible) return;
    _visible = visible;
    notifyListeners();
  }

  void show() {
    _idle?.cancel();
    _set(true);
  }

  /// Pass to `NotificationListener.onNotification`; never consumes the notification.
  bool handle(ScrollNotification notification) {
    if (notification.depth != 0 || notification.metrics.axis != Axis.vertical) {
      return false;
    }
    if (notification is! ScrollUpdateNotification) return false;
    final delta = notification.scrollDelta ?? 0;
    if (delta.abs() < threshold) return false;
    switch (mode) {
      case ScrollHide.whileScrolling:
        _set(false);
        _idle?.cancel();
        _idle = Timer(idleDelay, () => _set(true));
      case ScrollHide.onScrollDown:
        _set(delta < 0 || notification.metrics.pixels <= 0);
    }
    return false;
  }

  @override
  void dispose() {
    _idle?.cancel();
    super.dispose();
  }
}

/// Which edge a bar is attached to.
enum BarEdge { top, bottom }

/// Slides and fades [child] off its [edge] while [controller] says hidden, and
/// stops it from taking taps or being read out meanwhile.
class HideOnScroll extends StatelessWidget {
  const HideOnScroll({
    required this.controller,
    required this.child,
    this.edge = BarEdge.bottom,
    this.duration = const Duration(milliseconds: 220),
    this.curve = Curves.easeOutCubic,
    super.key,
  });

  final ValueListenable<bool> controller;
  final Widget child;
  final BarEdge edge;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final time = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : duration;
    final away = Offset(0, edge == BarEdge.bottom ? 1 : -1);
    return ValueListenableBuilder<bool>(
      valueListenable: controller,
      child: child,
      builder: (context, visible, child) => ExcludeSemantics(
        excluding: !visible,
        child: IgnorePointer(
          ignoring: !visible,
          child: AnimatedSlide(
            offset: visible ? Offset.zero : away,
            duration: time,
            curve: curve,
            child: AnimatedOpacity(
              opacity: visible ? 1 : 0,
              duration: time,
              curve: curve,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
