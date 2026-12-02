import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/landing_theme.dart';
import '../theme/typography.dart';
import 'pressable.dart';

/// Text link with a hard underline; hovering wipes the highlighter in behind it.
class HoverLink extends StatelessWidget {
  const HoverLink(this.label, this.url, {this.size = 16, super.key});

  final String label;
  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Pressable(
      isLink: true,
      onTap: () =>
          unawaited(launchUrl(Uri.parse(url), webOnlyWindowName: '_blank')),
      builder: (context, active) => TweenAnimationBuilder<double>(
        tween: Tween(end: active ? 1 : 0),
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => Stack(
          children: [
            Positioned.fill(
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: v,
                  child: Container(color: p.mark),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(2, 0, 2, 2),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: p.ink, width: 2)),
              ),
              child: Text(
                label,
                style: sans(
                  size,
                  color: Color.lerp(p.ink, p.onMark, v)!,
                  wght: 650,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
