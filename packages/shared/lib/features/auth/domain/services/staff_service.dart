import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../entities/staff_member.dart';
import '../entities/staff_request.dart';
import '../repositories/staff_repository.dart';

/// Business service managing assistant activation requests and staff roles.
class StaffService {
  const StaffService({
    required this._repository,
    required this._logAudit,
  });

  final StaffRepository _repository;
  final Future<void> Function(
    String action,
    String targetType,
    String targetId,
    Map<String, dynamic> details,
  ) _logAudit;

  Stream<StaffMember?> watchOwnStaff(String uid) =>
      _repository.watchOwnStaff(uid);

  Stream<StaffRequest?> watchOwnRequest(String uid) =>
      _repository.watchOwnRequest(uid);

  FutureResult<List<StaffMember>> getAllStaff() => _repository.getAllStaff();

  FutureResult<List<StaffRequest>> getPendingRequests() =>
      _repository.getPendingRequests();

  FutureResult<StaffRequest> createStaffRequest({
    required String uid,
    required String name,
    required String email,
  }) {
    if (name.trim().isEmpty || email.trim().isEmpty) {
      return Future.value(Left(Failure.validation('error_validation')));
    }
    return _repository.createStaffRequest(
      uid: uid,
      name: name.trim(),
      email: email.trim(),
    );
  }

  FutureResult<StaffMember> approveAssistant({
    required String requestUid,
    required String name,
    required String approvedByUid,
  }) async {
    final result = await _repository.approveAssistant(
      requestUid: requestUid,
      name: name.trim(),
      approvedByUid: approvedByUid,
    );
    await result.fold(
      (_) async {},
      (member) => _logAudit('approveAssistant', 'staff', member.uid, {
        'role': member.role.name,
        'name': member.name,
      }),
    );
    return result;
  }

  FutureResult<Unit> removeStaff(String uid) async {
    final result = await _repository.removeStaff(uid);
    await result.fold(
      (_) async {},
      (_) => _logAudit('removeStaff', 'staff', uid, {}),
    );
    return result;
  }
}

