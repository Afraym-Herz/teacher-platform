import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../../../../core/services/csv_export_service.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/unlock_entities.dart';
import '../logic/code_logic.dart';
import '../repositories/unlock_repository.dart';

/// Business service for code generation, redemption, retry, grant & revoke.
class UnlockService {
  UnlockService({
    required this._repository,
    CodeLogic? codeLogic,
    CsvExportService? csvService,
    required this._logAudit,
    this.onUnlockGranted,
  })  : _codeLogic = codeLogic ?? CodeLogic(),
        _csvService = csvService ?? const CsvExportService();

  final UnlockRepository _repository;
  final CodeLogic _codeLogic;
  final CsvExportService _csvService;
  final Future<void> Function(String, String, String, Map<String, dynamic>) _logAudit;
  final Future<void> Function(String studentUid, String lessonId)? onUnlockGranted;

  /// Generates single-lesson codes, storing SHA-256 hashes only.
  FutureResult<GeneratedCodeBatch> generateCodes({
    required String lessonId,
    required int count,
    required String createdByUid,
    String? note,
  }) async {
    if (count <= 0 || count > 2000) {
      return Left(Failure.validation('error_validation'));
    }
    final generated = _codeLogic.generateUniqueCodes(count);
    final res = await _repository.createBatchWithHashedCodes(
      targetLessonId: lessonId,
      codeHashes: generated.map((e) => e.hash).toList(),
      createdByUid: createdByUid,
      note: note,
    );
    return res.fold(Left.new, (batch) async {
      await _logAudit('generateCodes', 'codeBatch', batch.id, {
        'lessonId': lessonId,
        'count': count,
      });
      return Right(GeneratedCodeBatch(
        batch: batch,
        plainCodes: generated.map((e) => e.plain).toList(),
      ));
    });
  }

  /// Pre-validates code state before running atomic redeem (handles lost-response retry).
  FutureResult<Unit> redeemCode({
    required String uid,
    required String lessonId,
    required String rawCode,
  }) async {
    if (!_codeLogic.isValidFormat(rawCode)) {
      return Left(Failure.validation('unlocks_code_not_found'));
    }
    final hash = _codeLogic.hashCodeString(rawCode);
    final codeRes = await _repository.getCodeByHash(hash);
    return codeRes.fold(Left.new, (code) async {
      if (code == null) return Left(Failure.notFound('unlocks_code_not_found'));
      if (code.targetId != lessonId) {
        return Left(Failure.validation('unlocks_code_wrong_lesson'));
      }
      if (code.status == UnlockCodeStatus.revoked) {
        return Left(Failure.conflict('unlocks_code_revoked'));
      }
      if (code.status == UnlockCodeStatus.used) {
        if (code.usedBy == uid) {
          return _repository.createUnlockOnly(
            uid: uid,
            lessonId: lessonId,
            codeHash: hash,
          );
        }
        return Left(Failure.conflict('unlocks_code_used'));
      }
      return _repository.redeemCodeAtomic(
        uid: uid,
        lessonId: lessonId,
        codeHash: hash,
      );
    });
  }

  FutureResult<int> revokeCodeBatch({
    required String batchId,
    required String revokedByUid,
  }) async {
    final res = await _repository.revokeBatchUnusedCodes(
      batchId: batchId,
      revokedByUid: revokedByUid,
    );
    await res.fold(
      (_) async {},
      (count) => _logAudit('revokeCodeBatch', 'codeBatch', batchId, {
        'revokedCount': count,
      }),
    );
    return res;
  }

  FutureResult<Unit> grantUnlock({
    required String studentUid,
    required String lessonId,
  }) async {
    final res = await _repository.grantUnlock(
      studentUid: studentUid,
      lessonId: lessonId,
    );
    await res.fold(
      (_) async {},
      (_) async {
        await _logAudit('grantUnlock', 'unlock', '${studentUid}_$lessonId', {});
        await onUnlockGranted?.call(studentUid, lessonId);
      },
    );
    return res;
  }

  FutureResult<Unit> revokeUnlock({
    required String studentUid,
    required String lessonId,
  }) async {
    final res = await _repository.revokeUnlock(
      studentUid: studentUid,
      lessonId: lessonId,
    );
    await res.fold(
      (_) async {},
      (_) => _logAudit('revokeUnlock', 'unlock', '${studentUid}_$lessonId', {}),
    );
    return res;
  }

  FutureResult<List<CodeBatch>> getBatches() => _repository.getBatches();

  FutureResult<List<UnlockCode>> getCodesForBatch({
    required String batchId,
    UnlockCodeStatus? status,
  }) =>
      _repository.getCodesForBatch(batchId: batchId, status: status);

  FutureResult<bool> isLessonUnlocked({
    required String uid,
    required String lessonId,
  }) =>
      _repository.isLessonUnlocked(uid: uid, lessonId: lessonId);

  FutureResult<PaginationState<LessonUnlock>> getMyUnlocks({
    required String uid,
    String? startAfterId,
  }) =>
      _repository.getMyUnlocks(
        uid: uid,
        limit: FirebaseConstants.pageMyVideos,
        startAfterId: startAfterId,
      );

  /// Generates UTF-8 BOM CSV for one-time code sheet export.
  String buildCodeSheetCsv({
    required String batchId,
    required String lessonTitle,
    required List<String> plainCodes,
  }) =>
      _csvService.encode(
        headers: const ['code', 'batch', 'lesson'],
        rows: plainCodes.map((c) => [c, batchId, lessonTitle]).toList(),
      );
}
