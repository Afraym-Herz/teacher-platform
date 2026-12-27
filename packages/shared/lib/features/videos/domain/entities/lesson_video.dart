/// Video processing lifecycle stored in `lessonVideos/{lessonId}.status`.
enum VideoStatus { uploading, processing, ready, failed }

/// Replacement video held until transcoding completes (`pendingVideo`).
class PendingVideo {
  const PendingVideo({
    required this.videoId,
    required this.status,
    this.error,
  });

  final String videoId;
  final VideoStatus status;
  final String? error;
}

/// Pure Dart video playback entity (`lessonVideos/{lessonId}`).
class LessonVideo {
  const LessonVideo({
    required this.lessonId,
    required this.provider,
    required this.libraryId,
    required this.videoId,
    required this.hlsUrl,
    required this.thumbnailUrl,
    required this.durationSec,
    required this.status,
    required this.uploadedAt,
    required this.uploadedBy,
    required this.updatedAt,
    this.error,
    this.pendingVideo,
  });

  final String lessonId;
  final String provider;
  final String libraryId;
  final String videoId;
  final String hlsUrl;
  final String thumbnailUrl;
  final int durationSec;
  final VideoStatus status;
  final String? error;
  final PendingVideo? pendingVideo;
  final DateTime uploadedAt;
  final String uploadedBy;
  final DateTime updatedAt;

  bool get isReady => status == VideoStatus.ready;
}

