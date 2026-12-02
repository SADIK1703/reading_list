import 'package:flutter_test/flutter_test.dart';
import 'package:native_bridge/native_bridge.dart';

void main() {
  test('no-op capabilities report nothing available', () async {
    const caps = NoopPlatformCapabilities();
    expect(await caps.biometricsAvailable, isFalse);
    await caps.haptic();
  });
}
