import 'package:material_ui/material_ui.dart';

// Geist (text) and Geist Mono (labels) are variable fonts: weight is an axis.
// Display weights are written on the 100..900 scale used while designing and
// scaled down here, so headings stay lighter than their requested weight.
const _displayWeightScale = 0.78;
const _displaySpacingScale = 0.25;

/// Headings.
TextStyle display(
  double size, {
  required Color color,
  double wght = 800,
  double height = 1.05,
  double spacing = 0,
}) => TextStyle(
  fontFamily: 'Geist',
  fontSize: size,
  color: color,
  height: height,
  letterSpacing: spacing * _displaySpacingScale,
  fontVariations: [
    FontVariation('wght', (wght * _displayWeightScale).clamp(100, 900)),
  ],
);

/// Body and UI text.
TextStyle sans(
  double size, {
  required Color color,
  double wght = 400,
  double height = 1.6,
}) => TextStyle(
  fontFamily: 'Geist',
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
  fontFamily: 'GeistMono',
  fontSize: size,
  color: color,
  height: height,
  fontVariations: [FontVariation('wght', wght)],
);
