import '../../../homework/domain/entities/homework_entities.dart';
import '../../../questions/domain/entities/question.dart';

enum ExamStatus { draft, published, graded }

enum ExamWindowState { upcoming, open, closed }

enum ExamSubmissionStatus { inProgress, submitted, needsReview, graded }

/// Pure Dart exam entity (`exams/{id}`). Window state is computed, not stored.
class Exam {
  const Exam({
    required this.id,
    required this.title,
    required this.startAt,
    required this.endAt,
    required this.durationMin,
    required this.shuffle,
    required this.totalPoints,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    this.description = '',
    this.gradedAt,
    this.gradedBy,
  });

  final String id;
  final String title;
  final String description;
  final DateTime startAt;
  final DateTime endAt;
  final int durationMin;
  final bool shuffle;
  final double totalPoints;
  final ExamStatus status;
  final DateTime? gradedAt;
  final String? gradedBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String createdBy;
}

/// Exam question (`exams/{id}/questions/{qId}`). Never contains answer/explanation.
class ExamQuestion {
  const ExamQuestion({
    required this.id,
    required this.order,
    required this.type,
    required this.text,
    required this.points,
    this.imagePath,
    this.options = const [],
  });

  final String id;
  final int order;
  final QuestionType type;
  final String text;
  final String? imagePath;
  final List<QuestionOption> options;
  final double points;
}

/// Staff-only exam answer key (`examKeys/{examId}`).
class ExamKey {
  const ExamKey({required this.examId, required this.answers});

  final String examId;
  final Map<String, Object?> answers;
}

/// Pure Dart exam submission (`examSubmissions/{examId}_{uid}`).
class ExamSubmission {
  const ExamSubmission({
    required this.id,
    required this.studentId,
    required this.examId,
    required this.startedAt,
    required this.status,
    required this.answers,
    this.autoScore,
    this.manualScore,
    this.finalScore,
    this.reviews = const {},
    this.submittedAt,
    this.gradedAt,
    this.gradedBy,
  });

  final String id;
  final String studentId;
  final String examId;
  final DateTime startedAt;
  final ExamSubmissionStatus status;
  final Map<String, Object?> answers;
  final double? autoScore;
  final double? manualScore;
  final double? finalScore;
  final Map<String, AnswerReview> reviews;
  final DateTime? submittedAt;
  final DateTime? gradedAt;
  final String? gradedBy;
}

/// Small local Hive marker written while an exam is active to catch app kills.
class ExamMarker {
  const ExamMarker({
    required this.examId,
    required this.submissionId,
    required this.startedAt,
  });

  final String examId;
  final String submissionId;
  final DateTime startedAt;
}

/// Progress snapshot emitted while running chunked `gradeExam`.
class GradingProgress {
  const GradingProgress({required this.done, required this.total});

  final int done;
  final int total;
}

