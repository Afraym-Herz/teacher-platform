import '../../../../core/result/result.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../../auth/domain/entities/app_user.dart';

/// Repository contract for teacher-side student management & batched deletion.
abstract interface class StudentAdminRepository {
  FutureResult<PaginationState<AppUser>> getStudents({
    required int limit,
    StudentStatus? statusFilter,
    String? startAfterId,
  });
  FutureResult<List<String>> getAllActiveStudentUids();
  FutureResult<Unit> setStudentStatus({
    required String studentUid,
    required StudentStatus status,
  });

  /// Deletes all Firestore records owned by [studentUid] in chunks of 400.
  /// Firebase Auth account must be removed manually in Firebase Console.
  FutureResult<int> deleteStudentData(String studentUid);
}

