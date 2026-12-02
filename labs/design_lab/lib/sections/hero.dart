import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_state.dart';
import '../content/content.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/highlight.dart';
import '../widgets/hover_link.dart';
import '../widgets/panel.dart';
import '../widgets/reveal.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  static void _open(String url) =>
      unawaited(launchUrl(Uri.parse(url), webOnlyWindowName: '_blank'));

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final look = context.look;
    final wide = hasRoom(context);

    final taglineStyle = sans(
      fluid(context, 19, 28),
      color: p.ink,
      wght: 480,
      height: 1.4,
    );

    // Odd segments of the tagline (between `*`) sit on the highlighter block.
    final parts = context.t(Ui.tagline).split('*');
    final tagline = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 820),
      child: Text.rich(
        TextSpan(
          style: taglineStyle,
          children: [
            for (var i = 0; i < parts.length; i++)
              if (i.isOdd)
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: Highlight(
                    child: Text(
                      parts[i],
                      style: taglineStyle.copyWith(
                        color: p.onMark,
                        fontVariations: const [FontVariation('wght', 760)],
                      ),
                    ),
                  ),
                )
              else
                TextSpan(text: parts[i]),
          ],
        ),
      ),
    );

    final kicker = context.t(Ui.kicker);
    final links = look.hero == HeroStyle.poster || look.hero == HeroStyle.soft
        ? Wrap(
            spacing: 18,
            runSpacing: 18,
            children: [
              ActionButton(
                label: context.t(Ui.github),
                onTap: () => _open(Profile.github),
              ),
              ActionButton(
                label: context.t(Ui.linkedin),
                onTap: () => _open(Profile.linkedin),
              ),
              ActionButton(
                label: context.t(Ui.emailLabel),
                filled: true,
                onTap: () => _open('mailto:${Profile.email}'),
              ),
            ],
          )
        : Wrap(
            spacing: 26,
            runSpacing: 12,
            children: [
              HoverLink(context.t(Ui.github), Profile.github),
              HoverLink(context.t(Ui.linkedin), Profile.linkedin),
              HoverLink(context.t(Ui.emailLabel), 'mailto:${Profile.email}'),
            ],
          );

    Widget name(double Function(double width) size, {bool upper = false}) =>
        LayoutBuilder(
          builder: (context, box) {
            final s = size(box.maxWidth);
            return Semantics(
              header: true,
              // Optical size shifts glyph widths, so shrink to fit if needed.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  upper ? Profile.name.toUpperCase() : Profile.name,
                  maxLines: 1,
                  softWrap: false,
                  style: display(
                    s,
                    color: p.ink,
                    height: 0.95,
                    spacing: -s * 0.04,
                  ),
                ),
              ),
            );
          },
        );

    final top = wide ? 72.0 : 48.0;
    switch (look.hero) {
      case HeroStyle.poster:
        return Padding(
          padding: EdgeInsets.only(top: top),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Reveal(child: Tag(kicker)),
              SizedBox(height: wide ? 28 : 20),
              Reveal(
                delay: const Duration(milliseconds: 80),
                child: name((w) => (w / 5.6).clamp(40, 280), upper: true),
              ),
              SizedBox(height: wide ? 44 : 32),
              Reveal(delay: const Duration(milliseconds: 160), child: tagline),
              const SizedBox(height: 40),
              Reveal(delay: const Duration(milliseconds: 240), child: links),
            ],
          ),
        );
      case HeroStyle.plain:
        return Padding(
          padding: EdgeInsets.only(top: wide ? 96 : 56),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Reveal(
                child: Text(
                  Profile.name,
                  style: display(
                    fluid(context, 40, 64),
                    color: p.ink,
                    height: 1.05,
                    spacing: -1.5,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Reveal(
                delay: const Duration(milliseconds: 80),
                child: Text(kicker, style: mono(13.5, color: p.muted)),
              ),
              const SizedBox(height: 32),
              Reveal(delay: const Duration(milliseconds: 160), child: tagline),
              const SizedBox(height: 28),
              Reveal(delay: const Duration(milliseconds: 240), child: links),
            ],
          ),
        );
      case HeroStyle.soft:
        return Padding(
          padding: EdgeInsets.only(top: wide ? 40 : 24),
          child: Reveal(
            child: Panel(
              color: p.tints.first,
              padding: EdgeInsets.all(wide ? 56 : 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Tag(kicker),
                  const SizedBox(height: 28),
                  name((w) => (w / 6.4).clamp(40, 150)),
                  const SizedBox(height: 28),
                  tagline,
                  const SizedBox(height: 36),
                  links,
                ],
              ),
            ),
          ),
        );
      case HeroStyle.terminal:
        return Padding(
          padding: EdgeInsets.only(top: wide ? 72 : 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Reveal(
                child: Text(
                  r'$ whoami',
                  style: mono(15, color: p.accent, wght: 700),
                ),
              ),
              const SizedBox(height: 16),
              Reveal(
                delay: const Duration(milliseconds: 80),
                child: name((w) => (w / 9).clamp(32, 96)),
              ),
              const SizedBox(height: 10),
              Reveal(
                delay: const Duration(milliseconds: 120),
                child: Text('# $kicker', style: mono(14, color: p.muted)),
              ),
              const SizedBox(height: 32),
              Reveal(delay: const Duration(milliseconds: 160), child: tagline),
              const SizedBox(height: 32),
              Reveal(delay: const Duration(milliseconds: 240), child: links),
            ],
          ),
        );
    }
  }
}
