import 'package:material_ui/material_ui.dart';

import '../content/content.dart';
import '../content/models.dart';
import '../theme/layout.dart';
import '../widgets/reveal.dart';
import '../widgets/section_header.dart';

/// Sections reachable from the side index, in page order.
enum Section {
  about('01', Ui.aboutTitle),
  skills('02', Ui.skillsTitle),
  experience('03', Ui.experienceTitle),
  projects('04', Ui.projectsTitle);

  const Section(this.number, this.title);
  final String number;
  final Localized title;
}

class SectionBlock extends StatelessWidget {
  const SectionBlock({
    required this.section,
    required this.title,
    required this.child,
    super.key,
  });

  final Section section;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: isWide(context) ? 120 : 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(
            child: SectionHeader(number: section.number, title: title),
          ),
          const SizedBox(height: 44),
          child,
        ],
      ),
    );
  }
}
