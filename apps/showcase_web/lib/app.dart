import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'content/content.dart';
import 'routes.dart';
import 'state/language.dart';
import 'state/theme_mode.dart';
import 'theme/landing_theme.dart';

class LandingApp extends ConsumerWidget {
  const LandingApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: ref.t(Ui.docTitle),
      theme: landingTheme(Brightness.light),
      darkTheme: landingTheme(Brightness.dark),
      themeMode: ref.watch(appThemeModeProvider),
      builder: (context, child) => ClampedTextScale(child: child!),
      initialRoute: '/',
      onGenerateRoute: onGenerateRoute,
    );
  }
}
