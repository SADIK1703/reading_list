import 'package:material_ui/material_ui.dart';

import '../theme/landing_theme.dart';
import 'motion.dart';

/// What a hover does to the surface behind its content.
enum HoverEffect {
  /// The fill fades in.
  fade,

  /// The fill sweeps in from the left.
  wipe,

  /// The content rises a little.
  lift,
}

/// Animates a hover/active state into progress `t` (0..1) and paints the
/// [effect] behind (or around) what [builder] returns. Feed it the hover flag
/// from a `Pressable`; use `t` to blend text colours with the fill.
class HoverSurface extends StatelessWidget {
  const HoverSurface({
    required this.active,
    required this.builder,
    this.effect = HoverEffect.fade,
    this.speed = Motion.normal,
    this.curve,
    this.fill,
    this.base,
    this.radius = 0,
    this.liftBy = 2,
    super.key,
  });

  final bool active;
  final Widget Function(BuildContext context, double t) builder;
  final HoverEffect effect;
  final Motion speed;

  /// Overrides the curve of [speed].
  final Curve? curve;

  /// Colour that appears on hover; defaults to the highlighter colour.
  final Color? fill;

  /// Colour under the fill when idle; transparent by default.
  final Color? base;
  final double radius;

  /// Distance for [HoverEffect.lift].
  final double liftBy;

  @override
  Widget build(BuildContext context) {
    final fillColor = fill ?? context.pal.mark;
    final idle = base ?? fillColor.withValues(alpha: 0);
    final still = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: active ? 1 : 0),
      duration: still ? Duration.zero : speed.duration,
      curve: curve ?? speed.curve,
      builder: (context, t, _) {
        final content = builder(context, t);
        final shape = BorderRadius.circular(radius);
        switch (effect) {
          case HoverEffect.fade:
            return DecoratedBox(
              decoration: BoxDecoration(
                color: Color.lerp(idle, fillColor, t),
                borderRadius: shape,
              ),
              child: content,
            );
          case HoverEffect.wipe:
            return DecoratedBox(
              decoration: BoxDecoration(color: base, borderRadius: shape),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: t,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: fillColor,
                            borderRadius: shape,
                          ),
                        ),
                      ),
                    ),
                  ),
                  content,
                ],
              ),
            );
          case HoverEffect.lift:
            return Transform.translate(
              offset: Offset(0, -liftBy * t),
              child: DecoratedBox(
                decoration: BoxDecoration(color: base, borderRadius: shape),
                child: content,
              ),
            );
        }
      },
    );
  }
}
