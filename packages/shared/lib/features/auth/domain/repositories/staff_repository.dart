import '../../../../core/result/result.dart';
import '../entities/staff_member.dart';
import '../entities/staff_request.dart';

/// Repository contract for staff accounts and assistant activation requests.
abstract interface class StaffRepository {
  Stream<StaffMember?> watchOwnStaff(String uid);
  Stream<StaffRequest?> watchOwnRequest(String uid);
  FutureResult<StaffMember?> getStaff(String uid);
  FutureResult<List<StaffMember>> getAllStaff();
  FutureResult<List<StaffRequest>> getPendingRequests();
  FutureResult<StaffRequest> createStaffRequest({
    required String uid,
    required String name,
    required String email,
  });
  FutureResult<StaffMember> approveAssistant({
    required String requestUid,
    required String name,
    required String approvedByUid,
  });
  FutureResult<Unit> removeStaff(String uid);
}

