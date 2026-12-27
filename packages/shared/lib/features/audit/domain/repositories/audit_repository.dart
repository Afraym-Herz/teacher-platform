import '../../../../core/result/result.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/audit_log.dart';

/// Repository contract for immutable staff audit trail entries.
abstract interface class AuditRepository {
  FutureResult<Unit> writeLog({
    required String actorId,
    required String actorRole,
    required String action,
    required String targetType,
    required String targetId,
    Map<String, dynamic> details = const {},
  });

  FutureResult<PaginationState<AuditLog>> getLogs({
    required int limit,
    String? startAfterId,
  });
}

