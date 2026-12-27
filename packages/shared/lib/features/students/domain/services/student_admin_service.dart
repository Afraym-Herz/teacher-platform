import '../../../../core/result/result.dart';
import '../../../../core/services/csv_export_service.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../entities/student_admin_entities.dart';
import '../repositories/student_admin_repository.dart';

/// Business service for student management, suspension, deletion & CSV export.
class StudentAdminService {
  const StudentAdminService({
    required this._repository,
    this._csvService = const CsvExportService(),
    required this._logAudit,
  });

  final StudentAdminRepository _repository;
  final CsvExportService _csvService;
  final Future<void> Function(String, String, String, Map<String, dynamic>) _logAudit;

  FutureResult<PaginationState<AppUser>> getStudents({
    StudentStatus? statusFilter,
    String? startAfterId,
  }) =>
      _repository.getStudents(
        limit: FirebaseConstants.pageStudents,
        statusFilter: statusFilter,
        startAfterId: startAfterId,
      );

  FutureResult<List<String>> getAllActiveStudentUids() =>
      _repository.getAllActiveStudentUids();

  FutureResult<Unit> suspendStudent(String uid) async {
    final res = await _repository.setStudentStatus(
      studentUid: uid,
      status: StudentStatus.suspended,
    );
    await res.fold(
      (_) async {},
      (_) => _logAudit('suspendStudent', 'user', uid, {}),
    );
    return res;
  }

  FutureResult<Unit> reactivateStudent(String uid) async {
    final res = await _repository.setStudentStatus(
      studentUid: uid,
      status: StudentStatus.active,
    );
    await res.fold(
      (_) async {},
      (_) => _logAudit('reactivateStudent', 'user', uid, {}),
    );
    return res;
  }

  FutureResult<int> deleteStudentData(String uid) async {
    final res = await _repository.deleteStudentData(uid);
    await res.fold(
      (_) async {},
      (count) => _logAudit('deleteStudentData', 'user', uid, {
        'deletedDocs': count,
      }),
    );
    return res;
  }

  /// Generates UTF-8 BOM CSV compatible with Arabic Excel.
  String buildResultsCsv(List<ResultExportRow> rows) => _csvService.encode(
        headers: const [
          'studentName', 'course', 'assessment', 'kind',
          'score', 'maxPoints', 'status', 'submittedAt', 'gradedAt',
        ],
        rows: rows
            .map((r) => [
                  r.studentName,
                  r.courseTitle,
                  r.assessmentTitle,
                  r.kind,
                  r.score,
                  r.maxPoints,
                  r.status,
                  r.submittedAt.toIso8601String(),
                  r.gradedAt?.toIso8601String() ?? '',
                ])
            .toList(),
      );
}

