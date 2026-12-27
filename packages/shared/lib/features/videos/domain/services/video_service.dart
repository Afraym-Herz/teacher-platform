import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../entities/lesson_video.dart';
import '../entities/watch_progress.dart';
import '../logic/completion_logic.dart';
import '../logic/video_status_logic.dart';
import '../repositories/video_repository.dart';

/// Business service for video playback, phone upload, replace & progress.
class VideoService {
  const VideoService(this._repository);

  final VideoRepository _repository;

  /// Fetches ready video playback details for an unlocked student.
  FutureResult<LessonVideo> getPlayback(String lessonId) async {
    final res = await _repository.getLessonVideo(lessonId);
    return res.fold(
      Left.new,
      (video) {
        if (video == null || !video.isReady) {
          return Left(Failure.notFound('videos_status_processing'));
        }
        return Right(video);
      },
    );
  }

  /// Refreshes status from Bunny and promotes ready `pendingVideo` if present.
  FutureResult<LessonVideo?> refreshVideoStatus(String lessonId) async {
    final res = await _repository.getLessonVideo(lessonId);
    return res.fold(Left.new, (video) async {
      if (video == null) return const Right(null);
      final targetId = video.pendingVideo?.videoId ?? video.videoId;
      final statusRes = await _repository.fetchBunnyVideoStatus(
        libraryId: video.libraryId,
        videoId: targetId,
      );
      return statusRes.fold(Left.new, (info) async {
        final mapped = VideoStatusLogic.mapBunnyStatus(info.status);
        final now = DateTime.now().toUtc();
        if (video.pendingVideo != null && mapped == VideoStatus.ready) {
          final currentReady = LessonVideo(
            lessonId: video.lessonId,
            provider: video.provider,
            libraryId: video.libraryId,
            videoId: video.videoId,
            hlsUrl: video.hlsUrl,
            thumbnailUrl: video.thumbnailUrl,
            durationSec: video.durationSec,
            status: video.status,
            uploadedAt: video.uploadedAt,
            uploadedBy: video.uploadedBy,
            updatedAt: now,
            pendingVideo: PendingVideo(videoId: targetId, status: mapped),
          );
          final promoted = VideoStatusLogic.promotePending(
            current: currentReady,
            newHlsUrl: info.hlsUrl,
            newThumbnailUrl: info.thumbUrl,
            newDurationSec: info.durationSec,
            now: now,
          );
          await _repository.saveLessonVideo(promoted.promoted);
          await _repository.deleteBunnyVideo(
            libraryId: video.libraryId,
            videoId: promoted.oldVideoId,
          );
          return Right(promoted.promoted);
        }
        final updated = _withStatus(video, mapped, info, now);
        await _repository.saveLessonVideo(updated);
        return Right(updated);
      });
    });
  }

  /// Saves watch progress and computes completion at 90% real watched time.
  FutureResult<bool> saveProgress({
    required String uid,
    required String lessonId,
    required int lastPosition,
    required int watchedSeconds,
    required int durationSec,
    required int viewCount,
  }) async {
    final completed = CompletionLogic.isCompleted(
      watchedSeconds: watchedSeconds,
      durationSec: durationSec,
    );
    final res = await _repository.saveProgress(
      uid: uid,
      lessonId: lessonId,
      lastPosition: lastPosition,
      watchedSeconds: watchedSeconds,
      completed: completed,
      viewCount: viewCount,
    );
    return res.map((_) => completed);
  }

  FutureResult<List<WatchProgress>> getContinueWatching(String uid) =>
      _repository.getContinueWatching(uid: uid, limit: 5);

  FutureResult<List<WatchProgress>> getProgressForLessons(
    String uid,
    List<String> lessonIds,
  ) =>
      _repository.getProgressForLessons(uid: uid, lessonIds: lessonIds);

  LessonVideo _withStatus(
    LessonVideo v,
    VideoStatus status,
    ({int status, int durationSec, String hlsUrl, String thumbUrl}) info,
    DateTime now,
  ) {
    if (v.pendingVideo != null) {
      return LessonVideo(
        lessonId: v.lessonId,
        provider: v.provider,
        libraryId: v.libraryId,
        videoId: v.videoId,
        hlsUrl: v.hlsUrl,
        thumbnailUrl: v.thumbnailUrl,
        durationSec: v.durationSec,
        status: v.status,
        uploadedAt: v.uploadedAt,
        uploadedBy: v.uploadedBy,
        updatedAt: now,
        pendingVideo: PendingVideo(videoId: v.pendingVideo!.videoId, status: status),
      );
    }
    return LessonVideo(
      lessonId: v.lessonId,
      provider: FirebaseConstants.bunnyProvider,
      libraryId: v.libraryId,
      videoId: v.videoId,
      hlsUrl: info.hlsUrl.isEmpty ? v.hlsUrl : info.hlsUrl,
      thumbnailUrl: info.thumbUrl.isEmpty ? v.thumbnailUrl : info.thumbUrl,
      durationSec: info.durationSec > 0 ? info.durationSec : v.durationSec,
      status: status,
      uploadedAt: v.uploadedAt,
      uploadedBy: v.uploadedBy,
      updatedAt: now,
    );
  }
}

