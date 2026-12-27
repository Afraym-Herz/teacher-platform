import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/student_profile_repository.dart';
import '../datasources/firebase_user_datasource.dart';

class FirebaseStudentProfileRepository implements StudentProfileRepository {
  const FirebaseStudentProfileRepository(this._datasource);

  final FirebaseUserDatasource _datasource;

  @override
  Stream<AppUser?> watchProfile(String uid) =>
      _datasource.watchProfile(uid).map((m) => m?.toDomain());

  @override
  FutureResult<AppUser?> getProfile(String uid) =>
      _guard(() async => (await _datasource.getProfile(uid))?.toDomain());

  @override
  FutureResult<AppUser> createProfile({
    required String uid,
    required String name,
    required String phone,
    required String email,
  }) =>
      _guard(() async {
        final model = await _datasource.createProfile(
          uid: uid,
          name: name,
          phone: phone,
          email: email,
        );
        return model.toDomain();
      });

  @override
  FutureResult<Unit> updateProfile({
    required String uid,
    required String name,
    required String phone,
  }) =>
      _guard(() async {
        await _datasource.updateProfile(uid: uid, name: name, phone: phone);
        return unit;
      });

  @override
  FutureResult<Unit> registerDevice({
    required String uid,
    required String hashedDeviceId,
  }) =>
      _guard(() async {
        await _datasource.registerDevice(
          uid: uid,
          hashedDeviceId: hashedDeviceId,
        );
        return unit;
      });

  @override
  FutureResult<Unit> resetDevice(String uid) => _guard(() async {
        await _datasource.resetDevice(uid);
        return unit;
      });

  FutureResult<T> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (error) {
      return Left(mapUnknownException(error));
    }
  }
}

