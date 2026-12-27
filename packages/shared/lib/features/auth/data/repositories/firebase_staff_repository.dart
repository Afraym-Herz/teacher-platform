import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/staff_member.dart';
import '../../domain/entities/staff_request.dart';
import '../../domain/repositories/staff_repository.dart';
import '../datasources/firebase_staff_datasource.dart';

class FirebaseStaffRepository implements StaffRepository {
  const FirebaseStaffRepository(this._datasource);

  final FirebaseStaffDatasource _datasource;

  @override
  Stream<StaffMember?> watchOwnStaff(String uid) =>
      _datasource.watchOwnStaff(uid).map((m) => m?.toDomain());

  @override
  Stream<StaffRequest?> watchOwnRequest(String uid) =>
      _datasource.watchOwnRequest(uid).map((m) => m?.toDomain());

  @override
  FutureResult<StaffMember?> getStaff(String uid) =>
      _guard(() async => (await _datasource.getStaff(uid))?.toDomain());

  @override
  FutureResult<List<StaffMember>> getAllStaff() => _guard(
        () async =>
            (await _datasource.getAllStaff()).map((m) => m.toDomain()).toList(),
      );

  @override
  FutureResult<List<StaffRequest>> getPendingRequests() => _guard(
        () async => (await _datasource.getPendingRequests())
            .map((m) => m.toDomain())
            .toList(),
      );

  @override
  FutureResult<StaffRequest> createStaffRequest({
    required String uid,
    required String name,
    required String email,
  }) =>
      _guard(() async {
        final model = await _datasource.createStaffRequest(
          uid: uid,
          name: name,
          email: email,
        );
        return model.toDomain();
      });

  @override
  FutureResult<StaffMember> approveAssistant({
    required String requestUid,
    required String name,
    required String approvedByUid,
  }) =>
      _guard(() async {
        final model = await _datasource.approveAssistant(
          requestUid: requestUid,
          name: name,
          approvedByUid: approvedByUid,
        );
        return model.toDomain();
      });

  @override
  FutureResult<Unit> removeStaff(String uid) => _guard(() async {
        await _datasource.removeStaff(uid);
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

