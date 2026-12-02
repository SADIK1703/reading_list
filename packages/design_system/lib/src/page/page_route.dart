import 'package:flutter/widgets.dart';

import 'base_page.dart';

/// Builds the page of a route. It returns a [BasePage], so a route cannot be
/// built from a bare widget.
typedef PageBuilder = BasePage Function(BuildContext context);

/// The route for [settings] showing the [BasePage] from [builder]. Use this
/// for every route (also from `onGenerateRoute` or a router's page builder).
Route<T> basePageRoute<T>(RouteSettings settings, PageBuilder builder) =>
    PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, _, _) => builder(context),
    );
