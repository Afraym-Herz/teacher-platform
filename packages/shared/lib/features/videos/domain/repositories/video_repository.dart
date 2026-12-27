import '../../../../core/result/result.dart';
import '../entities/lesson_video.dart';
import '../entities/watch_progress.dart';

/// Repository contract for `lessonVideos`, Bunny Stream uploads, and progress.
abstract interface class VideoRepository {
  FutureResult<LessonVideo?> getLessonVideo(String lessonId);
  FutureResult<Unit> saveLessonVideo(LessonVideo video);
  FutureResult<String> createBunnyVideo({
    required String libraryId,
    required String title,
  });
  FutureResult<Unit> uploadBunnyVideoFile({
    required String libraryId,
    required String videoId,
    required String filePath,
    void Function(double progress)? onProgress,
  });
  FutureResult<({int status, int durationSec, String hlsUrl, String thumbUrl})>
      fetchBunnyVideoStatus({
    required String libraryId,
    required String videoId,
  });
  FutureResult<Unit> deleteBunnyVideo({
    required String libraryId,
    required String videoId,
  });

  FutureResult<WatchProgress?> getProgress({
    required String uid,
    required String lessonId,
  });
  FutureResult<List<WatchProgress>> getProgressForLessons({
    required String uid,
    required List<String> lessonIds,
  });
  FutureResult<List<WatchProgress>> getContinueWatching({
    required String uid,
    int limit = 5,
  });
  FutureResult<Unit> saveProgress({
    required String uid,
    required String lessonId,
    required int lastPosition,
    required int watchedSeconds,
    required bool completed,
    required int viewCount,
  });
}

