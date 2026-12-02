import 'package:material_ui/material_ui.dart';

import '../app_state.dart';
import '../content/content.dart';
import '../content/models.dart';
import '../sections/section.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import 'pressable.dart';

/// Sticky bar: monogram + name, section links (wide), language and theme.
class TopBar extends StatelessWidget {
  const TopBar({required this.active, required this.onSelect, super.key});

  final Section? active;
  final ValueChanged<Section> onSelect;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final look = context.look;
    final showNav = hasRoom(context);
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: p.paper,
        border: look.rule > 0
            ? Border(
                bottom: BorderSide(color: p.line, width: look.rule),
              )
            : null,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: look.bar),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: gutter(context)),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: p.ink,
                    borderRadius: BorderRadius.circular(
                      look.controlRadius.clamp(0, 17),
                    ),
                  ),
                  child: Text(
                    'SŞ',
                    style: display(15, color: p.paper, height: 1),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  Profile.name,
                  style: sans(15, color: p.ink, wght: 650, height: 1.2),
                ),
                const Spacer(),
                if (showNav) ...[
                  Row(
                    key: const Key('nav'),
                    children: [
                      for (final s in Section.values)
                        _NavItem(
                          section: s,
                          active: active == s,
                          onTap: () => onSelect(s),
                        ),
                    ],
                  ),
                  const SizedBox(width: 28),
                ],
                const _LangSwitch(),
                const SizedBox(width: 12),
                const _ThemeSwitch(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.section,
    required this.active,
    required this.onTap,
  });

  final Section section;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Pressable(
      onTap: onTap,
      label: context.t(section.title),
      builder: (context, hovered) {
        final lit = active || hovered;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            // Same colour at alpha 0 so the hover fade never dips through black.
            color: lit ? p.mark : p.mark.withValues(alpha: 0),
            borderRadius: BorderRadius.circular(
              context.look.controlRadius.clamp(0, 18),
            ),
          ),
          child: Text(
            context.t(section.title),
            style: sans(
              15,
              color: lit ? p.onMark : p.ink,
              wght: 600,
              height: 1.2,
            ),
          ),
        );
      },
    );
  }
}

class _LangSwitch extends StatelessWidget {
  const _LangSwitch();

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final look = context.look;
    final state = AppScope.of(context);
    return Semantics(
      label: context.t(Ui.switchLang),
      container: true,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(look.controlRadius.clamp(0, 16)),
          border: Border.all(
            color: p.line,
            width: look.borderWidth.clamp(1, 2),
          ),
        ),
        child: Row(
          children: [
            for (final lang in Lang.values)
              Pressable(
                onTap: () => state.setLang(lang),
                label: lang.name.toUpperCase(),
                builder: (context, hovered) {
                  final on = state.lang == lang;
                  return Container(
                    width: 38,
                    height: 30,
                    alignment: Alignment.center,
                    color: on ? p.ink : (hovered ? p.mark : p.paper),
                    child: Text(
                      lang.name.toUpperCase(),
                      style: mono(
                        12.5,
                        color: on ? p.paper : (hovered ? p.onMark : p.ink),
                        wght: 700,
                        height: 1,
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _ThemeSwitch extends StatelessWidget {
  const _ThemeSwitch();

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final look = context.look;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Pressable(
      label: context.t(Ui.toggleTheme),
      onTap: () =>
          AppScope.of(context).setMode(dark ? ThemeMode.light : ThemeMode.dark),
      builder: (context, hovered) => Container(
        width: 34,
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: hovered ? p.mark : p.paper,
          borderRadius: BorderRadius.circular(look.controlRadius.clamp(0, 17)),
          border: Border.all(
            color: p.line,
            width: look.borderWidth.clamp(1, 2),
          ),
        ),
        child: CustomPaint(
          size: const Size.square(16),
          painter: _HalfMoon(hovered ? p.onMark : p.ink),
        ),
      ),
    );
  }
}

/// Circle with its left half filled, the usual "contrast" glyph.
class _HalfMoon extends CustomPainter {
  const _HalfMoon(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 - 1;
    canvas
      ..drawCircle(
        c,
        r,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8,
      )
      ..drawArc(
        Rect.fromCircle(center: c, radius: r),
        1.5708,
        3.1416,
        true,
        Paint()..color = color,
      );
  }

  @override
  bool shouldRepaint(_HalfMoon old) => old.color != color;
}
