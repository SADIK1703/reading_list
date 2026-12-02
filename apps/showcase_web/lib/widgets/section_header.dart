import 'package:material_ui/material_ui.dart';

import '../theme/landing_theme.dart';
import '../theme/typography.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({required this.number, required this.title, super.key});

  final String number;
  final String title;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(height: 1, color: p.line),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(number, style: mono(12.5, color: p.muted)),
            const SizedBox(width: 14),
            Flexible(
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  style: display(26, color: p.ink, height: 1, spacing: -0.3),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
