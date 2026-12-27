import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

import 'hash_service.dart';

/// Derives a stable, SHA-256 hashed device identifier from Android SSAID.
class DeviceIdService {
  DeviceIdService({
    DeviceInfoPlugin? deviceInfo,
    HashService? hashService,
  })  : _deviceInfo = deviceInfo ?? DeviceInfoPlugin(),
        _hashService = hashService ?? const HashService();

  final DeviceInfoPlugin _deviceInfo;
  final HashService _hashService;

  Future<String> getHashedDeviceId() async {
    if (Platform.isAndroid) {
      final info = await _deviceInfo.androidInfo;
      return _hashService.sha256Hex('android:${info.id}');
    }
    return _hashService.sha256Hex('unsupported-platform');
  }
}

