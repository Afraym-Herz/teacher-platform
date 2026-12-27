import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/chunk_utils.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../domain/entities/unlock_entities.dart';
import '../../domain/repositories/unlock_repository.dart';
import '../models/unlock_models.dart';

class FirebaseUnlockRepository implements UnlockRepository {
  const FirebaseUnlockRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _codes =>
      _firestore.collection(FirebaseConstants.unlockCodes);

  CollectionReference<Map<String, dynamic>> get _batches =>
      _firestore.collection(FirebaseConstants.codeBatches);

  CollectionReference<Map<String, dynamic>> _unlocksCol(String uid) => _firestore
      .collection(FirebaseConstants.users)
      .doc(uid)
      .collection(FirebaseConstants.unlocks);

  @override
  FutureResult<UnlockCode?> getCodeByHash(String codeHash) => _guard(() async {
        final s = await _codes.doc(codeHash).get();
        if (!s.exists || s.data() == null) return null;
        return UnlockCodeModel.fromJson({...s.data()!, 'codeHash': s.id})
            .toDomain();
      });

  @override
  FutureResult<List<UnlockCode>> getCodesForBatch({
    required String batchId,
    UnlockCodeStatus? status,
  }) =>
      _guard(() async {
        Query<Map<String, dynamic>> q = _codes.where('batchId', isEqualTo: batchId);
        if (status != null) q = q.where('status', isEqualTo: status.name);
        final snap = await q.get();
        return snap.docs
            .map((d) => UnlockCodeModel.fromJson({...d.data(), 'codeHash': d.id})
                .toDomain())
            .toList();
      });

  @override
  FutureResult<List<CodeBatch>> getBatches() => _guard(() async {
        final snap = await _batches.orderBy('createdAt', descending: true).get();
        return snap.docs
            .map((d) =>
                CodeBatchModel.fromJson({...d.data(), 'id': d.id}).toDomain())
            .toList();
      });

  @override
  FutureResult<CodeBatch> createBatchWithHashedCodes({
    required String targetLessonId,
    required List<String> codeHashes,
    required String createdByUid,
    String? note,
  }) =>
      _guard(() async {
        final batchRef = _batches.doc();
        await batchRef.set({
          'targetId': targetLessonId,
          'count': codeHashes.length,
          'note': note,
          'createdBy': createdByUid,
          'createdAt': FieldValue.serverTimestamp(),
        });
        for (final chunk
            in ChunkUtils.chunk(codeHashes, FirebaseConstants.batchChunkSize)) {
          final wb = _firestore.batch();
          for (final hash in chunk) {
            wb.set(_codes.doc(hash), {
              'targetId': targetLessonId,
              'status': FirebaseConstants.codeUnused,
              'batchId': batchRef.id,
              'createdAt': FieldValue.serverTimestamp(),
            });
          }
          await wb.commit();
        }
        final snap = await batchRef.get();
        return CodeBatchModel.fromJson({...snap.data()!, 'id': snap.id})
            .toDomain();
      });

  @override
  FutureResult<int> revokeBatchUnusedCodes({
    required String batchId,
    required String revokedByUid,
  }) =>
      _guard(() async {
        final unused = await _codes
            .where('batchId', isEqualTo: batchId)
            .where('status', isEqualTo: FirebaseConstants.codeUnused)
            .get();
        for (final chunk
            in ChunkUtils.chunk(unused.docs, FirebaseConstants.batchChunkSize)) {
          final wb = _firestore.batch();
          for (final doc in chunk) {
            wb.update(doc.reference, {'status': FirebaseConstants.codeRevoked});
          }
          await wb.commit();
        }
        await _batches.doc(batchId).update({
          'revokedAt': FieldValue.serverTimestamp(),
          'revokedBy': revokedByUid,
        });
        return unused.docs.length;
      });

  @override
  FutureResult<Unit> redeemCodeAtomic({
    required String uid,
    required String lessonId,
    required String codeHash,
  }) =>
      _guard(() async {
        final wb = _firestore.batch();
        wb.update(_codes.doc(codeHash), {
          'status': FirebaseConstants.codeUsed,
          'usedBy': uid,
          'usedAt': FieldValue.serverTimestamp(),
        });
        wb.set(_unlocksCol(uid).doc(lessonId), {
          'codeId': codeHash,
          'source': FirebaseConstants.unlockSourceCode,
          'unlockedAt': FieldValue.serverTimestamp(),
        });
        await wb.commit();
        return unit;
      });

  @override
  FutureResult<Unit> createUnlockOnly({
    required String uid,
    required String lessonId,
    required String codeHash,
  }) =>
      _guard(() async {
        await _unlocksCol(uid).doc(lessonId).set({
          'codeId': codeHash,
          'source': FirebaseConstants.unlockSourceCode,
          'unlockedAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  @override
  FutureResult<Unit> grantUnlock({
    required String studentUid,
    required String lessonId,
  }) =>
      _guard(() async {
        await _unlocksCol(studentUid).doc(lessonId).set({
          'codeId': 'grant',
          'source': FirebaseConstants.unlockSourceGrant,
          'unlockedAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  @override
  FutureResult<Unit> revokeUnlock({
    required String studentUid,
    required String lessonId,
  }) =>
      _guard(() async {
        await _unlocksCol(studentUid).doc(lessonId).delete();
        return unit;
      });

  @override
  FutureResult<bool> isLessonUnlocked({
    required String uid,
    required String lessonId,
  }) =>
      _guard(() async => (await _unlocksCol(uid).doc(lessonId).get()).exists);

  @override
  FutureResult<PaginationState<LessonUnlock>> getMyUnlocks({
    required String uid,
    required int limit,
    String? startAfterId,
  }) =>
      _guard(() async {
        var q = _unlocksCol(uid).orderBy('unlockedAt', descending: true).limit(limit);
        if (startAfterId != null) {
          final c = await _unlocksCol(uid).doc(startAfterId).get();
          if (c.exists) q = q.startAfterDocument(c);
        }
        final snap = await q.get();
        final items = snap.docs
            .map((d) =>
                LessonUnlockModel.fromJson({...d.data(), 'lessonId': d.id})
                    .toDomain())
            .toList();
        return PaginationState(
          items: items,
          hasMore: snap.docs.length == limit,
          lastCursorId: snap.docs.isEmpty ? null : snap.docs.last.id,
        );
      });

  FutureResult<T> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (error) {
      return Left(mapUnknownException(error));
    }
  }
}

