import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../motion/hover.dart';
import '../state/link_opener.dart';
import '../theme/landing_theme.dart';
import '../theme/typography.dart';
import 'pressable.dart';

/// Text link with a hard underline; hovering wipes the highlighter in behind it.
class HoverLink extends ConsumerWidget {
  const HoverLink(
    this.label,
    this.url, {
    this.size = 16,
    this.effect = HoverEffect.wipe,
    super.key,
  });

  final String label;
  final String url;
  final double size;
  final HoverEffect effect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.pal;
    return Pressable(
      isLink: true,
      onTap: () => unawaited(ref.read(linkOpenerProvider).open(url)),
      builder: (context, hovered) => HoverSurface(
        active: hovered,
        effect: effect,
        builder: (context, t) => Container(
          padding: const EdgeInsets.fromLTRB(2, 0, 2, 2),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: p.ink, width: 2)),
          ),
          child: Text(
            label,
            style: sans(
              size,
              color: Color.lerp(p.ink, p.onMark, t)!,
              wght: 650,
              height: 1.3,
            ),
          ),
        ),
      ),
    );
  }
}
