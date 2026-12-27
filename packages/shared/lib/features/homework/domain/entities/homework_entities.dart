import '../../../questions/domain/entities/question.dart';

enum HomeworkKind { homework, revision }

enum HomeworkStatus { draft, published }

enum SubmissionStatus { submitted, needsReview, graded }

/// Pure Dart homework or revision entity (`homeworks/{id}`).
class Homework {
  const Homework({
    required this.id,
    required this.lessonId,
    required this.title,
    required this.kind,
    required this.dueAt,
    required this.showAnswers,
    required this.totalPoints,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    this.publishedAt,
  });

  final String id;
  final String lessonId;
  final String title;
  final HomeworkKind kind;
  final DateTime dueAt;
  final bool showAnswers;
  final double totalPoints;
  final HomeworkStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String createdBy;
  final DateTime? publishedAt;

  bool get isRevision => kind == HomeworkKind.revision;
  bool get isPublished => status == HomeworkStatus.published;
}

/// Question inside `homeworks/{id}/questions/{qId}`.
/// Graded homework never carries `answer`/`explanation`; revision does.
class HomeworkQuestion {
  const HomeworkQuestion({
    required this.id,
    required this.order,
    required this.type,
    required this.text,
    required this.points,
    this.imagePath,
    this.options = const [],
    this.answer,
    this.explanation,
  });

  final String id;
  final int order;
  final QuestionType type;
  final String text;
  final String? imagePath;
  final List<QuestionOption> options;
  final double points;
  final Object? answer;
  final String? explanation;
}

/// Answer key stored at `homeworkKeys/{id}`.
class HomeworkKey {
  const HomeworkKey({
    required this.homeworkId,
    required this.answers,
    this.explanations = const {},
  });

  final String homeworkId;
  final Map<String, Object?> answers;
  final Map<String, String> explanations;
}

/// Per-question open-answer review entry stored in `reviews.{qId}`.
class AnswerReview {
  const AnswerReview({
    required this.score,
    required this.reviewedAt,
    required this.reviewedBy,
    this.comment,
  });

  final double score;
  final String? comment;
  final DateTime reviewedAt;
  final String reviewedBy;
}

/// Pure Dart submission entity (`homeworkSubmissions/{homeworkId}_{uid}`).
class HomeworkSubmission {
  const HomeworkSubmission({
    required this.id,
    required this.studentId,
    required this.homeworkId,
    required this.status,
    required this.answers,
    required this.autoScore,
    required this.scoreVerified,
    required this.submittedAt,
    this.manualScore,
    this.finalScore,
    this.reviews = const {},
    this.gradedAt,
    this.gradedBy,
  });

  final String id;
  final String studentId;
  final String homeworkId;
  final SubmissionStatus status;
  final Map<String, Object?> answers;
  final double autoScore;
  final double? manualScore;
  final double? finalScore;
  final bool scoreVerified;
  final Map<String, AnswerReview> reviews;
  final DateTime submittedAt;
  final DateTime? gradedAt;
  final String? gradedBy;
}

/// Per-student homework deadline extension (`users/{uid}/deadlines/{homeworkId}`).
class StudentDeadline {
  const StudentDeadline({
    required this.homeworkId,
    required this.dueAt,
    required this.extendedBy,
    required this.extendedAt,
  });

  final String homeworkId;
  final DateTime dueAt;
  final String extendedBy;
  final DateTime extendedAt;
}

/// Instant practice feedback returned in Revision mode (never stored).
class RevisionFeedback {
  const RevisionFeedback({
    required this.questionId,
    required this.isCorrect,
    required this.studentAnswer,
    required this.correctAnswer,
    required this.explanation,
  });

  final String questionId;
  final bool isCorrect;
  final Object? studentAnswer;
  final Object? correctAnswer;
  final String explanation;
}
