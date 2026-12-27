// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_video_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PendingVideoModel _$PendingVideoModelFromJson(Map<String, dynamic> json) =>
    _PendingVideoModel(
      videoId: json['videoId'] as String,
      status: json['status'] as String,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$PendingVideoModelToJson(_PendingVideoModel instance) =>
    <String, dynamic>{
      'videoId': instance.videoId,
      'status': instance.status,
      'error': instance.error,
    };

_LessonVideoModel _$LessonVideoModelFromJson(Map<String, dynamic> json) =>
    _LessonVideoModel(
      lessonId: json['lessonId'] as String,
      provider: json['provider'] as String? ?? FirebaseConstants.bunnyProvider,
      libraryId: json['libraryId'] as String,
      videoId: json['videoId'] as String,
      hlsUrl: json['hlsUrl'] as String? ?? '',
      thumbnailUrl: json['thumbnailUrl'] as String? ?? '',
      durationSec: (json['durationSec'] as num?)?.toInt() ?? 0,
      status: json['status'] as String,
      error: json['error'] as String?,
      pendingVideo: json['pendingVideo'] == null
          ? null
          : PendingVideoModel.fromJson(
              json['pendingVideo'] as Map<String, dynamic>,
            ),
      uploadedAt: dateTimeFromJson(json['uploadedAt']),
      uploadedBy: json['uploadedBy'] as String? ?? '',
      updatedAt: dateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$LessonVideoModelToJson(_LessonVideoModel instance) =>
    <String, dynamic>{
      'lessonId': instance.lessonId,
      'provider': instance.provider,
      'libraryId': instance.libraryId,
      'videoId': instance.videoId,
      'hlsUrl': instance.hlsUrl,
      'thumbnailUrl': instance.thumbnailUrl,
      'durationSec': instance.durationSec,
      'status': instance.status,
      'error': instance.error,
      'pendingVideo': instance.pendingVideo,
      'uploadedAt': instance.uploadedAt.toIso8601String(),
      'uploadedBy': instance.uploadedBy,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
