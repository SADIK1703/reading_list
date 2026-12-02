import 'package:flutter/widgets.dart';

/// Scales a size smoothly with the viewport: [min] at width [from] and below,
/// [max] at width [to] and above, linear in between, then times [scale].
double fluidSize(
  BuildContext context,
  double min,
  double max, {
  double scale = 1,
  double from = 390,
  double to = 1600,
}) {
  final w = MediaQuery.sizeOf(context).width.clamp(from, to);
  return (min + (max - min) * (w - from) / (to - from)) * scale;
}
