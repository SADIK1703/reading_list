import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import 'landing_page.dart';

/// Every route's page is a [BasePage] (the type of [PageBuilder] guarantees it),
/// so the device insets are handled in one place.
final Map<String, PageBuilder> pages = {
  // Full-bleed page: no padding of its own, only the device insets are handed down.
  '/': (_) => const BasePage(
    mode: InsetsMode.provide,
    padding: EdgeInsets.zero,
    child: LandingPage(),
  ),
};

Route<dynamic> onGenerateRoute(RouteSettings settings) =>
    basePageRoute(settings, pages[settings.name] ?? pages['/']!);
