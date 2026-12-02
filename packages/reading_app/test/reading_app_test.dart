import 'package:flutter_test/flutter_test.dart';
import 'package:reading_app/reading_app.dart';

void main() {
  testWidgets('renders the placeholder', (tester) async {
    await tester.pumpWidget(const ReadingApp());
    expect(find.text('Reading List'), findsOneWidget);
  });
}
