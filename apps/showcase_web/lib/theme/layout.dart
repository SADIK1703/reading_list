import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import 'landing_theme.dart';

/// Height of the sticky top bar.
const double topBarHeight = 64;

/// The reading column; the top bar is allowed to be wider.
const double contentMaxWidth = 980;
const double barMaxWidth = 1120;

/// Type scale of the page, and of the project cards (which are a bit bolder).
const double pageScale = 0.72;
const double cardScale = 0.9;

/// Horizontal page gutter per screen size.
const gutters = ResponsiveValue<double>(
  compact: 20,
  medium: 32,
  expanded: 44,
  large: 64,
);

/// Gap after each section (and around the hero) per screen size.
const sectionGaps = ResponsiveValue<double>(
  compact: 80,
  medium: 100,
  expanded: 120,
);

/// From this size up the top bar shows the section links and projects go two
/// per row.
const roomySize = ScreenSize.expanded;

/// [fluidSize] with the page's type scale as the default.
double fluid(
  BuildContext context,
  double min,
  double max, {
  double scale = pageScale,
}) => fluidSize(context, min, max, scale: scale);

/// Divider above a row or section.
Border topRule(BuildContext context) =>
    Border(top: BorderSide(color: context.pal.line));
