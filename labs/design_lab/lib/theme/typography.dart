import 'package:material_ui/material_ui.dart';

/// Font families and weight tuning of one design.
class FontSet {
  const FontSet({
    required this.display,
    required this.body,
    required this.mono,
    this.displayScale = 1,
    this.spacingScale = 1,
  });

  final String display;
  final String body;
  final String mono;

  /// Multiplies requested display weights (lets one call site serve all designs).
  final double displayScale;

  /// Multiplies display letter spacing.
  final double spacingScale;
}

// shortcut: a global set by landingTheme() so style helpers need no context;
// fine while the design only changes through AppState, revisit once one is chosen.
FontSet activeFonts = const FontSet(
  display: 'Bricolage',
  body: 'Geist',
  mono: 'GeistMono',
);

// The families are variable fonts; weight/optical size go through axes.

/// Display and headings.
TextStyle display(
  double size, {
  required Color color,
  double wght = 800,
  double height = 1.05,
  double spacing = 0,
}) => TextStyle(
  fontFamily: activeFonts.display,
  fontSize: size,
  color: color,
  height: height,
  letterSpacing: spacing * activeFonts.spacingScale,
  fontVariations: [
    FontVariation('wght', (wght * activeFonts.displayScale).clamp(100, 900)),
    FontVariation('opsz', size.clamp(12, 96)),
    const FontVariation('wdth', 100),
  ],
);

/// Body and UI text.
TextStyle sans(
  double size, {
  required Color color,
  double wght = 400,
  double height = 1.6,
}) => TextStyle(
  fontFamily: activeFonts.body,
  fontSize: size,
  color: color,
  height: height,
  fontVariations: [FontVariation('wght', wght)],
);

/// Labels, dates and technology names.
TextStyle mono(
  double size, {
  required Color color,
  double wght = 450,
  double height = 1.5,
}) => TextStyle(
  fontFamily: activeFonts.mono,
  fontSize: size,
  color: color,
  height: height,
  fontVariations: [FontVariation('wght', wght)],
);
