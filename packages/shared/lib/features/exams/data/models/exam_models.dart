import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/firestore_parsers.dart';
import '../../../homework/data/models/homework_models.dart';
import '../../../questions/data/models/question_model.dart';
import '../../../questions/domain/entities/question.dart';
import '../../domain/entities/exam_entities.dart';

part 'exam_models.freezed.dart';
part 'exam_models.g.dart';

@freezed
abstract class ExamModel with _$ExamModel {
  const ExamModel._();

  const factory ExamModel({
    required String id,
    required String title,
    @Default('') String desc,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime startAt,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime endAt,
    required int durationMin,
    @Default(false) bool shuffle,
    @Default(0.0) double totalPoints,
    required String status,
    @JsonKey(fromJson: nullableDateTimeFromJson) DateTime? gradedAt,
    String? gradedBy,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime updatedAt,
    @Default('') String createdBy,
  }) = _ExamModel;

  factory ExamModel.fromJson(Map<String, dynamic> json) =>
      _$ExamModelFromJson(json);

  Exam toDomain() => Exam(
        id: id,
        title: title,
        description: desc,
        startAt: startAt,
        endAt: endAt,
        durationMin: durationMin,
        shuffle: shuffle,
        totalPoints: totalPoints,
        status: switch (status) {
          FirebaseConstants.statusPublished => ExamStatus.published,
          FirebaseConstants.statusGraded => ExamStatus.graded,
          _ => ExamStatus.draft,
        },
        gradedAt: gradedAt,
        gradedBy: gradedBy,
        createdAt: createdAt,
        updatedAt: updatedAt,
        createdBy: createdBy,
      );
}

@freezed
abstract class ExamQuestionModel with _$ExamQuestionModel {
  const ExamQuestionModel._();

  const factory ExamQuestionModel({
    required String id,
    @Default(0) int order,
    required String type,
    required String text,
    String? imagePath,
    @Default([]) List<QuestionOptionModel> options,
    @Default(1.0) double points,
  }) = _ExamQuestionModel;

  factory ExamQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$ExamQuestionModelFromJson(json);

  ExamQuestion toDomain() => ExamQuestion(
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
      );
}

@freezed
abstract class ExamSubmissionModel with _$ExamSubmissionModel {
  const ExamSubmissionModel._();

  const factory ExamSubmissionModel({
    required String id,
    required String studentId,
    required String examId,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime startedAt,
    required String status,
    @Default({}) Map<String, Object?> answers,
    double? autoScore,
    double? manualScore,
    double? finalScore,
    @Default({}) Map<String, AnswerReviewModel> reviews,
    @JsonKey(fromJson: nullableDateTimeFromJson) DateTime? submittedAt,
    @JsonKey(fromJson: nullableDateTimeFromJson) DateTime? gradedAt,
    String? gradedBy,
  }) = _ExamSubmissionModel;

  factory ExamSubmissionModel.fromJson(Map<String, dynamic> json) =>
      _$ExamSubmissionModelFromJson(json);

  ExamSubmission toDomain() => ExamSubmission(
        id: id,
        studentId: studentId,
        examId: examId,
        startedAt: startedAt,
        status: switch (status) {
          FirebaseConstants.statusSubmitted => ExamSubmissionStatus.submitted,
          FirebaseConstants.statusNeedsReview =>
            ExamSubmissionStatus.needsReview,
          FirebaseConstants.statusGraded => ExamSubmissionStatus.graded,
          _ => ExamSubmissionStatus.inProgress,
        },
        answers: answers,
        autoScore: autoScore,
        manualScore: manualScore,
        finalScore: finalScore,
        reviews: reviews.map((k, v) => MapEntry(k, v.toDomain())),
        submittedAt: submittedAt,
        gradedAt: gradedAt,
        gradedBy: gradedBy,
      );
}

