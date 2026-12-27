// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'homework_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomeworkModel _$HomeworkModelFromJson(Map<String, dynamic> json) =>
    _HomeworkModel(
      id: json['id'] as String,
      lessonId: json['lessonId'] as String,
      title: json['title'] as String,
      kind: json['kind'] as String,
      dueAt: dateTimeFromJson(json['dueAt']),
      showAnswers: json['showAnswers'] as bool? ?? false,
      totalPoints: (json['totalPoints'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String,
      createdAt: dateTimeFromJson(json['createdAt']),
      updatedAt: dateTimeFromJson(json['updatedAt']),
      createdBy: json['createdBy'] as String? ?? '',
      publishedAt: nullableDateTimeFromJson(json['publishedAt']),
    );

Map<String, dynamic> _$HomeworkModelToJson(_HomeworkModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lessonId': instance.lessonId,
      'title': instance.title,
      'kind': instance.kind,
      'dueAt': instance.dueAt.toIso8601String(),
      'showAnswers': instance.showAnswers,
      'totalPoints': instance.totalPoints,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'createdBy': instance.createdBy,
      'publishedAt': instance.publishedAt?.toIso8601String(),
    };

_HomeworkQuestionModel _$HomeworkQuestionModelFromJson(
  Map<String, dynamic> json,
) => _HomeworkQuestionModel(
  id: json['id'] as String,
  order: (json['order'] as num?)?.toInt() ?? 0,
  type: json['type'] as String,
  text: json['text'] as String,
  imagePath: json['imagePath'] as String?,
  options:
      (json['options'] as List<dynamic>?)
          ?.map((e) => QuestionOptionModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  points: (json['points'] as num?)?.toDouble() ?? 1.0,
  answer: json['answer'],
  explanation: json['explanation'] as String?,
);

Map<String, dynamic> _$HomeworkQuestionModelToJson(
  _HomeworkQuestionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'order': instance.order,
  'type': instance.type,
  'text': instance.text,
  'imagePath': instance.imagePath,
  'options': instance.options,
  'points': instance.points,
  'answer': instance.answer,
  'explanation': instance.explanation,
};

_AnswerReviewModel _$AnswerReviewModelFromJson(Map<String, dynamic> json) =>
    _AnswerReviewModel(
      score: (json['score'] as num).toDouble(),
      comment: json['comment'] as String?,
      reviewedAt: dateTimeFromJson(json['reviewedAt']),
      reviewedBy: json['reviewedBy'] as String,
    );

Map<String, dynamic> _$AnswerReviewModelToJson(_AnswerReviewModel instance) =>
    <String, dynamic>{
      'score': instance.score,
      'comment': instance.comment,
      'reviewedAt': instance.reviewedAt.toIso8601String(),
      'reviewedBy': instance.reviewedBy,
    };

_HomeworkSubmissionModel _$HomeworkSubmissionModelFromJson(
  Map<String, dynamic> json,
) => _HomeworkSubmissionModel(
  id: json['id'] as String,
  studentId: json['studentId'] as String,
  homeworkId: json['homeworkId'] as String,
  status: json['status'] as String,
  answers: json['answers'] as Map<String, dynamic>? ?? const {},
  autoScore: (json['autoScore'] as num?)?.toDouble() ?? 0.0,
  manualScore: (json['manualScore'] as num?)?.toDouble(),
  finalScore: (json['finalScore'] as num?)?.toDouble(),
  scoreVerified: json['scoreVerified'] as bool? ?? false,
  reviews:
      (json['reviews'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, AnswerReviewModel.fromJson(e as Map<String, dynamic>)),
      ) ??
      const {},
  submittedAt: dateTimeFromJson(json['submittedAt']),
  gradedAt: nullableDateTimeFromJson(json['gradedAt']),
  gradedBy: json['gradedBy'] as String?,
);

Map<String, dynamic> _$HomeworkSubmissionModelToJson(
  _HomeworkSubmissionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'studentId': instance.studentId,
  'homeworkId': instance.homeworkId,
  'status': instance.status,
  'answers': instance.answers,
  'autoScore': instance.autoScore,
  'manualScore': instance.manualScore,
  'finalScore': instance.finalScore,
  'scoreVerified': instance.scoreVerified,
  'reviews': instance.reviews,
  'submittedAt': instance.submittedAt.toIso8601String(),
  'gradedAt': instance.gradedAt?.toIso8601String(),
  'gradedBy': instance.gradedBy,
};

_StudentDeadlineModel _$StudentDeadlineModelFromJson(
  Map<String, dynamic> json,
) => _StudentDeadlineModel(
  homeworkId: json['homeworkId'] as String,
  dueAt: dateTimeFromJson(json['dueAt']),
  extendedBy: json['extendedBy'] as String,
  extendedAt: dateTimeFromJson(json['extendedAt']),
);

Map<String, dynamic> _$StudentDeadlineModelToJson(
  _StudentDeadlineModel instance,
) => <String, dynamic>{
  'homeworkId': instance.homeworkId,
  'dueAt': instance.dueAt.toIso8601String(),
  'extendedBy': instance.extendedBy,
  'extendedAt': instance.extendedAt.toIso8601String(),
};
