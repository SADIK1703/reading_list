import 'package:material_ui/material_ui.dart';

import '../theme/landing_theme.dart';
import '../theme/typography.dart';
import 'pressable.dart';

/// Surface that takes its border, radius and hard shadow from the design.
class Panel extends StatelessWidget {
  const Panel({
    required this.child,
    this.color,
    this.shadow,
    this.padding = const EdgeInsets.all(24),
    this.offset = Offset.zero,
    super.key,
  });

  final Widget child;
  final Color? color;

  /// Shadow offset when the design uses hard shadows; null = the design's own.
  final double? shadow;
  final EdgeInsets padding;

  /// Extra translation, used for hover lift.
  final Offset offset;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final look = context.look;
    final hard = look.shadow > 0 ? (shadow ?? look.shadow) : 0.0;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOut,
      transform: Matrix4.translationValues(offset.dx, offset.dy, 0),
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? p.surface,
        borderRadius: BorderRadius.circular(look.radius),
        border: look.borderWidth > 0
            ? Border.all(color: p.line, width: look.borderWidth)
            : null,
        boxShadow: hard > 0
            ? [BoxShadow(color: p.shadow, offset: Offset(hard, hard))]
            : null,
      ),
      child: child,
    );
  }
}

/// Button: presses into its shadow (hard-shadow designs) or lights up.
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
    final look = context.look;
    return Pressable(
      isLink: true,
      onTap: onTap,
      builder: (context, hovered) {
        final hard = look.shadow > 0;
        final lift = hovered && hard ? 3.0 : 0.0;
        final lit = hovered && !hard;
        final bg = lit ? p.mark : (filled ? p.accent : p.surface);
        final fg = lit ? p.onMark : (filled ? p.onAccent : p.ink);
        return Panel(
          shadow: 5 - lift,
          offset: Offset(lift, lift),
          color: bg,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          child: Text(
            label,
            style: sans(15.5, color: fg, wght: 650, height: 1.2),
          ),
        );
      },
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
    super.key,
  });

  final String label;
  final bool highlight;
  final double size;

  /// Border and text colour; defaults to ink.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final look = context.look;
    final fg = color ?? p.ink;
    final bordered = look.tagBorder > 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: highlight
            ? p.mark
            : bordered
            ? Colors.transparent
            // On a coloured card the tag is a tint of its own text colour.
            : (color?.withValues(alpha: 0.2) ?? p.surface),
        borderRadius: BorderRadius.circular(look.controlRadius),
        border: bordered
            ? Border.all(color: highlight ? p.line : fg, width: look.tagBorder)
            : null,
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
