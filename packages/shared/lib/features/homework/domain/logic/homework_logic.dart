import '../entities/homework_entities.dart';

/// Pure Dart homework deadline calculation (supports per-student extensions).
abstract final class HomeworkDeadlineLogic {
  /// Returns per-student extended deadline when present, else homework `dueAt`.
  static DateTime effectiveDueAt({
    required Homework homework,
    StudentDeadline? studentDeadline,
  }) =>
      studentDeadline?.dueAt ?? homework.dueAt;

  /// Returns true when [now] is at or before the effective due date.
  static bool canSubmit({
    required DateTime now,
    required Homework homework,
    StudentDeadline? studentDeadline,
  }) {
    if (!homework.isPublished || homework.isRevision) return false;
    final due = effectiveDueAt(
      homework: homework,
      studentDeadline: studentDeadline,
    );
    return !now.isAfter(due);
  }

  /// Deterministic submission ID guaranteeing one latest attempt per student.
  static String submissionId(String homeworkId, String studentUid) =>
      '${homeworkId}_$studentUid';
}

/// Pure Dart instant practice feedback builder for Revision mode.
abstract final class RevisionLogic {
  static RevisionFeedback checkAnswer({
    required HomeworkQuestion question,
    required Object? studentAnswer,
  }) {
    final isCorrect =
        question.answer != null && studentAnswer == question.answer;
    return RevisionFeedback(
      questionId: question.id,
      isCorrect: isCorrect,
      studentAnswer: studentAnswer,
      correctAnswer: question.answer,
      explanation: question.explanation ?? '',
    );
  }
}

