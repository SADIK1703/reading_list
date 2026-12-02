import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../content/content.dart';
import '../state/language.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/panel.dart';
import '../motion/appear.dart';

class About extends ConsumerWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final lead = sans(
      fluid(context, 21, 30),
      color: p.ink,
      wght: 520,
      height: 1.4,
    );
    final body = sans(fluid(context, 17, 19.5), color: p.ink, height: 1.65);
    final label = mono(12, color: p.accent, wght: 700);
    final note = sans(15, color: p.ink, height: 1.55);

    return Appear(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < aboutParagraphs.length; i++) ...[
            Text(ref.t(aboutParagraphs[i]), style: i == 0 ? lead : body),
            const SizedBox(height: 24),
          ],
          const SizedBox(height: 12),
          Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ref.t(Ui.noteLocation).toLowerCase(), style: label),
                const SizedBox(height: 6),
                Text(Profile.location, style: note),
                const SizedBox(height: 24),
                Text(ref.t(Ui.noteEducation).toLowerCase(), style: label),
                const SizedBox(height: 6),
                Text(ref.t(Ui.education), style: note),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
