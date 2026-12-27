import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/firestore_parsers.dart';
import '../../../questions/data/models/question_model.dart';
import '../../../questions/domain/entities/question.dart';
import '../../domain/entities/homework_entities.dart';

part 'homework_models.freezed.dart';
part 'homework_models.g.dart';

@freezed
abstract class HomeworkModel with _$HomeworkModel {
  const HomeworkModel._();

  const factory HomeworkModel({
    required String id,
    required String lessonId,
    required String title,
    required String kind,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime dueAt,
    @Default(false) bool showAnswers,
    @Default(0.0) double totalPoints,
    required String status,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime updatedAt,
    @Default('') String createdBy,
    @JsonKey(fromJson: nullableDateTimeFromJson) DateTime? publishedAt,
  }) = _HomeworkModel;

  factory HomeworkModel.fromJson(Map<String, dynamic> json) =>
      _$HomeworkModelFromJson(json);

  Homework toDomain() => Homework(
        id: id,
        lessonId: lessonId,
        title: title,
        kind: kind == FirebaseConstants.kindRevision
            ? HomeworkKind.revision
            : HomeworkKind.homework,
        dueAt: dueAt,
        showAnswers: showAnswers,
        totalPoints: totalPoints,
        status: status == FirebaseConstants.statusPublished
            ? HomeworkStatus.published
            : HomeworkStatus.draft,
        createdAt: createdAt,
        updatedAt: updatedAt,
        createdBy: createdBy,
        publishedAt: publishedAt,
      );
}

@freezed
abstract class HomeworkQuestionModel with _$HomeworkQuestionModel {
  const HomeworkQuestionModel._();

  const factory HomeworkQuestionModel({
    required String id,
    @Default(0) int order,
    required String type,
    required String text,
    String? imagePath,
    @Default([]) List<QuestionOptionModel> options,
    @Default(1.0) double points,
    Object? answer,
    String? explanation,
  }) = _HomeworkQuestionModel;

  factory HomeworkQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$HomeworkQuestionModelFromJson(json);

  HomeworkQuestion toDomain() => HomeworkQuestion(
        id: id,
        order: order,
        type: switch (type) {
          'mcq' => QuestionType.mcq,
          'truefalse' => QuestionType.truefalse,
          _ => QuestionType.open,
        },
        text: text,
        imagePath: imagePath,
        options: options.map((o) => o.toDomain()).toList(),
        points: points,
        answer: answer,
        explanation: explanation,
      );
}

@freezed
abstract class AnswerReviewModel with _$AnswerReviewModel {
  const AnswerReviewModel._();

  const factory AnswerReviewModel({
    required double score,
    String? comment,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime reviewedAt,
    required String reviewedBy,
  }) = _AnswerReviewModel;

  factory AnswerReviewModel.fromJson(Map<String, dynamic> json) =>
      _$AnswerReviewModelFromJson(json);

  AnswerReview toDomain() => AnswerReview(
        score: score,
        comment: comment,
        reviewedAt: reviewedAt,
        reviewedBy: reviewedBy,
      );
}

@freezed
abstract class HomeworkSubmissionModel with _$HomeworkSubmissionModel {
  const HomeworkSubmissionModel._();

  const factory HomeworkSubmissionModel({
    required String id,
    required String studentId,
    required String homeworkId,
    required String status,
    @Default({}) Map<String, Object?> answers,
    @Default(0.0) double autoScore,
    double? manualScore,
    double? finalScore,
    @Default(false) bool scoreVerified,
    @Default({}) Map<String, AnswerReviewModel> reviews,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime submittedAt,
    @JsonKey(fromJson: nullableDateTimeFromJson) DateTime? gradedAt,
    String? gradedBy,
  }) = _HomeworkSubmissionModel;

  factory HomeworkSubmissionModel.fromJson(Map<String, dynamic> json) =>
      _$HomeworkSubmissionModelFromJson(json);

  HomeworkSubmission toDomain() => HomeworkSubmission(
        id: id,
        studentId: studentId,
        homeworkId: homeworkId,
        status: switch (status) {
          FirebaseConstants.statusNeedsReview => SubmissionStatus.needsReview,
          FirebaseConstants.statusGraded => SubmissionStatus.graded,
          _ => SubmissionStatus.submitted,
        },
        answers: answers,
        autoScore: autoScore,
        manualScore: manualScore,
        finalScore: finalScore,
        scoreVerified: scoreVerified,
        reviews: reviews.map((k, v) => MapEntry(k, v.toDomain())),
        submittedAt: submittedAt,
        gradedAt: gradedAt,
        gradedBy: gradedBy,
      );
}

@freezed
abstract class StudentDeadlineModel with _$StudentDeadlineModel {
  const StudentDeadlineModel._();

  const factory StudentDeadlineModel({
    required String homeworkId,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime dueAt,
    required String extendedBy,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime extendedAt,
  }) = _StudentDeadlineModel;

  factory StudentDeadlineModel.fromJson(Map<String, dynamic> json) =>
      _$StudentDeadlineModelFromJson(json);

  StudentDeadline toDomain() => StudentDeadline(
        homeworkId: homeworkId,
        dueAt: dueAt,
        extendedBy: extendedBy,
        extendedAt: extendedAt,
      );
}

