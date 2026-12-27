import 'package:flutter/services.dart';

/// Blocks screenshots/recording during video playback (`FLAG_SECURE`).
abstract final class SecureScreen {
  static Future<void> setEnabled(bool enabled) async {
    try {
      await SystemChannels.platform.invokeMethod<void>(
        'SystemChrome.setSecureFlag',
        enabled,
      );
    } on Object {
      // No-op on platforms without a secure-flag host implementation.
    }
  }
}
