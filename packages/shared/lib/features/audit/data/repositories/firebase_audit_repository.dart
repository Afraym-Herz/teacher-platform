import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../domain/entities/audit_log.dart';
import '../../domain/repositories/audit_repository.dart';
import '../models/audit_log_model.dart';

class FirebaseAuditRepository implements AuditRepository {
  const FirebaseAuditRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _col =>
      _firestore.collection(FirebaseConstants.auditLogs);

  @override
  FutureResult<Unit> writeLog({
    required String actorId,
    required String actorRole,
    required String action,
    required String targetType,
    required String targetId,
    Map<String, dynamic> details = const {},
  }) async {
    try {
      await _col.add({
        'actorId': actorId,
        'actorRole': actorRole,
        'action': action,
        'targetType': targetType,
        'targetId': targetId,
        'at': FieldValue.serverTimestamp(),
        'details': details,
      });
      return const Right(unit);
    } catch (error) {
      return Left(mapUnknownException(error));
    }
  }

  @override
  FutureResult<PaginationState<AuditLog>> getLogs({
    required int limit,
    String? startAfterId,
  }) async {
    try {
      var query = _col.orderBy('at', descending: true).limit(limit);
      if (startAfterId != null) {
        final cursor = await _col.doc(startAfterId).get();
        if (cursor.exists) query = query.startAfterDocument(cursor);
      }
      final snap = await query.get();
      final items = snap.docs
          .map((d) => AuditLogModel.fromJson({...d.data(), 'id': d.id}).toDomain())
          .toList();
      return Right(
        PaginationState(
          items: items,
          hasMore: snap.docs.length == limit,
          lastCursorId: snap.docs.isEmpty ? null : snap.docs.last.id,
        ),
      );
    } catch (error) {
      return Left(mapUnknownException(error));
    }
  }
}

