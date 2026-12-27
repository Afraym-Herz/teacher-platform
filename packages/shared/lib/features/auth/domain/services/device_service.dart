import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../entities/app_user.dart';
import '../repositories/student_profile_repository.dart';

/// Business service enforcing student device binding and staff resets.
class DeviceService {
  const DeviceService({
    required this._profileRepository,
    required this._resolveDeviceId,
    this._logAudit,
  });

  final StudentProfileRepository _profileRepository;
  final Future<String> Function() _resolveDeviceId;
  final Future<void> Function(
    String action,
    String targetType,
    String targetId,
    Map<String, dynamic> details,
  )? _logAudit;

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

  FutureResult<AppUser?> getProfile(String uid) =>
      _profileRepository.getProfile(uid);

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
  FutureResult<Unit> resetDevice(String studentUid) async {
    final res = await _profileRepository.resetDevice(studentUid);
    await res.fold(
      (_) async {},
      (_) => _logAudit?.call('resetDevice', 'user', studentUid, {}),
    );
    return res;
  }
}
