/// Native features the product may use; each platform provides what it can.
abstract interface class PlatformCapabilities {
  Future<bool> get biometricsAvailable;
  Future<void> haptic();
}

/// Default for web and tests: nothing native is available.
class NoopPlatformCapabilities implements PlatformCapabilities {
  const NoopPlatformCapabilities();

  @override
  Future<bool> get biometricsAvailable async => false;

  @override
  Future<void> haptic() async {}
}
