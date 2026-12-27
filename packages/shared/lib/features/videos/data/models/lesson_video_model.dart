import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/lesson_video.dart';

part 'lesson_video_model.freezed.dart';
part 'lesson_video_model.g.dart';

VideoStatus _parseVideoStatus(String raw) => switch (raw) {
      FirebaseConstants.videoUploading => VideoStatus.uploading,
      FirebaseConstants.videoReady => VideoStatus.ready,
      FirebaseConstants.videoFailed => VideoStatus.failed,
      _ => VideoStatus.processing,
    };

@freezed
abstract class PendingVideoModel with _$PendingVideoModel {
  const PendingVideoModel._();

  const factory PendingVideoModel({
    required String videoId,
    required String status,
    String? error,
  }) = _PendingVideoModel;

  factory PendingVideoModel.fromJson(Map<String, dynamic> json) =>
      _$PendingVideoModelFromJson(json);

  PendingVideo toDomain() => PendingVideo(
        videoId: videoId,
        status: _parseVideoStatus(status),
        error: error,
      );
}

@freezed
abstract class LessonVideoModel with _$LessonVideoModel {
  const LessonVideoModel._();

  const factory LessonVideoModel({
    required String lessonId,
    @Default(FirebaseConstants.bunnyProvider) String provider,
    required String libraryId,
    required String videoId,
    @Default('') String hlsUrl,
    @Default('') String thumbnailUrl,
    @Default(0) int durationSec,
    required String status,
    String? error,
    PendingVideoModel? pendingVideo,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime uploadedAt,
    @Default('') String uploadedBy,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime updatedAt,
  }) = _LessonVideoModel;

  factory LessonVideoModel.fromJson(Map<String, dynamic> json) =>
      _$LessonVideoModelFromJson(json);

  LessonVideo toDomain() => LessonVideo(
        lessonId: lessonId,
        provider: provider,
        libraryId: libraryId,
        videoId: videoId,
        hlsUrl: hlsUrl,
        thumbnailUrl: thumbnailUrl,
        durationSec: durationSec,
        status: _parseVideoStatus(status),
        error: error,
        pendingVideo: pendingVideo?.toDomain(),
        uploadedAt: uploadedAt,
        uploadedBy: uploadedBy,
        updatedAt: updatedAt,
      );
}

