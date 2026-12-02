import 'package:material_ui/material_ui.dart';

import 'app_state.dart';
import 'sections/about.dart';
import 'sections/experience.dart';
import 'sections/footer.dart';
import 'sections/hero.dart';
import 'sections/projects.dart';
import 'sections/section.dart';
import 'sections/skills.dart';
import 'theme/landing_theme.dart';
import 'theme/layout.dart';
import 'widgets/design_switcher.dart';
import 'widgets/top_bar.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final _scroll = ScrollController();
  final _keys = {for (final s in Section.values) s: GlobalKey()};
  Section? _active;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    // A section is "current" once its header passes the upper third.
    final line = MediaQuery.sizeOf(context).height * 0.35;
    Section? active;
    for (final s in Section.values) {
      final box = _keys[s]!.currentContext?.findRenderObject() as RenderBox?;
      if (box != null &&
          box.attached &&
          box.localToGlobal(Offset.zero).dy <= line) {
        active = s;
      }
    }
    if (active != _active) setState(() => _active = active);
  }

  void _goTo(Section s) {
    final ctx = _keys[s]!.currentContext;
    if (ctx == null) return;
    final animate = !MediaQuery.disableAnimationsOf(context);
    Scrollable.ensureVisible(
      ctx,
      alignment: 0.08,
      duration: animate ? const Duration(milliseconds: 550) : Duration.zero,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final g = gutter(context);

    Widget block(Section s, Widget child) => KeyedSubtree(
      key: _keys[s],
      child: SectionBlock(section: s, title: context.t(s.title), child: child),
    );

    return Scaffold(
      backgroundColor: p.paper,
      body: Stack(
        children: [
          SelectionArea(
            child: SingleChildScrollView(
              controller: _scroll,
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: context.look.maxWidth),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: g),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 64),
                        const HeroSection(),
                        block(Section.about, const About()),
                        block(Section.skills, const Skills()),
                        block(Section.experience, const Experiences()),
                        block(Section.projects, const Projects()),
                        const Footer(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Center(
              child: FittedBox(fit: BoxFit.scaleDown, child: DesignSwitcher()),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: TopBar(active: _active, onSelect: _goTo),
          ),
        ],
      ),
    );
  }
}
