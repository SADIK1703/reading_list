import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../content/content.dart';
import '../content/models.dart';
import '../state/language.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/panel.dart';
import '../motion/appear.dart';

class Experiences extends StatelessWidget {
  const Experiences({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [for (final e in experiences) Appear(child: _Row(e))],
    );
  }
}

class _Row extends ConsumerWidget {
  const _Row(this.entry);

  final Experience entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final e = entry;
    // Role titles use the coral of the project cards.
    final roleColor = Palette.cards(Theme.of(context).brightness).accent;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: BoxDecoration(border: topRule(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Tag(ref.t(e.period), highlight: true),
          const SizedBox(height: 10),
          Text(ref.t(e.place), style: mono(12.5, color: p.muted)),
          const SizedBox(height: 18),
          Text(
            e.company,
            style: display(
              fluid(context, 28, 40),
              color: p.ink,
              height: 1.05,
              spacing: -0.6,
            ),
          ),
          const SizedBox(height: 6),
          Text(ref.t(e.role), style: sans(16, color: roleColor, wght: 650)),
          const SizedBox(height: 14),
          Text(
            ref.t(e.summary),
            style: sans(17, color: p.ink, wght: 480, height: 1.55),
          ),
          const SizedBox(height: 10),
          for (final b in e.bullets)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 9, right: 12),
                    child: Container(width: 8, height: 8, color: p.ink),
                  ),
                  Expanded(
                    child: Text(
                      ref.t(b),
                      style: sans(16, color: p.muted, height: 1.6),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
