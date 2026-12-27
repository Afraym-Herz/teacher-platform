// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unlock_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UnlockCodeModel _$UnlockCodeModelFromJson(Map<String, dynamic> json) =>
    _UnlockCodeModel(
      codeHash: json['codeHash'] as String,
      targetId: json['targetId'] as String,
      status: json['status'] as String,
      batchId: json['batchId'] as String,
      createdAt: dateTimeFromJson(json['createdAt']),
      usedBy: json['usedBy'] as String?,
      usedAt: nullableDateTimeFromJson(json['usedAt']),
    );

Map<String, dynamic> _$UnlockCodeModelToJson(_UnlockCodeModel instance) =>
    <String, dynamic>{
      'codeHash': instance.codeHash,
      'targetId': instance.targetId,
      'status': instance.status,
      'batchId': instance.batchId,
      'createdAt': instance.createdAt.toIso8601String(),
      'usedBy': instance.usedBy,
      'usedAt': instance.usedAt?.toIso8601String(),
    };

_CodeBatchModel _$CodeBatchModelFromJson(Map<String, dynamic> json) =>
    _CodeBatchModel(
      id: json['id'] as String,
      targetId: json['targetId'] as String,
      count: (json['count'] as num).toInt(),
      note: json['note'] as String?,
      createdBy: json['createdBy'] as String,
      createdAt: dateTimeFromJson(json['createdAt']),
      revokedAt: nullableDateTimeFromJson(json['revokedAt']),
      revokedBy: json['revokedBy'] as String?,
    );

Map<String, dynamic> _$CodeBatchModelToJson(_CodeBatchModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'targetId': instance.targetId,
      'count': instance.count,
      'note': instance.note,
      'createdBy': instance.createdBy,
      'createdAt': instance.createdAt.toIso8601String(),
      'revokedAt': instance.revokedAt?.toIso8601String(),
      'revokedBy': instance.revokedBy,
    };

_LessonUnlockModel _$LessonUnlockModelFromJson(Map<String, dynamic> json) =>
    _LessonUnlockModel(
      lessonId: json['lessonId'] as String,
      codeId: json['codeId'] as String,
      source: json['source'] as String,
      unlockedAt: dateTimeFromJson(json['unlockedAt']),
    );

Map<String, dynamic> _$LessonUnlockModelToJson(_LessonUnlockModel instance) =>
    <String, dynamic>{
      'lessonId': instance.lessonId,
      'codeId': instance.codeId,
      'source': instance.source,
      'unlockedAt': instance.unlockedAt.toIso8601String(),
    };
