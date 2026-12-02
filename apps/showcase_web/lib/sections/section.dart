import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../content/content.dart';
import '../content/models.dart';
import '../state/language.dart';
import '../theme/layout.dart';
import '../motion/appear.dart';
import '../widgets/section_header.dart';

/// Sections reachable from the top bar, in page order.
enum Section {
  about('01', Ui.aboutTitle),
  skills('02', Ui.skillsTitle),
  experience('03', Ui.experienceTitle),
  projects('04', Ui.projectsTitle);

  const Section(this.number, this.title);
  final String number;
  final Localized title;
}

class SectionBlock extends ConsumerWidget {
  const SectionBlock({required this.section, required this.child, super.key});

  final Section section;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      // The gap sits after the section, so scrolling to it lands on its header.
      padding: EdgeInsets.only(bottom: context.responsive(sectionGaps)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Appear(
            child: SectionHeader(
              number: section.number,
              title: ref.t(section.title),
            ),
          ),
          const SizedBox(height: 44),
          child,
        ],
      ),
    );
  }
}
