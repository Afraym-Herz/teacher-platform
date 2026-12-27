import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/chunk_utils.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../domain/entities/lesson_video.dart';
import '../../domain/entities/watch_progress.dart';
import '../../domain/repositories/video_repository.dart';
import '../datasources/bunny_stream_datasource.dart';
import '../models/lesson_video_model.dart';
import '../models/watch_progress_model.dart';

class FirebaseVideoRepository implements VideoRepository {
  const FirebaseVideoRepository({
    required this._firestore,
    required BunnyStreamDatasource bunnyDatasource,
  })  : _bunny = bunnyDatasource;

  final FirebaseFirestore _firestore;
  final BunnyStreamDatasource _bunny;

  CollectionReference<Map<String, dynamic>> get _videos =>
      _firestore.collection(FirebaseConstants.lessonVideos);

  CollectionReference<Map<String, dynamic>> _progressCol(String uid) =>
      _firestore
          .collection(FirebaseConstants.users)
          .doc(uid)
          .collection(FirebaseConstants.progress);

  @override
  FutureResult<LessonVideo?> getLessonVideo(String lessonId) => _guard(() async {
        final s = await _videos.doc(lessonId).get();
        if (!s.exists || s.data() == null) return null;
        return LessonVideoModel.fromJson({...s.data()!, 'lessonId': s.id})
            .toDomain();
      });

  @override
  FutureResult<Unit> saveLessonVideo(LessonVideo video) => _guard(() async {
        await _videos.doc(video.lessonId).set({
          'provider': video.provider,
          'libraryId': video.libraryId,
          'videoId': video.videoId,
          'hlsUrl': video.hlsUrl,
          'thumbnailUrl': video.thumbnailUrl,
          'durationSec': video.durationSec,
          'status': video.status.name,
          'error': video.error,
          'pendingVideo': video.pendingVideo == null
              ? null
              : {
                  'videoId': video.pendingVideo!.videoId,
                  'status': video.pendingVideo!.status.name,
                  'error': video.pendingVideo!.error,
                },
          'uploadedAt': Timestamp.fromDate(video.uploadedAt),
          'uploadedBy': video.uploadedBy,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  @override
  FutureResult<String> createBunnyVideo({
    required String libraryId,
    required String title,
  }) =>
      _guard(() => _bunny.createVideo(libraryId, title));

  @override
  FutureResult<Unit> uploadBunnyVideoFile({
    required String libraryId,
    required String videoId,
    required String filePath,
    void Function(double progress)? onProgress,
  }) =>
      _guard(() async {
        onProgress?.call(0.0);
        await _bunny.uploadVideoFile(libraryId, videoId, filePath);
        onProgress?.call(1.0);
        return unit;
      });

  @override
  FutureResult<({int status, int durationSec, String hlsUrl, String thumbUrl})>
      fetchBunnyVideoStatus({
    required String libraryId,
    required String videoId,
  }) =>
          _guard(() => _bunny.fetchStatus(libraryId, videoId));

  @override
  FutureResult<Unit> deleteBunnyVideo({
    required String libraryId,
    required String videoId,
  }) =>
      _guard(() async {
        await _bunny.deleteVideo(libraryId, videoId);
        return unit;
      });

  @override
  FutureResult<WatchProgress?> getProgress({
    required String uid,
    required String lessonId,
  }) =>
      _guard(() async {
        final s = await _progressCol(uid).doc(lessonId).get();
        if (!s.exists || s.data() == null) return null;
        return WatchProgressModel.fromJson({...s.data()!, 'lessonId': s.id})
            .toDomain();
      });

  @override
  FutureResult<List<WatchProgress>> getProgressForLessons({
    required String uid,
    required List<String> lessonIds,
  }) =>
      _guard(() async {
        if (lessonIds.isEmpty) return [];
        final list = <WatchProgress>[];
        for (final c in ChunkUtils.chunk(lessonIds, FirebaseConstants.whereInChunkSize)) {
          final snap = await _progressCol(uid)
              .where(FieldPath.documentId, whereIn: c)
              .get();
          list.addAll(snap.docs.map((d) =>
              WatchProgressModel.fromJson({...d.data(), 'lessonId': d.id})
                  .toDomain()));
        }
        return list;
      });

  @override
  FutureResult<List<WatchProgress>> getContinueWatching({
    required String uid,
    int limit = 5,
  }) =>
      _guard(() async {
        final snap = await _progressCol(uid)
            .where('completed', isEqualTo: false)
            .orderBy('updatedAt', descending: true)
            .limit(limit)
            .get();
        return snap.docs
            .map((d) =>
                WatchProgressModel.fromJson({...d.data(), 'lessonId': d.id})
                    .toDomain())
            .toList();
      });

  @override
  FutureResult<Unit> saveProgress({
    required String uid,
    required String lessonId,
    required int lastPosition,
    required int watchedSeconds,
    required bool completed,
    required int viewCount,
  }) =>
      _guard(() async {
        await _progressCol(uid).doc(lessonId).set({
          'lastPosition': lastPosition,
          'watchedSeconds': watchedSeconds,
          'completed': completed,
          'viewCount': viewCount,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  FutureResult<T> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (error) {
      return Left(mapUnknownException(error));
    }
  }
}

