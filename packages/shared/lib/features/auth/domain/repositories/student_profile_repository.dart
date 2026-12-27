import '../../../../core/result/result.dart';
import '../entities/app_user.dart';

/// Repository contract for student profiles (`users/{uid}`) and device lock.
abstract interface class StudentProfileRepository {
  Stream<AppUser?> watchProfile(String uid);
  FutureResult<AppUser?> getProfile(String uid);
  FutureResult<AppUser> createProfile({
    required String uid,
    required String name,
    required String phone,
    required String email,
  });
  FutureResult<Unit> updateProfile({
    required String uid,
    required String name,
    required String phone,
  });
  FutureResult<Unit> registerDevice({
    required String uid,
    required String hashedDeviceId,
  });
  FutureResult<Unit> resetDevice(String uid);
}

