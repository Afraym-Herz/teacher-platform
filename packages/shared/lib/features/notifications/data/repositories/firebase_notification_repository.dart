import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/chunk_utils.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../domain/entities/notification_entities.dart';
import '../../domain/repositories/notification_repository.dart';
import '../models/notification_models.dart';

class FirebaseNotificationRepository implements NotificationRepository {
  const FirebaseNotificationRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _items(String uid) => _firestore
      .collection(FirebaseConstants.notifications)
      .doc(uid)
      .collection(FirebaseConstants.items);

  CollectionReference<Map<String, dynamic>> get _announcements =>
      _firestore.collection(FirebaseConstants.announcements);

  @override
  FutureResult<PaginationState<AppNotification>> getNotifications({
    required String uid,
    required int limit,
    String? startAfterId,
  }) =>
      _guard(() async {
        var q = _items(uid).orderBy('createdAt', descending: true).limit(limit);
        if (startAfterId != null) {
          final c = await _items(uid).doc(startAfterId).get();
          if (c.exists) q = q.startAfterDocument(c);
        }
        final snap = await q.get();
        return PaginationState(
          items: snap.docs
              .map((d) =>
                  AppNotificationModel.fromJson({...d.data(), 'id': d.id})
                      .toDomain())
              .toList(),
          hasMore: snap.docs.length == limit,
          lastCursorId: snap.docs.isEmpty ? null : snap.docs.last.id,
        );
      });

  @override
  Stream<int> watchUnreadCount(String uid) => _items(uid)
      .where('read', isEqualTo: false)
      .snapshots()
      .map((s) => s.docs.length);

  @override
  FutureResult<Unit> markAsRead({
    required String uid,
    required String notificationId,
  }) =>
      _guard(() async {
        await _items(uid).doc(notificationId).update({'read': true});
        return unit;
      });

  @override
  FutureResult<Unit> sendToStudent({
    required String uid,
    required String title,
    required String body,
    required NotificationType type,
    String? refId,
  }) =>
      _guard(() async {
        await _items(uid).add({
          'title': title,
          'body': body,
          'type': type.name,
          'refId': refId,
          'read': false,
          'createdAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  @override
  FutureResult<int> sendToAllStudentsChunked({
    required List<String> studentUids,
    required String title,
    required String body,
    required NotificationType type,
    String? refId,
  }) =>
      _guard(() async {
        for (final chunk
            in ChunkUtils.chunk(studentUids, FirebaseConstants.batchChunkSize)) {
          final wb = _firestore.batch();
          for (final uid in chunk) {
            wb.set(_items(uid).doc(), {
              'title': title,
              'body': body,
              'type': type.name,
              'refId': refId,
              'read': false,
              'createdAt': FieldValue.serverTimestamp(),
            });
          }
          await wb.commit();
        }
        return studentUids.length;
      });

  @override
  FutureResult<List<Announcement>> getAnnouncements() => _guard(() async {
        final snap =
            await _announcements.orderBy('createdAt', descending: true).get();
        return snap.docs
            .map((d) =>
                AnnouncementModel.fromJson({...d.data(), 'id': d.id}).toDomain())
            .toList();
      });

  @override
  FutureResult<Announcement> postAnnouncement({
    required String title,
    required String body,
    required String createdByUid,
  }) =>
      _guard(() async {
        final ref = await _announcements.add({
          'title': title,
          'body': body,
          'createdBy': createdByUid,
          'createdAt': FieldValue.serverTimestamp(),
        });
        final snap = await ref.get();
        return AnnouncementModel.fromJson({...snap.data()!, 'id': snap.id})
            .toDomain();
      });

  FutureResult<T> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (error) {
      return Left(mapUnknownException(error));
    }
  }
}

