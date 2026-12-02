import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../content/content.dart';
import '../state/language.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/panel.dart';
import '../motion/appear.dart';

class Skills extends ConsumerWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final group in skillGroups)
          Appear(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 26),
              decoration: BoxDecoration(border: topRule(context)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ref.t(group.title),
                    style: display(22, color: p.ink, wght: 700, height: 1.15),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final item in group.items)
                        // A trailing `*` marks a headline skill.
                        if (item.endsWith('*'))
                          Tag(
                            item.substring(0, item.length - 1),
                            highlight: true,
                            size: 14,
                          )
                        else
                          Tag(item, size: 14),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
