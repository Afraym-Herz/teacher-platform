import '../entities/lesson_video.dart';

/// Pure Dart Bunny status mapper & pending-video promotion logic.
abstract final class VideoStatusLogic {
  /// Maps Bunny Stream numeric status codes to [VideoStatus].
  /// 0-2 = processing/encoding, 3-4 = ready/resolution finished, 5+ = failed.
  static VideoStatus mapBunnyStatus(int bunnyStatus) => switch (bunnyStatus) {
        3 || 4 => VideoStatus.ready,
        5 || 6 => VideoStatus.failed,
        _ => VideoStatus.processing,
      };

  /// Returns true when a replacement [pending] video is ready to promote.
  static bool shouldPromotePending(LessonVideo video) =>
      video.pendingVideo?.status == VideoStatus.ready;

  /// Promotes `pendingVideo` into the primary fields, returning the old ID.
  static ({LessonVideo promoted, String oldVideoId}) promotePending({
    required LessonVideo current,
    required String newHlsUrl,
    required String newThumbnailUrl,
    required int newDurationSec,
    required DateTime now,
  }) {
    final pending = current.pendingVideo!;
    final oldId = current.videoId;
    final promoted = LessonVideo(
      lessonId: current.lessonId,
      provider: current.provider,
      libraryId: current.libraryId,
      videoId: pending.videoId,
      hlsUrl: newHlsUrl,
      thumbnailUrl: newThumbnailUrl,
      durationSec: newDurationSec,
      status: VideoStatus.ready,
      uploadedAt: now,
      uploadedBy: current.uploadedBy,
      updatedAt: now,
      pendingVideo: null,
    );
    return (promoted: promoted, oldVideoId: oldId);
  }
}

