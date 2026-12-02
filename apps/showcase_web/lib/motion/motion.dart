import 'package:flutter/widgets.dart';

/// Shared timings. Pick a name instead of writing durations and curves inline;
/// every motion widget takes one as a parameter with its own default.
enum Motion {
  /// No animation (also what reduced-motion falls back to).
  instant(Duration.zero, Curves.linear),

  /// Small feedback: hover on controls.
  fast(Duration(milliseconds: 140), Curves.easeOut),

  /// Default for hover effects and state changes.
  normal(Duration(milliseconds: 220), Curves.easeOutCubic),

  /// Things appearing on screen.
  slow(Duration(milliseconds: 360), Curves.easeOutCubic),

  /// A highlight being drawn.
  draw(Duration(milliseconds: 700), Curves.easeOutCubic),

  /// Automatic scrolling across the page.
  page(Duration(milliseconds: 550), Curves.easeInOutCubic);

  const Motion(this.duration, this.curve);

  final Duration duration;
  final Curve curve;

  /// [duration], or zero when the user asked for reduced motion.
  Duration of(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
}
