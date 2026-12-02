import 'package:material_ui/material_ui.dart';

import 'landing_theme.dart';

const double wideBreakpoint = 900;

/// Viewport is wide enough for the top-bar section links.
bool hasRoom(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= wideBreakpoint;

/// Side-by-side columns are used (wide viewport and a design that allows it).
bool isWide(BuildContext context) =>
    hasRoom(context) && context.look.wideContent;

/// Horizontal page gutter.
double gutter(BuildContext context) => hasRoom(context)
    ? (MediaQuery.sizeOf(context).width * 0.04).clamp(40, 88)
    : 20;

/// Linear interpolation of [min]..[max] across the 390..1600 viewport range,
/// scaled by the design's type scale.
double fluid(BuildContext context, double min, double max) {
  final w = MediaQuery.sizeOf(context).width.clamp(390, 1600);
  return (min + (max - min) * (w - 390) / (1600 - 390)) * context.look.scale;
}

/// Divider above a row/section, or null when the design has none.
Border? topRule(BuildContext context) {
  final look = context.look;
  if (look.rule <= 0) return null;
  return Border(
    top: BorderSide(color: context.pal.line, width: look.rule),
  );
}
