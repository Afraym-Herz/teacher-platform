import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/chunk_utils.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../domain/repositories/student_admin_repository.dart';

class FirebaseStudentAdminRepository implements StudentAdminRepository {
  const FirebaseStudentAdminRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection(FirebaseConstants.users);

  @override
  FutureResult<PaginationState<AppUser>> getStudents({
    required int limit,
    StudentStatus? statusFilter,
    String? startAfterId,
  }) =>
      _guard(() async {
        Query<Map<String, dynamic>> q = _users;
        if (statusFilter != null) {
          q = q.where('status', isEqualTo: statusFilter.name);
        }
        q = q.orderBy('name').limit(limit);
        if (startAfterId != null) {
          final c = await _users.doc(startAfterId).get();
          if (c.exists) q = q.startAfterDocument(c);
        }
        final snap = await q.get();
        return PaginationState(
          items: snap.docs
              .map((d) => UserModel.fromJson({...d.data(), 'uid': d.id}).toDomain())
              .toList(),
          hasMore: snap.docs.length == limit,
          lastCursorId: snap.docs.isEmpty ? null : snap.docs.last.id,
        );
      });

  @override
  FutureResult<List<String>> getAllActiveStudentUids() => _guard(() async {
        final snap = await _users
            .where('status', isEqualTo: FirebaseConstants.userActive)
            .get();
        return snap.docs.map((d) => d.id).toList();
      });

  @override
  FutureResult<Unit> setStudentStatus({
    required String studentUid,
    required StudentStatus status,
  }) =>
      _guard(() async {
        await _users.doc(studentUid).update({
          'status': status.name,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  @override
  FutureResult<int> deleteStudentData(String uid) => _guard(() async {
        final refs = <DocumentReference>[];
        final userRef = _users.doc(uid);
        for (final sub in [
          FirebaseConstants.unlocks,
          FirebaseConstants.progress,
          FirebaseConstants.deadlines,
        ]) {
          final snap = await userRef.collection(sub).get();
          refs.addAll(snap.docs.map((d) => d.reference));
        }
        final notifSnap = await _firestore
            .collection(FirebaseConstants.notifications)
            .doc(uid)
            .collection(FirebaseConstants.items)
            .get();
        refs.addAll(notifSnap.docs.map((d) => d.reference));
        for (final col in [
          FirebaseConstants.homeworkSubmissions,
          FirebaseConstants.examSubmissions,
        ]) {
          final snap = await _firestore
              .collection(col)
              .where('studentId', isEqualTo: uid)
              .get();
          refs.addAll(snap.docs.map((d) => d.reference));
        }
        refs.add(userRef);
        for (final chunk
            in ChunkUtils.chunk(refs, FirebaseConstants.batchChunkSize)) {
          final wb = _firestore.batch();
          for (final ref in chunk) {
            wb.delete(ref);
          }
          await wb.commit();
        }
        return refs.length;
      });

  FutureResult<T> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (error) {
      return Left(mapUnknownException(error));
    }
  }
}

