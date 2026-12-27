import '../../../../core/result/result.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/audit_log.dart';
import '../repositories/audit_repository.dart';

/// Business service recording every staff action and querying paged logs.
class AuditService {
  const AuditService(this._repository);

  final AuditRepository _repository;

  FutureResult<Unit> logAction({
    required String actorId,
    required String actorRole,
    required String action,
    required String targetType,
    required String targetId,
    Map<String, dynamic> details = const {},
  }) =>
      _repository.writeLog(
        actorId: actorId,
        actorRole: actorRole,
        action: action,
        targetType: targetType,
        targetId: targetId,
        details: details,
      );

  FutureResult<PaginationState<AuditLog>> getAuditLogs({
    String? startAfterId,
  }) =>
      _repository.getLogs(
        limit: FirebaseConstants.pageAuditLogs,
        startAfterId: startAfterId,
      );
}

