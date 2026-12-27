import '../../../../core/result/result.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/notification_entities.dart';
import '../repositories/notification_repository.dart';

/// Business service for announcements and chunked in-app notifications (no push in MVP).
class NotificationService {
  const NotificationService({
    required this._repository,
    required this._logAudit,
  });

  final NotificationRepository _repository;
  final Future<void> Function(String, String, String, Map<String, dynamic>) _logAudit;

  FutureResult<PaginationState<AppNotification>> getNotifications({
    required String uid,
    String? startAfterId,
  }) =>
      _repository.getNotifications(
        uid: uid,
        limit: FirebaseConstants.pageNotifications,
        startAfterId: startAfterId,
      );

  Stream<int> watchUnreadCount(String uid) => _repository.watchUnreadCount(uid);

  FutureResult<Unit> markNotificationRead({
    required String uid,
    required String notificationId,
  }) =>
      _repository.markAsRead(uid: uid, notificationId: notificationId);

  FutureResult<Unit> sendToStudent({
    required String uid,
    required String title,
    required String body,
    required NotificationType type,
    String? refId,
  }) =>
      _repository.sendToStudent(
        uid: uid,
        title: title,
        body: body,
        type: type,
        refId: refId,
      );

  FutureResult<int> fanOutToStudents({
    required List<String> studentUids,
    required String title,
    required String body,
    required NotificationType type,
    String? refId,
  }) =>
      _repository.sendToAllStudentsChunked(
        studentUids: studentUids,
        title: title,
        body: body,
        type: type,
        refId: refId,
      );

  FutureResult<List<Announcement>> getAnnouncements() =>
      _repository.getAnnouncements();

  FutureResult<Announcement> postAnnouncement({
    required String title,
    required String body,
    required String createdByUid,
    List<String> notifyStudentUids = const [],
  }) async {
    final res = await _repository.postAnnouncement(
      title: title.trim(),
      body: body.trim(),
      createdByUid: createdByUid,
    );
    return res.fold(Left.new, (ann) async {
      await _logAudit('postAnnouncement', 'announcement', ann.id, {
        'title': ann.title,
      });
      if (notifyStudentUids.isNotEmpty) {
        await _repository.sendToAllStudentsChunked(
          studentUids: notifyStudentUids,
          title: ann.title,
          body: ann.body,
          type: NotificationType.announcement,
          refId: ann.id,
        );
      }
      return Right(ann);
    });
  }
}

