import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Failure keeps its message', () {
    expect(const Failure('x').toString(), 'Failure(x)');
  });
}
