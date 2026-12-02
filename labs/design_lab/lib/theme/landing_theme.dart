import 'package:material_ui/material_ui.dart';

import 'typography.dart';

/// The selectable designs; each is a palette + a [Look].
enum Design {
  brutal('Brutal'),
  quiet('Quiet'),
  bento('Bento'),
  terminal('Terminal'),
  quietBento('Quiet+Bento'),
  quietTerminal('Quiet+Terminal'),
  terminalSans('Terminal+Sans'),
  mix('Mix');

  const Design(this.label);
  final String label;
}

enum HeaderStyle { block, plain, bento, prompt }

enum HeroStyle { poster, plain, soft, terminal }

/// Shape and layout tokens of a design.
@immutable
class Look extends ThemeExtension<Look> {
  const Look({
    required this.fonts,
    required this.header,
    required this.hero,
    required this.maxWidth,
    required this.scale,
    this.barWidth,
    this.projectsFrom,
    this.roleFrom,
    this.borderWidth = 0,
    this.rule = 0,
    this.shadow = 0,
    this.radius = 0,
    this.controlRadius = 0,
    this.tagBorder = 0,
    this.projectGrid = false,
    this.tintedCards = false,
    this.wideContent = true,
  });

  final FontSet fonts;
  final HeaderStyle header;
  final HeroStyle hero;
  final double maxWidth;

  /// Max width of the top bar when it should differ from [maxWidth].
  final double? barWidth;

  /// Render the projects section with another design's look and palette.
  final Design? projectsFrom;

  /// Take the experience role colour from another design's palette.
  final Design? roleFrom;

  /// Multiplier for the fluid type sizes.
  final double scale;

  /// Panel border; 0 = none.
  final double borderWidth;

  /// Thickness of dividers between rows/sections; 0 = none.
  final double rule;

  /// Hard shadow offset; 0 = none.
  final double shadow;
  final double radius;
  final double controlRadius;
  final double tagBorder;
  final bool projectGrid;
  final bool tintedCards;

  /// Allows side-by-side columns (about, skills, experience).
  final bool wideContent;

  double get bar => barWidth ?? maxWidth;

  static const _quietFonts = FontSet(
    display: 'Geist',
    body: 'Geist',
    mono: 'GeistMono',
    displayScale: 0.78,
    spacingScale: 0.25,
  );

  static const _bricolage = FontSet(
    display: 'Bricolage',
    body: 'Geist',
    mono: 'GeistMono',
  );

  static Look of(Design d) => switch (d) {
    Design.brutal => const Look(
      fonts: _bricolage,
      header: HeaderStyle.block,
      hero: HeroStyle.poster,
      maxWidth: 1680,
      scale: 1,
      borderWidth: 2,
      rule: 2,
      shadow: 6,
      tagBorder: 1.5,
      projectGrid: true,
    ),
    Design.quiet || Design.quietBento || Design.quietTerminal => const Look(
      fonts: _quietFonts,
      header: HeaderStyle.plain,
      hero: HeroStyle.plain,
      maxWidth: 780,
      barWidth: 1120,
      scale: 0.72,
      rule: 1,
      controlRadius: 4,
      wideContent: false,
    ),
    Design.mix => const Look(
      fonts: _quietFonts,
      header: HeaderStyle.plain,
      hero: HeroStyle.plain,
      maxWidth: 980,
      barWidth: 1120,
      scale: 0.72,
      rule: 1,
      controlRadius: 4,
      wideContent: false,
      projectsFrom: Design.bento,
      roleFrom: Design.bento,
    ),
    Design.bento => const Look(
      fonts: FontSet(
        display: 'Bricolage',
        body: 'Geist',
        mono: 'GeistMono',
        displayScale: 0.85,
        spacingScale: 0.6,
      ),
      header: HeaderStyle.bento,
      hero: HeroStyle.soft,
      maxWidth: 1280,
      scale: 0.9,
      radius: 28,
      controlRadius: 999,
      projectGrid: true,
      tintedCards: true,
    ),
    Design.terminal => const Look(
      fonts: FontSet(
        display: 'GeistMono',
        body: 'Geist',
        mono: 'GeistMono',
        displayScale: 0.8,
        spacingScale: 0,
      ),
      header: HeaderStyle.prompt,
      hero: HeroStyle.terminal,
      maxWidth: 1120,
      scale: 0.8,
      borderWidth: 1,
      rule: 1,
      tagBorder: 1,
    ),
    Design.terminalSans => const Look(
      fonts: _quietFonts,
      header: HeaderStyle.prompt,
      hero: HeroStyle.terminal,
      maxWidth: 1120,
      scale: 0.8,
      borderWidth: 1,
      rule: 1,
      tagBorder: 1,
    ),
  };

