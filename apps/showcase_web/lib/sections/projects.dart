import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../content/content.dart';
import '../content/models.dart';
import '../state/language.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/hover_link.dart';
import '../widgets/panel.dart';
import '../motion/appear.dart';

/// The project cards use their own palette (coral and pastels) instead of the page's.
class Projects extends StatelessWidget {
  const Projects({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(extensions: [Palette.cards(theme.brightness)]),
      child: const _ProjectList(),
    );
  }
}

class _ProjectList extends StatelessWidget {
  const _ProjectList();

  @override
  Widget build(BuildContext context) {
    // The featured project spans the row; the rest go two per row when there is room.
    final rest = projects.skip(1).toList();
    final rows = <Widget>[
      _Card(index: 1, project: projects.first, featured: true),
    ];
    if (context.isAtLeast(roomySize)) {
      for (var i = 0; i < rest.length; i += 2) {
        rows.add(
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _Card(index: i + 2, project: rest[i]),
                ),
                const SizedBox(width: 36),
                Expanded(
                  child: i + 1 < rest.length
                      ? _Card(index: i + 3, project: rest[i + 1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        );
      }
    } else {
      for (var i = 0; i < rest.length; i++) {
        rows.add(_Card(index: i + 2, project: rest[i]));
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final r in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 36),
            child: Appear(child: r),
          ),
      ],
    );
  }
}

class _Card extends ConsumerWidget {
  const _Card({
    required this.index,
    required this.project,
    this.featured = false,
  });

  final int index;
  final Project project;
  final bool featured;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    final f = featured;
    final bg = f ? p.accent : p.tints[(index - 2) % p.tints.length];
    final fg = f ? p.onAccent : p.ink;
    final soft = f ? p.onAccent.withValues(alpha: 0.85) : p.muted;

    return Panel(
      color: bg,
      radius: 28,
      padding: EdgeInsets.all(f ? 36 : 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 14,
                runSpacing: 8,
                children: [
                  Text(
                    index.toString().padLeft(2, '0'),
                    style: mono(14, color: f ? p.onAccent : p.muted, wght: 700),
                  ),
                  if (project.note != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: p.mark,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        ref.t(project.note!),
                        style: mono(
                          12,
                          color: p.onMark,
                          wght: 700,
                          height: 1.2,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                project.name,
                style: display(
                  fluid(context, 32, f ? 60 : 42, scale: cardScale),
                  color: fg,
                  height: 1,
                  spacing: -1,
                ),
              ),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Text(
                  ref.t(project.description),
                  style: sans(17, color: soft, height: 1.55),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final t in project.tech) Tag(t, color: fg, pill: true),
                ],
              ),
              if (project.links.isNotEmpty) ...[
                const SizedBox(height: 22),
                Wrap(
                  spacing: 26,
                  runSpacing: 12,
                  children: [
                    for (final l in project.links)
                      HoverLink(ref.t(l.label), l.url, size: 15.5),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
