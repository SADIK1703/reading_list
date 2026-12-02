import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../content/content.dart';
import '../state/language.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/hover_link.dart';
import '../motion/appear.dart';

class HeroSection extends ConsumerWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final taglineStyle = sans(
      fluid(context, 19, 28),
      color: p.ink,
      wght: 480,
      height: 1.4,
    );

    // Odd segments of the tagline (between `*`) sit on the highlighter block.
    final parts = ref.t(Ui.tagline).split('*');
    final tagline = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 820),
      child: Text.rich(
        TextSpan(
          style: taglineStyle,
          children: [
            for (var i = 0; i < parts.length; i++)
              if (i.isOdd)
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: Appear.highlight(
                    child: Text(
                      parts[i],
                      style: taglineStyle.copyWith(
                        color: p.onMark,
                        fontVariations: const [FontVariation('wght', 760)],
                      ),
                    ),
                  ),
                )
              else
                TextSpan(text: parts[i]),
          ],
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.only(
        top: context.responsive(sectionGaps),
        bottom: context.responsive(sectionGaps),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Appear(
            child: Semantics(
              header: true,
              child: Text(
                Profile.name,
                style: display(
                  fluid(context, 40, 64),
                  color: p.ink,
                  height: 1.05,
                  spacing: -1.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Appear(
            delay: const Duration(milliseconds: 80),
            child: Text(ref.t(Ui.kicker), style: mono(13.5, color: p.muted)),
          ),
          const SizedBox(height: 32),
          Appear(delay: const Duration(milliseconds: 160), child: tagline),
          const SizedBox(height: 28),
          Appear(
            delay: const Duration(milliseconds: 240),
            child: Wrap(
              spacing: 26,
              runSpacing: 12,
              children: [
                HoverLink(ref.t(Ui.github), Profile.github),
                HoverLink(ref.t(Ui.linkedin), Profile.linkedin),
                HoverLink(ref.t(Ui.emailLabel), 'mailto:${Profile.email}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
