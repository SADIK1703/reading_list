import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../content/content.dart';
import '../content/models.dart';
import '../motion/hover.dart';
import '../motion/motion.dart';
import '../sections/section.dart';
import '../state/language.dart';
import '../state/page_navigation.dart';
import '../state/theme_mode.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import 'pressable.dart';

const double _controlRadius = 4;

/// Sticky bar: monogram + name, section links (wide), language and theme.
class TopBar extends ConsumerWidget {
  const TopBar({required this.onSelect, super.key});

  final ValueChanged<Section> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final active = ref.watch(activeSectionProvider);
    final insets = BasePage.insetsOf(context);
    return Container(
      height: topBarHeight + insets.top,
      padding: EdgeInsets.only(top: insets.top),
      decoration: BoxDecoration(
        color: p.paper,
        border: Border(bottom: BorderSide(color: p.line)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: barMaxWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.responsive(gutters),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: p.ink,
                    borderRadius: BorderRadius.circular(_controlRadius),
                  ),
                  child: Text(
                    'SŞ',
                    style: display(15, color: p.paper, height: 1),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    Profile.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: sans(15, color: p.ink, wght: 650, height: 1.2),
                  ),
                ),
                if (context.isAtLeast(roomySize)) ...[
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

class _NavItem extends ConsumerWidget {
  const _NavItem({
    required this.section,
    required this.active,
    required this.onTap,
  });

  final Section section;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final title = ref.t(section.title);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Pressable(
        onTap: onTap,
        label: title,
        builder: (context, hovered) => HoverSurface(
          active: active || hovered,
          speed: Motion.fast,
          radius: _controlRadius,
          builder: (context, t) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Text(
              title,
              style: sans(
                15,
                color: Color.lerp(p.ink, p.onMark, t)!,
                wght: 600,
                height: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LangSwitch extends ConsumerWidget {
  const _LangSwitch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final current = ref.watch(languageProvider);
    return Semantics(
      label: ref.t(Ui.switchLang),
      container: true,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_controlRadius),
          border: Border.all(color: p.line),
        ),
        child: Row(
          children: [
            for (final lang in Lang.values)
              Pressable(
                onTap: () => ref.read(languageProvider.notifier).select(lang),
                label: lang.name.toUpperCase(),
                builder: (context, hovered) {
                  final on = current == lang;
                  return HoverSurface(
                    active: hovered && !on,
                    speed: Motion.fast,
                    base: on ? p.ink : p.paper,
                    builder: (context, t) => SizedBox(
                      width: 38,
                      height: 30,
                      child: Center(
                        child: Text(
                          lang.name.toUpperCase(),
                          style: mono(
                            12.5,
                            color: on
                                ? p.paper
                                : Color.lerp(p.ink, p.onMark, t)!,
                            wght: 700,
                            height: 1,
                          ),
                        ),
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

class _ThemeSwitch extends ConsumerWidget {
  const _ThemeSwitch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Pressable(
      label: ref.t(Ui.toggleTheme),
      onTap: () => ref
          .read(appThemeModeProvider.notifier)
          .select(dark ? ThemeMode.light : ThemeMode.dark),
      builder: (context, hovered) => Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_controlRadius),
          border: Border.all(color: p.line),
        ),
        child: HoverSurface(
          active: hovered,
          speed: Motion.fast,
          base: p.paper,
          builder: (context, t) => SizedBox(
            width: 32,
            height: 32,
            child: Center(
              child: CustomPaint(
                size: const Size.square(16),
                painter: _HalfMoon(Color.lerp(p.ink, p.onMark, t)!),
              ),
            ),
          ),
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
