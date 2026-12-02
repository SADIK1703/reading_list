import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../content/content.dart';
import '../state/language.dart';
import '../state/link_opener.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/hover_link.dart';
import '../widgets/panel.dart';
import '../motion/appear.dart';

class Footer extends ConsumerWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Appear(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 2, color: p.line),
            const SizedBox(height: 44),
            Text(
              ref.t(Ui.footerLine),
              style: display(
                fluid(context, 44, 120),
                color: p.ink,
                height: 0.98,
                spacing: -2,
              ),
            ),
            const SizedBox(height: 36),
            Wrap(
              spacing: 18,
              runSpacing: 18,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ActionButton(
                  label: Profile.email,
                  filled: true,
                  onTap: () => unawaited(
                    ref
                        .read(linkOpenerProvider)
                        .open('mailto:${Profile.email}'),
                  ),
                ),
                HoverLink(ref.t(Ui.github), Profile.github),
                HoverLink(ref.t(Ui.linkedin), Profile.linkedin),
              ],
            ),
            const SizedBox(height: 72),
            Text(
              '© ${Profile.name} · ${ref.t(Ui.footerNote)}',
              style: mono(12.5, color: p.muted),
            ),
          ],
        ),
      ),
    );
  }
}
