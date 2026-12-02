import 'package:material_ui/material_ui.dart';

import '../app_state.dart';
import '../content/content.dart';
import '../content/models.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/hover_link.dart';
import '../widgets/panel.dart';
import '../widgets/reveal.dart';

class Projects extends StatelessWidget {
  const Projects({super.key});

  @override
  Widget build(BuildContext context) {
    final from = context.look.projectsFrom;
    if (from == null) return const _ProjectList();
    // Some designs borrow another design's look for this section only.
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        extensions: [Palette.of(from, theme.brightness), Look.of(from)],
      ),
      child: const _ProjectList(),
    );
  }
}

class _ProjectList extends StatelessWidget {
  const _ProjectList();

  @override
  Widget build(BuildContext context) {
    final grid = context.look.projectGrid && isWide(context);
    // The featured project spans the row; in grid designs the rest go two per row.
    final rest = projects.skip(1).toList();
    final rows = <Widget>[
      Reveal(child: _Card(index: 1, project: projects.first, featured: true)),
    ];
    if (grid) {
      for (var i = 0; i < rest.length; i += 2) {
        final right = i + 1 < rest.length
            ? _Card(index: i + 3, project: rest[i + 1])
            : null;
        rows.add(
          Reveal(
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: _Card(index: i + 2, project: rest[i]),
                  ),
                  const SizedBox(width: 36),
                  Expanded(child: right ?? const SizedBox.shrink()),
                ],
              ),
            ),
          ),
        );
      }
    } else {
      for (var i = 0; i < rest.length; i++) {
        rows.add(
          Reveal(
            child: _Card(index: i + 2, project: rest[i]),
          ),
        );
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final r in rows)
          Padding(padding: const EdgeInsets.only(bottom: 36), child: r),
      ],
    );
  }
}

class _Card extends StatefulWidget {
  const _Card({
    required this.index,
    required this.project,
    this.featured = false,
  });

  final int index;
  final Project project;
  final bool featured;

  @override
  State<_Card> createState() => _CardState();
}

class _CardState extends State<_Card> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final look = context.look;
    final pr = widget.project;
    final f = widget.featured;
    // Quiet designs have no boxes: a project is just a ruled row.
    final flat = look.borderWidth == 0 && look.radius == 0;
    final bg = f
        ? p.accent
        : (look.tintedCards
              ? p.tints[(widget.index - 2) % p.tints.length]
              : p.surface);
    final onAccent = f && !flat;
    final fg = onAccent ? p.onAccent : p.ink;
    final soft = onAccent ? p.onAccent.withValues(alpha: 0.85) : p.muted;
    final lift = _hover && look.shadow > 0 ? 3.0 : 0.0;

    final top = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 14,
          runSpacing: 8,
          children: [
            Text(
              widget.index.toString().padLeft(2, '0'),
              style: mono(
                14,
                color: onAccent ? p.onAccent : p.muted,
                wght: 700,
              ),
            ),
            if (pr.note != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: p.mark,
                  borderRadius: BorderRadius.circular(look.controlRadius),
                ),
                child: Text(
                  context.t(pr.note!),
                  style: mono(12, color: p.onMark, wght: 700, height: 1.2),
                ),
              ),
          ],
        ),
        const SizedBox(height: 22),
        Text(
          pr.name,
          style: display(
            fluid(context, 32, f ? 60 : 42),
            color: fg,
            height: 1,
            spacing: -1,
          ),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Text(
            context.t(pr.description),
            style: sans(17, color: soft, height: 1.55),
          ),
        ),
      ],
    );

    final bottom = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [for (final t in pr.tech) Tag(t, color: fg)],
        ),
        if (pr.links.isNotEmpty) ...[
          const SizedBox(height: 22),
          Wrap(
            spacing: 26,
            runSpacing: 12,
            children: [
              for (final l in pr.links)
                HoverLink(context.t(l.label), l.url, size: 15.5),
            ],
          ),
        ],
      ],
    );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [top, bottom],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: flat
          ? Container(
              padding: const EdgeInsets.only(top: 28),
              decoration: BoxDecoration(border: topRule(context)),
              child: content,
            )
          : Panel(
              color: bg,
              shadow: 8 - lift * 2,
              offset: Offset(lift * 2, lift * 2),
              padding: EdgeInsets.all(f ? 36 : 28),
              child: content,
            ),
    );
  }
}
