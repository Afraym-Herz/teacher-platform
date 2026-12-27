enum NotificationType {
  homeworkGraded,
  examGraded,
  newHomework,
  newExam,
  announcement,
  unlock,
  system,
}

/// In-app notification stored at `notifications/{uid}/items/{id}`.
class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.read,
    required this.createdAt,
    this.refId,
  });

  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final String? refId;
  final bool read;
  final DateTime createdAt;
}

/// Class-wide announcement stored at `announcements/{id}`.
class Announcement {
  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.createdBy,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final String createdBy;
}

