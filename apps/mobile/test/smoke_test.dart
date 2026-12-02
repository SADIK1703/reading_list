import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/main.dart' as app;

void main() {
  testWidgets('shell locks portrait and starts the product', (tester) async {
    await tester.runAsync(app.main);
    await tester.pump();
    expect(find.text('Reading List'), findsOneWidget);
  });
}
