/// Pure Dart watch progress entity (`users/{uid}/progress/{lessonId}`).
class WatchProgress {
  const WatchProgress({
    required this.lessonId,
    required this.lastPosition,
    required this.watchedSeconds,
    required this.completed,
    required this.viewCount,
    required this.updatedAt,
  });

  final String lessonId;
  final int lastPosition;
  final int watchedSeconds;
  final bool completed;
  final int viewCount;
  final DateTime updatedAt;
}

