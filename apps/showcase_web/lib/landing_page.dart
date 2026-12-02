import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'sections/about.dart';
import 'sections/experience.dart';
import 'sections/footer.dart';
import 'sections/hero.dart';
import 'sections/projects.dart';
import 'sections/section.dart';
import 'sections/skills.dart';
import 'state/page_navigation.dart';
import 'theme/landing_theme.dart';
import 'theme/layout.dart';
import 'widgets/bottom_tab_bar.dart';
import 'widgets/top_bar.dart';

class LandingPage extends ConsumerWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final insets = BasePage.insetsOf(context);
    final phone = usesBottomBar(context);

    // Every item is centred in the reading column.
    Widget column(Widget child) => Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: contentMaxWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.responsive(gutters),
          ),
          child: child,
        ),
      ),
    );

    final items = <Widget>[
      column(const HeroSection()),
      column(SectionBlock(section: Section.about, child: const About())),
      column(SectionBlock(section: Section.skills, child: const Skills())),
      column(
        SectionBlock(section: Section.experience, child: const Experiences()),
      ),
      column(SectionBlock(section: Section.projects, child: const Projects())),
      column(const Footer()),
      // Room below the footer for the bottom bar and the device inset.
      SizedBox(height: insets.bottom + (phone ? bottomBarSpace : 0)),
    ];

    return Scaffold(
      backgroundColor: p.paper,
      body: Stack(
        children: [
          // The list starts below the top bar, so "scroll to item" lands right under it.
          Positioned.fill(
            top: topBarHeight + insets.top,
            child: NotificationListener<ScrollNotification>(
              onNotification: ref.read(pageScrollVisibilityProvider).handle,
              child: SelectionArea(
                child: ScrollablePositionedList.builder(
                  itemCount: items.length,
                  itemBuilder: (context, i) => items[i],
                  itemScrollController: ref
                      .watch(autoScrollProvider)
                      .controller,
                  itemPositionsListener: ref.watch(pagePositionsProvider),
                ),
              ),
            ),
          ),
          if (phone) const BottomTabBar(),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: TopBar(onSelect: (s) => ref.goTo(context, s)),
          ),
        ],
      ),
    );
  }
}
