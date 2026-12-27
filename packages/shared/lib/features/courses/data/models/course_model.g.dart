// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CourseModel _$CourseModelFromJson(Map<String, dynamic> json) => _CourseModel(
  id: json['id'] as String,
  title: json['title'] as String,
  desc: json['desc'] as String? ?? '',
  thumbnail: json['thumbnail'] as String?,
  order: (json['order'] as num?)?.toInt() ?? 0,
  isPublished: json['isPublished'] as bool? ?? false,
  createdAt: dateTimeFromJson(json['createdAt']),
  updatedAt: dateTimeFromJson(json['updatedAt']),
  createdBy: json['createdBy'] as String? ?? '',
);

Map<String, dynamic> _$CourseModelToJson(_CourseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'desc': instance.desc,
      'thumbnail': instance.thumbnail,
      'order': instance.order,
      'isPublished': instance.isPublished,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'createdBy': instance.createdBy,
    };
