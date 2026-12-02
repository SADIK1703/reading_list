import 'dart:ui' show ImageFilter;

import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../motion/motion.dart';
import '../sections/section.dart';
import '../state/language.dart';
import '../state/page_navigation.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import 'pressable.dart';

const double bottomBarHeight = 56;

/// Gap between the floating bar and the screen edges.
const double bottomBarGap = 14;

const double _barRadius = 22;

/// Total space the bar takes at the bottom, device inset excluded.
const double bottomBarSpace = bottomBarHeight + bottomBarGap;

/// True where the top-bar links do not fit and the bottom tab bar is used.
bool usesBottomBar(BuildContext context) => !context.isAtLeast(roomySize);

/// Section tabs in a floating glass pill for phone-sized screens. It slides
/// away while the page scrolls and comes back when it stops.
class BottomTabBar extends ConsumerWidget {
  const BottomTabBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final inset = BasePage.insetsOf(context).bottom;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: HideOnScroll(
        controller: ref.watch(pageScrollVisibilityProvider),
        duration: Motion.normal.duration,
        curve: Motion.normal.curve,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            bottomBarGap + 2,
            0,
            bottomBarGap + 2,
            bottomBarGap + inset,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(_barRadius),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: dark ? 0.30 : 0.07),
                      blurRadius: 30,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(_barRadius),
                  // Glass: what scrolls behind the bar is blurred, then tinted.
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                    child: Container(
                      height: bottomBarHeight,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: p.paper.withValues(alpha: dark ? 0.55 : 0.62),
                        borderRadius: BorderRadius.circular(_barRadius),
                        border: Border.all(
                          color: Colors.white.withValues(
                            alpha: dark ? 0.12 : 0.7,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          for (final s in Section.values)
                            Expanded(
                              child: _Tab(
                                section: s,
                                onTap: () => ref.goTo(context, s),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Tab extends ConsumerWidget {
  const _Tab({required this.section, required this.onTap});

  final Section section;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final active = ref.watch(activeSectionProvider) == section;
    final title = ref.t(section.title);
    return Pressable(
      onTap: onTap,
      label: title,
      builder: (context, hovered) => AnimatedContainer(
        duration: Motion.fast.of(context),
        curve: Motion.fast.curve,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: p.accent.withValues(alpha: active ? 0.16 : 0),
          borderRadius: BorderRadius.circular(_barRadius - 6),
        ),
        child: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: sans(
            13,
            color: active || hovered ? p.ink : p.muted,
            wght: active ? 700 : 500,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}
