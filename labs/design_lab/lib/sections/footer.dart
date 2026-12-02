import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_state.dart';
import '../content/content.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/panel.dart';
import '../widgets/hover_link.dart';
import '../widgets/reveal.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Padding(
      padding: EdgeInsets.only(top: isWide(context) ? 120 : 88, bottom: 40),
      child: Reveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (context.look.rule > 0)
              Container(height: context.look.rule + 1, color: p.line),
            const SizedBox(height: 44),
            Text(
              context.t(Ui.footerLine),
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
                    launchUrl(Uri.parse('mailto:${Profile.email}')),
                  ),
                ),
                HoverLink(context.t(Ui.github), Profile.github),
                HoverLink(context.t(Ui.linkedin), Profile.linkedin),
              ],
            ),
            const SizedBox(height: 72),
            Text(
              '© ${Profile.name} · ${context.t(Ui.footerNote)}',
              style: mono(12.5, color: p.muted),
            ),
          ],
        ),
      ),
    );
  }
}
