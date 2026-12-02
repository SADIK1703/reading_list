import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // The system enforces this on phones; browsers ignore it unless installed.
  await lockPortrait();
  runApp(const ProviderScope(child: LandingApp()));
}