  @override
  Look copyWith() => this;

  @override
  Look lerp(ThemeExtension<Look>? other, double t) =>
      other is Look && t >= 0.5 ? other : this;
}

/// Colour tokens, exposed through the theme so widgets read `context.pal`.
@immutable
class Palette extends ThemeExtension<Palette> {
  const Palette({
    required this.paper,
    required this.surface,
    required this.ink,
    required this.muted,
    required this.line,
    required this.accent,
    required this.onAccent,
    required this.mark,
    required this.onMark,
    required this.shadow,
    required this.tints,
  });

  final Color paper;
  final Color surface;
  final Color ink;
  final Color muted;

  /// Borders and dividers.
  final Color line;
  final Color accent;
  final Color onAccent;

  /// Highlighter colour; text on it is [onMark].
  final Color mark;
  final Color onMark;
  final Color shadow;

  /// Card backgrounds for designs with tinted cards.
  final List<Color> tints;

  static Palette of(Design d, Brightness b) {
    final light = b == Brightness.light;
    return switch (d) {
      Design.brutal =>
        light
            ? const Palette(
                paper: Color(0xFFEDEDED),
                surface: Color(0xFFFFFFFF),
                ink: Color(0xFF0D0D0D),
                muted: Color(0xFF55555C),
                line: Color(0xFF0D0D0D),
                accent: Color(0xFF2B44FF),
                onAccent: Color(0xFFFFFFFF),
                mark: Color(0xFFFFE14D),
                onMark: Color(0xFF0D0D0D),
                shadow: Color(0xFF0D0D0D),
                tints: [Color(0xFFFFFFFF)],
              )
            : const Palette(
                paper: Color(0xFF0E0E10),
                surface: Color(0xFF18181B),
                ink: Color(0xFFF2F2F2),
                muted: Color(0xFFA2A2AB),
                line: Color(0xFFF2F2F2),
                accent: Color(0xFF8499FF),
                onAccent: Color(0xFF0E0E10),
                mark: Color(0xFFFFE14D),
                onMark: Color(0xFF0D0D0D),
                shadow: Color(0xFF8499FF),
                tints: [Color(0xFF18181B)],
              ),
      Design.quiet =>
        light
            ? const Palette(
                paper: Color(0xFFFFFFFF),
                surface: Color(0xFFF5F5F5),
                ink: Color(0xFF111111),
                muted: Color(0xFF666666),
                line: Color(0xFFE5E5E5),
                accent: Color(0xFF1A5CFF),
                onAccent: Color(0xFFFFFFFF),
                mark: Color(0xFFE3ECFF),
                onMark: Color(0xFF111111),
                shadow: Color(0x00000000),
                tints: [Color(0xFFF5F5F5)],
              )
            : const Palette(
                paper: Color(0xFF0A0A0A),
                surface: Color(0xFF151515),
                ink: Color(0xFFEDEDED),
                muted: Color(0xFF9A9A9A),
                line: Color(0xFF2A2A2A),
                accent: Color(0xFF7AA7FF),
                onAccent: Color(0xFF0A0A0A),
                mark: Color(0xFF1B2A4A),
                onMark: Color(0xFFEDEDED),
                shadow: Color(0x00000000),
                tints: [Color(0xFF151515)],
              ),
      Design.bento || Design.quietBento =>
        light
            ? const Palette(
                paper: Color(0xFFEFEFF3),
                surface: Color(0xFFFFFFFF),
                ink: Color(0xFF15151A),
                muted: Color(0xFF5C5C69),
                line: Color(0xFFDADAE2),
                accent: Color(0xFFE5254C),
                onAccent: Color(0xFFFFFFFF),
                mark: Color(0xFFD8FF5E),
                onMark: Color(0xFF15151A),
                shadow: Color(0x00000000),
                tints: [
                  Color(0xFFFFD6E1),
                  Color(0xFFD5ECFF),
                  Color(0xFFE2FFC9),
                  Color(0xFFFFE9B8),
                ],
              )
            : const Palette(
                paper: Color(0xFF111113),
                surface: Color(0xFF1B1B1F),
                ink: Color(0xFFF3F3F6),
                muted: Color(0xFFA2A2AD),
                line: Color(0xFF2C2C33),
                accent: Color(0xFFFF6B8B),
                onAccent: Color(0xFF111113),
                mark: Color(0xFFD8FF5E),
                onMark: Color(0xFF15151A),
                shadow: Color(0x00000000),
                tints: [
                  Color(0xFF3B2430),
                  Color(0xFF1F3243),
                  Color(0xFF283821),
                  Color(0xFF3A3220),
                ],
              ),
      Design.terminal ||
      Design.quietTerminal ||
      Design.terminalSans ||
      Design.mix =>
        light
            ? const Palette(
                paper: Color(0xFFF6F7F4),
                surface: Color(0xFFFFFFFF),
                ink: Color(0xFF0F1A12),
                muted: Color(0xFF566558),
                line: Color(0xFFCBD3CC),
                accent: Color(0xFF0B7A3B),
                onAccent: Color(0xFFFFFFFF),
                mark: Color(0xFFBFF5CF),
                onMark: Color(0xFF0F1A12),
                shadow: Color(0x00000000),
                tints: [Color(0xFFFFFFFF)],
              )
            : const Palette(
                paper: Color(0xFF0B0F0C),
                surface: Color(0xFF111812),
                ink: Color(0xFFD6E6D6),
                muted: Color(0xFF7C8F7E),
                line: Color(0xFF24302A),
                accent: Color(0xFF4ADE80),
                onAccent: Color(0xFF06130A),
                mark: Color(0xFF4ADE80),
                onMark: Color(0xFF06130A),
                shadow: Color(0x00000000),
                tints: [Color(0xFF111812)],
              ),
    };
  }

