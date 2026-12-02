import 'package:material_ui/material_ui.dart';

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
    required this.tints,
  });

  final Color paper;
  final Color surface;
  final Color ink;
  final Color muted;

  /// Dividers and borders.
  final Color line;
  final Color accent;
  final Color onAccent;

  /// Highlighter colour; text on it is [onMark].
  final Color mark;
  final Color onMark;

  /// Card backgrounds.
  final List<Color> tints;

  /// The page: paper, ink and a green accent.
  static const pageLight = Palette(
    paper: Color(0xFFF6F7F4),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF0F1A12),
    muted: Color(0xFF566558),
    line: Color(0xFFCBD3CC),
    accent: Color(0xFF0B7A3B),
    onAccent: Color(0xFFFFFFFF),
    mark: Color(0xFFBFF5CF),
    onMark: Color(0xFF0F1A12),
    tints: [Color(0xFFFFFFFF)],
  );

  static const pageDark = Palette(
    paper: Color(0xFF0B0F0C),
    surface: Color(0xFF111812),
    ink: Color(0xFFD6E6D6),
    muted: Color(0xFF7C8F7E),
    line: Color(0xFF24302A),
    accent: Color(0xFF4ADE80),
    onAccent: Color(0xFF06130A),
    mark: Color(0xFF4ADE80),
    onMark: Color(0xFF06130A),
    tints: [Color(0xFF111812)],
  );

  /// The project cards, and the role titles in Experience: coral and pastels.
  static const cardsLight = Palette(
    paper: Color(0xFFEFEFF3),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF15151A),
    muted: Color(0xFF5C5C69),
    line: Color(0xFFDADAE2),
    accent: Color(0xFFE5254C),
    onAccent: Color(0xFFFFFFFF),
    mark: Color(0xFFD8FF5E),
    onMark: Color(0xFF15151A),
    tints: [
      Color(0xFFFFD6E1),
      Color(0xFFD5ECFF),
      Color(0xFFE2FFC9),
      Color(0xFFFFE9B8),
    ],
  );

  static const cardsDark = Palette(
    paper: Color(0xFF111113),
    surface: Color(0xFF1B1B1F),
    ink: Color(0xFFF3F3F6),
    muted: Color(0xFFA2A2AD),
    line: Color(0xFF2C2C33),
    accent: Color(0xFFFF6B8B),
    onAccent: Color(0xFF111113),
    mark: Color(0xFFD8FF5E),
    onMark: Color(0xFF15151A),
    tints: [
      Color(0xFF3B2430),
      Color(0xFF1F3243),
      Color(0xFF283821),
      Color(0xFF3A3220),
    ],
  );

  static Palette page(Brightness b) =>
      b == Brightness.light ? pageLight : pageDark;

  static Palette cards(Brightness b) =>
      b == Brightness.light ? cardsLight : cardsDark;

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
      tints: [
        for (var i = 0; i < tints.length; i++)
          l(tints[i], other.tints[i % other.tints.length]),
      ],
    );
  }
}

extension PaletteContext on BuildContext {
  Palette get pal => Theme.of(this).extension<Palette>()!;
}

ThemeData landingTheme(Brightness brightness) {
  final p = Palette.page(brightness);
  return ThemeData(
    brightness: brightness,
    scaffoldBackgroundColor: p.paper,
    fontFamily: 'Geist',
    colorScheme: ColorScheme.fromSeed(
      seedColor: p.accent,
      brightness: brightness,
    ).copyWith(surface: p.paper, primary: p.accent, onSurface: p.ink),
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: p.mark.withValues(alpha: 0.55),
      cursorColor: p.accent,
    ),
    splashFactory: NoSplash.splashFactory,
    extensions: [p],
  );
}
