import 'package:flutter/services.dart';

/// Locks the app to portrait. On Android and iOS this is enforced by the
/// system; browsers ignore it unless the page is installed or fullscreen.
Future<void> lockPortrait() =>
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
