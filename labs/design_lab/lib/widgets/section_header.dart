import 'package:material_ui/material_ui.dart';

import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({required this.number, required this.title, super.key});

  final String number;
  final String title;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final look = context.look;

    Widget heading(double size, {double spacing = -1.5}) => Semantics(
      header: true,
      child: Text(
        title,
        style: display(size, color: p.ink, height: 1, spacing: spacing),
      ),
    );

    switch (look.header) {
      case HeaderStyle.block:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: look.rule + 1, color: p.ink),
            const SizedBox(height: 28),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  color: p.ink,
                  child: Text(
                    number,
                    style: mono(14, color: p.paper, wght: 650, height: 1.2),
                  ),
                ),
                const SizedBox(width: 20),
                Flexible(child: heading(fluid(context, 40, 76))),
              ],
            ),
          ],
        );
      case HeaderStyle.plain:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: look.rule, color: p.line),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(number, style: mono(12.5, color: p.muted)),
                const SizedBox(width: 14),
                Flexible(child: heading(26, spacing: -0.3)),
              ],
            ),
          ],
        );
      case HeaderStyle.bento:
        return Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: p.accent,
                shape: BoxShape.circle,
              ),
              child: Text(
                number,
                style: mono(14, color: p.onAccent, wght: 700, height: 1),
              ),
            ),
            const SizedBox(width: 16),
            Flexible(child: heading(fluid(context, 40, 64))),
          ],
        );
      case HeaderStyle.prompt:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: look.rule, color: p.line),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '$number ~ \$',
                  style: mono(14, color: p.accent, wght: 700),
                ),
                const SizedBox(width: 12),
                Flexible(child: heading(fluid(context, 30, 44), spacing: 0)),
              ],
            ),
          ],
        );
    }
  }
}
