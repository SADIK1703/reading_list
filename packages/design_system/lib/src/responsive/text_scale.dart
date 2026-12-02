import 'package:flutter/widgets.dart';

/// Limits for the user's text-size setting.
@immutable
class TextScaleLimits {
  const TextScaleLimits({this.min = 0.8, this.max = 1.2});

  /// 80%..120%.
  static const standard = TextScaleLimits();

  final double min;
  final double max;
}

/// Keeps the text scale of everything below within [limits], whatever the
/// device setting is. Put it once, high in the tree (e.g. `MaterialApp.builder`).
class ClampedTextScale extends StatelessWidget {
  const ClampedTextScale({
    required this.child,
    this.limits = TextScaleLimits.standard,
    super.key,
  });

  final Widget child;
  final TextScaleLimits limits;

  @override
  Widget build(BuildContext context) => MediaQuery.withClampedTextScaling(
    minScaleFactor: limits.min,
    maxScaleFactor: limits.max,
    child: child,
  );
}
