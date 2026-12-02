import 'package:material_ui/material_ui.dart';

import '../app_state.dart';
import '../content/content.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/panel.dart';
import '../widgets/reveal.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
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

    final paragraphs = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < aboutParagraphs.length; i++) ...[
          Text(context.t(aboutParagraphs[i]), style: i == 0 ? lead : body),
          const SizedBox(height: 24),
        ],
      ],
    );

    final card = Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.t(Ui.noteLocation).toLowerCase(), style: label),
          const SizedBox(height: 6),
          Text(Profile.location, style: note),
          const SizedBox(height: 24),
          Text(context.t(Ui.noteEducation).toLowerCase(), style: label),
          const SizedBox(height: 6),
          Text(context.t(Ui.education), style: note),
        ],
      ),
    );

    return Reveal(
      child: isWide(context)
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 8,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: paragraphs,
                  ),
                ),
                const SizedBox(width: 64),
                Expanded(flex: 4, child: card),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [paragraphs, const SizedBox(height: 12), card],
            ),
    );
  }
}
