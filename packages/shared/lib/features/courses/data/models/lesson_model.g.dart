// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LessonAttachmentModel _$LessonAttachmentModelFromJson(
  Map<String, dynamic> json,
) => _LessonAttachmentModel(
  attachmentId: json['attachmentId'] as String,
  name: json['name'] as String,
  storagePath: json['storagePath'] as String,
  contentType: json['contentType'] as String? ?? 'application/pdf',
  size: (json['size'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$LessonAttachmentModelToJson(
  _LessonAttachmentModel instance,
) => <String, dynamic>{
  'attachmentId': instance.attachmentId,
  'name': instance.name,
  'storagePath': instance.storagePath,
  'contentType': instance.contentType,
  'size': instance.size,
};

_LessonModel _$LessonModelFromJson(Map<String, dynamic> json) => _LessonModel(
  id: json['id'] as String,
  courseId: json['courseId'] as String,
  title: json['title'] as String,
  order: (json['order'] as num?)?.toInt() ?? 0,
  durationSec: (json['durationSec'] as num?)?.toInt() ?? 0,
  thumbnail: json['thumbnail'] as String?,
  attachments:
      (json['attachments'] as List<dynamic>?)
          ?.map(
            (e) => LessonAttachmentModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  homeworkId: json['homeworkId'] as String?,
  prerequisiteLessonId: json['prerequisiteLessonId'] as String?,
  isPublished: json['isPublished'] as bool? ?? false,
  createdAt: dateTimeFromJson(json['createdAt']),
  updatedAt: dateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$LessonModelToJson(_LessonModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'courseId': instance.courseId,
      'title': instance.title,
      'order': instance.order,
      'durationSec': instance.durationSec,
      'thumbnail': instance.thumbnail,
      'attachments': instance.attachments,
      'homeworkId': instance.homeworkId,
      'prerequisiteLessonId': instance.prerequisiteLessonId,
      'isPublished': instance.isPublished,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
