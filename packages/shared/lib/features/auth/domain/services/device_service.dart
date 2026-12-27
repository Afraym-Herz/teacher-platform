import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../entities/app_user.dart';
import '../repositories/student_profile_repository.dart';

/// Business service enforcing student device binding and staff resets.
class DeviceService {
  const DeviceService({
    required this._profileRepository,
    required this._resolveDeviceId,
  });

  final StudentProfileRepository _profileRepository;
  final Future<String> Function() _resolveDeviceId;

  /// Binds the current device if unset, or fails with `DEVICE_MISMATCH`.
  FutureResult<Unit> registerOrVerifyDevice(AppUser profile) async {
    final currentId = await _resolveDeviceId();
    if (profile.deviceId == null) {
      return _profileRepository.registerDevice(
        uid: profile.uid,
        hashedDeviceId: currentId,
      );
    }
    if (profile.deviceId != currentId) {
      return Left(Failure.deviceMismatch());
    }
    return const Right(unit);
  }

  Stream<AppUser?> watchProfile(String uid) =>
      _profileRepository.watchProfile(uid);

  FutureResult<AppUser> createProfile({
    required String uid,
    required String name,
    required String phone,
    required String email,
  }) =>
      _profileRepository.createProfile(
        uid: uid,
        name: name.trim(),
        phone: phone.trim(),
        email: email.trim(),
      );

  FutureResult<Unit> updateProfile({
    required String uid,
    required String name,
    required String phone,
  }) =>
      _profileRepository.updateProfile(
        uid: uid,
        name: name.trim(),
        phone: phone.trim(),
      );

  /// Staff-only reset clearing `users/{uid}.deviceId`.
  FutureResult<Unit> resetDevice(String studentUid) =>
      _profileRepository.resetDevice(studentUid);
}
