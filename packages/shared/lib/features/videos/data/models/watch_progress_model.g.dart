// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'watch_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WatchProgressModel _$WatchProgressModelFromJson(Map<String, dynamic> json) =>
    _WatchProgressModel(
      lessonId: json['lessonId'] as String,
      lastPosition: (json['lastPosition'] as num?)?.toInt() ?? 0,
      watchedSeconds: (json['watchedSeconds'] as num?)?.toInt() ?? 0,
      completed: json['completed'] as bool? ?? false,
      viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
      updatedAt: dateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$WatchProgressModelToJson(_WatchProgressModel instance) =>
    <String, dynamic>{
      'lessonId': instance.lessonId,
      'lastPosition': instance.lastPosition,
      'watchedSeconds': instance.watchedSeconds,
      'completed': instance.completed,
      'viewCount': instance.viewCount,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
