import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('themes differ by brightness', () {
    expect(lightTheme().brightness, Brightness.light);
    expect(darkTheme().brightness, Brightness.dark);
  });
}
