import 'package:material_ui/material_ui.dart';

export 'src/device/orientation.dart';
export 'src/page/base_page.dart';
export 'src/page/page_route.dart';
export 'src/responsive/fluid.dart';
export 'src/responsive/responsive.dart';
export 'src/responsive/screen_scale.dart';
export 'src/responsive/screen_size.dart';
export 'src/responsive/text_scale.dart';
export 'src/scroll/scroll_visibility.dart';

const _seed = Color(0xFF3D5AFE);

ThemeData lightTheme() =>
    ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: _seed));

ThemeData darkTheme() => ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: _seed,
    brightness: Brightness.dark,
  ),
);
