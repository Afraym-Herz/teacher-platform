import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../utils/firebase_constants.dart';

/// Checks Firebase Remote Config `min_app_version` to gate outdated builds.
class RemoteConfigService {
  RemoteConfigService({FirebaseRemoteConfig? remoteConfig})
      : _remoteConfig = remoteConfig ?? FirebaseRemoteConfig.instance;

  final FirebaseRemoteConfig _remoteConfig;

  Future<bool> isUpdateRequired() async {
    await _remoteConfig.setDefaults(const {
      FirebaseConstants.remoteConfigMinVersion: '0.0.0',
    });
    await _remoteConfig.fetchAndActivate();
    final minVersion =
        _remoteConfig.getString(FirebaseConstants.remoteConfigMinVersion);
    final packageInfo = await PackageInfo.fromPlatform();
    return isVersionBelow(packageInfo.version, minVersion);
  }

  /// Pure semver comparison returning true when [current] < [minimum].
  static bool isVersionBelow(String current, String minimum) {
    final cur = _parse(current);
    final min = _parse(minimum);
    for (var i = 0; i < 3; i++) {
      if (cur[i] < min[i]) return true;
      if (cur[i] > min[i]) return false;
    }
    return false;
  }

  static List<int> _parse(String version) {
    final clean = version.split('+').first.split('-').first;
    final parts = clean.split('.');
    return List<int>.generate(
      3,
      (i) => i < parts.length ? (int.tryParse(parts[i]) ?? 0) : 0,
    );
  }
}

