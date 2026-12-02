import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

/// Root widget of the product; shells (mobile, web showcase) embed this.
class ReadingApp extends StatelessWidget {
  const ReadingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: lightTheme(),
      darkTheme: darkTheme(),
      home: const Scaffold(body: Center(child: Text('Reading List'))),
    );
  }
}
