import '../../../../core/result/result.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/unlock_entities.dart';

/// Repository contract for unlock codes, batches, redeem, grant, and revoke.
abstract interface class UnlockRepository {
  FutureResult<UnlockCode?> getCodeByHash(String codeHash);
  FutureResult<List<UnlockCode>> getCodesForBatch({
    required String batchId,
    UnlockCodeStatus? status,
  });
  FutureResult<List<CodeBatch>> getBatches();
  FutureResult<CodeBatch> createBatchWithHashedCodes({
    required String targetLessonId,
    required List<String> codeHashes,
    required String createdByUid,
    String? note,
  });
  FutureResult<int> revokeBatchUnusedCodes({
    required String batchId,
    required String revokedByUid,
  });

  /// Executes atomic batch: mark code used + create `users/{uid}/unlocks/{lessonId}`.
  FutureResult<Unit> redeemCodeAtomic({
    required String uid,
    required String lessonId,
    required String codeHash,
  });

  /// Retry helper when the code update succeeded earlier but unlock creation dropped.
  FutureResult<Unit> createUnlockOnly({
    required String uid,
    required String lessonId,
    required String codeHash,
  });

  FutureResult<Unit> grantUnlock({
    required String studentUid,
    required String lessonId,
  });
  FutureResult<Unit> revokeUnlock({
    required String studentUid,
    required String lessonId,
  });
  FutureResult<bool> isLessonUnlocked({
    required String uid,
    required String lessonId,
  });
  FutureResult<PaginationState<LessonUnlock>> getMyUnlocks({
    required String uid,
    required int limit,
    String? startAfterId,
  });
}

