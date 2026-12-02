import 'package:material_ui/material_ui.dart';

import 'app_state.dart';
import 'content/content.dart';
import 'landing_page.dart';
import 'theme/landing_theme.dart';

class LandingApp extends StatefulWidget {
  const LandingApp({super.key});

  @override
  State<LandingApp> createState() => _LandingAppState();
}

class _LandingAppState extends State<LandingApp> {
  final _state = AppState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: _state,
      child: Builder(
        builder: (context) {
          final state = AppScope.of(context);
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) => context.t(Ui.docTitle),
            theme: landingTheme(state.design, Brightness.light),
            darkTheme: landingTheme(state.design, Brightness.dark),
            themeMode: state.mode,
            home: const LandingPage(),
          );
        },
      ),
    );
  }
}
