import 'package:material_ui/material_ui.dart';

import '../app_state.dart';
import '../content/content.dart';
import '../content/models.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/panel.dart';
import '../widgets/reveal.dart';

class Experiences extends StatelessWidget {
  const Experiences({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [for (final e in experiences) Reveal(child: _Row(e))],
    );
  }
}

class _Row extends StatefulWidget {
  const _Row(this.entry);

  final Experience entry;

  @override
  State<_Row> createState() => _RowState();
}

class _RowState extends State<_Row> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final e = widget.entry;
    final wide = isWide(context);
    final from = context.look.roleFrom;
    final roleColor = from == null
        ? p.accent
        : Palette.of(from, Theme.of(context).brightness).accent;

    final dates = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Tag(context.t(e.period), highlight: true),
        const SizedBox(height: 10),
        Text(context.t(e.place), style: mono(12.5, color: p.muted)),
      ],
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
        Text(context.t(e.role), style: sans(16, color: roleColor, wght: 650)),
        const SizedBox(height: 14),
        Text(
          context.t(e.summary),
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
                    context.t(b),
                    style: sans(16, color: p.muted, height: 1.6),
                  ),
                ),
              ],
            ),
          ),
      ],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: EdgeInsets.symmetric(vertical: 32, horizontal: wide ? 20 : 0),
        decoration: BoxDecoration(
          color: _hover && wide ? p.surface : p.paper,
          borderRadius: BorderRadius.circular(context.look.radius / 2),
          border: topRule(context),
        ),
        child: Flex(
          direction: wide ? Axis.horizontal : Axis.vertical,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: wide ? 280 : null, child: dates),
            if (!wide) const SizedBox(height: 18),
            if (wide) Expanded(child: details) else details,
          ],
        ),
      ),
    );
  }
}
