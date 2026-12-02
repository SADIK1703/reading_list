import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:reading_app/reading_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await lockPortrait();
  runApp(const ReadingApp());
}