  @override
  Palette copyWith() => this;

  @override
  Palette lerp(ThemeExtension<Palette>? other, double t) {
    if (other is! Palette) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return Palette(
      paper: l(paper, other.paper),
      surface: l(surface, other.surface),
      ink: l(ink, other.ink),
      muted: l(muted, other.muted),
      line: l(line, other.line),
      accent: l(accent, other.accent),
      onAccent: l(onAccent, other.onAccent),
      mark: l(mark, other.mark),
      onMark: l(onMark, other.onMark),
      shadow: l(shadow, other.shadow),
      tints: [
        for (var i = 0; i < tints.length; i++)
          l(tints[i], other.tints[i % other.tints.length]),
      ],
    );
  }
}

extension LandingContext on BuildContext {
  Palette get pal => Theme.of(this).extension<Palette>()!;
  Look get look => Theme.of(this).extension<Look>()!;
}

ThemeData landingTheme(Design design, Brightness brightness) {
  final p = Palette.of(design, brightness);
  final look = Look.of(design);
  activeFonts = look.fonts;
  return ThemeData(
    brightness: brightness,
    scaffoldBackgroundColor: p.paper,
    fontFamily: look.fonts.body,
    colorScheme: ColorScheme.fromSeed(
      seedColor: p.accent,
      brightness: brightness,
    ).copyWith(surface: p.paper, primary: p.accent, onSurface: p.ink),
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: p.mark.withValues(alpha: 0.55),
      cursorColor: p.accent,
    ),
    splashFactory: NoSplash.splashFactory,
    extensions: [p, look],
  );
}
