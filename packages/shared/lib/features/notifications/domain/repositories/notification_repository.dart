import '../../../../core/result/result.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/notification_entities.dart';

/// Repository contract for announcements & chunked in-app notifications.
abstract interface class NotificationRepository {
  FutureResult<PaginationState<AppNotification>> getNotifications({
    required String uid,
    required int limit,
    String? startAfterId,
  });
  Stream<int> watchUnreadCount(String uid);
  FutureResult<Unit> markAsRead({
    required String uid,
    required String notificationId,
  });
  FutureResult<Unit> sendToStudent({
    required String uid,
    required String title,
    required String body,
    required NotificationType type,
    String? refId,
  });
  FutureResult<int> sendToAllStudentsChunked({
    required List<String> studentUids,
    required String title,
    required String body,
    required NotificationType type,
    String? refId,
  });

  FutureResult<List<Announcement>> getAnnouncements();
  FutureResult<Announcement> postAnnouncement({
    required String title,
    required String body,
    required String createdByUid,
  });
}

