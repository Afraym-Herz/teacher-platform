// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionOptionModel _$QuestionOptionModelFromJson(Map<String, dynamic> json) =>
    _QuestionOptionModel(
      id: json['id'] as String,
      text: json['text'] as String,
    );

Map<String, dynamic> _$QuestionOptionModelToJson(
  _QuestionOptionModel instance,
) => <String, dynamic>{'id': instance.id, 'text': instance.text};

_QuestionModel _$QuestionModelFromJson(Map<String, dynamic> json) =>
    _QuestionModel(
      id: json['id'] as String,
      type: json['type'] as String,
      text: json['text'] as String,
      imagePath: json['imagePath'] as String?,
      options:
          (json['options'] as List<dynamic>?)
              ?.map(
                (e) => QuestionOptionModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      answer: json['answer'],
      explanation: json['explanation'] as String? ?? '',
      points: (json['points'] as num?)?.toDouble() ?? 1.0,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      createdAt: dateTimeFromJson(json['createdAt']),
      createdBy: json['createdBy'] as String? ?? '',
      updatedAt: dateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$QuestionModelToJson(_QuestionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'text': instance.text,
      'imagePath': instance.imagePath,
      'options': instance.options,
      'answer': instance.answer,
      'explanation': instance.explanation,
      'points': instance.points,
      'tags': instance.tags,
      'createdAt': instance.createdAt.toIso8601String(),
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
