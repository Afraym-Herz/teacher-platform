// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExamModel _$ExamModelFromJson(Map<String, dynamic> json) => _ExamModel(
  id: json['id'] as String,
  title: json['title'] as String,
  desc: json['desc'] as String? ?? '',
  startAt: dateTimeFromJson(json['startAt']),
  endAt: dateTimeFromJson(json['endAt']),
  durationMin: (json['durationMin'] as num).toInt(),
  shuffle: json['shuffle'] as bool? ?? false,
  totalPoints: (json['totalPoints'] as num?)?.toDouble() ?? 0.0,
  status: json['status'] as String,
  gradedAt: nullableDateTimeFromJson(json['gradedAt']),
  gradedBy: json['gradedBy'] as String?,
  createdAt: dateTimeFromJson(json['createdAt']),
  updatedAt: dateTimeFromJson(json['updatedAt']),
  createdBy: json['createdBy'] as String? ?? '',
);

Map<String, dynamic> _$ExamModelToJson(_ExamModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'desc': instance.desc,
      'startAt': instance.startAt.toIso8601String(),
      'endAt': instance.endAt.toIso8601String(),
      'durationMin': instance.durationMin,
      'shuffle': instance.shuffle,
      'totalPoints': instance.totalPoints,
      'status': instance.status,
      'gradedAt': instance.gradedAt?.toIso8601String(),
      'gradedBy': instance.gradedBy,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'createdBy': instance.createdBy,
    };

_ExamQuestionModel _$ExamQuestionModelFromJson(Map<String, dynamic> json) =>
    _ExamQuestionModel(
      id: json['id'] as String,
      order: (json['order'] as num?)?.toInt() ?? 0,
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
      points: (json['points'] as num?)?.toDouble() ?? 1.0,
    );

Map<String, dynamic> _$ExamQuestionModelToJson(_ExamQuestionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order': instance.order,
      'type': instance.type,
      'text': instance.text,
      'imagePath': instance.imagePath,
      'options': instance.options,
      'points': instance.points,
    };

_ExamSubmissionModel _$ExamSubmissionModelFromJson(Map<String, dynamic> json) =>
    _ExamSubmissionModel(
      id: json['id'] as String,
      studentId: json['studentId'] as String,
      examId: json['examId'] as String,
      startedAt: dateTimeFromJson(json['startedAt']),
      status: json['status'] as String,
      answers: json['answers'] as Map<String, dynamic>? ?? const {},
      autoScore: (json['autoScore'] as num?)?.toDouble(),
      manualScore: (json['manualScore'] as num?)?.toDouble(),
      finalScore: (json['finalScore'] as num?)?.toDouble(),
      reviews:
          (json['reviews'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              AnswerReviewModel.fromJson(e as Map<String, dynamic>),
            ),
          ) ??
          const {},
      submittedAt: nullableDateTimeFromJson(json['submittedAt']),
      gradedAt: nullableDateTimeFromJson(json['gradedAt']),
      gradedBy: json['gradedBy'] as String?,
    );

Map<String, dynamic> _$ExamSubmissionModelToJson(
  _ExamSubmissionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'studentId': instance.studentId,
  'examId': instance.examId,
  'startedAt': instance.startedAt.toIso8601String(),
  'status': instance.status,
  'answers': instance.answers,
  'autoScore': instance.autoScore,
  'manualScore': instance.manualScore,
  'finalScore': instance.finalScore,
  'reviews': instance.reviews,
  'submittedAt': instance.submittedAt?.toIso8601String(),
  'gradedAt': instance.gradedAt?.toIso8601String(),
  'gradedBy': instance.gradedBy,
};
