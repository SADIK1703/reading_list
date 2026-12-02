import 'package:material_ui/material_ui.dart';

import '../motion/hover.dart';
import '../theme/landing_theme.dart';
import '../theme/typography.dart';
import 'pressable.dart';

/// Flat surface with optional rounded corners.
class Panel extends StatelessWidget {
  const Panel({
    required this.child,
    this.color,
    this.radius = 0,
    this.padding = const EdgeInsets.all(24),
    super.key,
  });

  final Widget child;
  final Color? color;
  final double radius;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? context.pal.surface,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}

/// Button that lights up with the highlighter colour on hover.
class ActionButton extends StatelessWidget {
  const ActionButton({
    required this.label,
    required this.onTap,
    this.filled = false,
    super.key,
  });

  final String label;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Pressable(
      isLink: true,
      onTap: onTap,
      builder: (context, hovered) => HoverSurface(
        active: hovered,
        base: filled ? p.accent : p.surface,
        radius: 4,
        builder: (context, t) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          child: Text(
            label,
            style: sans(
              15.5,
              color: Color.lerp(filled ? p.onAccent : p.ink, p.onMark, t)!,
              wght: 650,
              height: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}

/// Small label (technologies, dates).
class Tag extends StatelessWidget {
  const Tag(
    this.label, {
    this.highlight = false,
    this.size = 12.5,
    this.color,
    this.pill = false,
    super.key,
  });

  final String label;
  final bool highlight;
  final double size;

  /// Text colour; defaults to ink. On a coloured card the tag background is a
  /// tint of this colour.
  final Color? color;

  /// Fully rounded instead of slightly rounded.
  final bool pill;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final fg = color ?? p.ink;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: highlight
            ? p.mark
            : (color?.withValues(alpha: 0.2) ?? p.surface),
        borderRadius: BorderRadius.circular(pill ? 999 : 4),
      ),
      child: Text(
        label,
        style: mono(
          size,
          color: highlight ? p.onMark : fg,
          wght: highlight ? 650 : 450,
          height: 1.3,
        ),
      ),
    );
  }
}
