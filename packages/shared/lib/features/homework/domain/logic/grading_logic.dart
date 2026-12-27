import '../../../questions/domain/entities/question.dart';
import '../entities/homework_entities.dart';

/// Pure Dart grading engine shared by homework instant grading, Recalculate,
/// open-answer reviews, and chunked exam grading.
abstract final class GradingLogic {
  /// Sums custom points across all questions.
  static double computeTotalPoints(List<({double points})> questions) =>
      questions.fold<double>(0.0, (sum, q) => sum + q.points);

  /// Scores objective (MCQ / TrueFalse) answers by stable option id or bool.
  static double computeAutoScore({
    required List<({String id, QuestionType type, double points})> questions,
    required Map<String, Object?> studentAnswers,
    required Map<String, Object?> answerKeys,
  }) {
    var score = 0.0;
    for (final q in questions) {
      if (q.type == QuestionType.open) continue;
      final expected = answerKeys[q.id];
      final actual = studentAnswers[q.id];
      if (expected != null && actual == expected) {
        score += q.points;
      }
    }
    return score;
  }

  /// Returns open question IDs requiring manual staff review.
  static List<String> openQuestionIds(
    List<({String id, QuestionType type})> questions,
  ) =>
      questions
          .where((q) => q.type == QuestionType.open)
          .map((q) => q.id)
          .toList();

  /// Returns true when every open question has a saved review entry.
  static bool canFinishReview({
    required List<String> openQuestionIds,
    required Map<String, AnswerReview> reviews,
  }) =>
      openQuestionIds.every(reviews.containsKey);

  /// Counts reviewed vs total open questions for Queue progress (`n / total`).
  static ({int reviewed, int total}) reviewProgress({
    required List<String> openQuestionIds,
    required Map<String, AnswerReview> reviews,
  }) {
    final done = openQuestionIds.where(reviews.containsKey).length;
    return (reviewed: done, total: openQuestionIds.length);
  }

  /// Computes sum of saved manual review scores.
  static double computeManualScore(Map<String, AnswerReview> reviews) =>
      reviews.values.fold<double>(0.0, (sum, r) => sum + r.score);

  /// Computes final score (`autoScore + manualScore`).
  static double computeFinalScore({
    required double autoScore,
    required Map<String, AnswerReview> reviews,
  }) =>
      autoScore + computeManualScore(reviews);

  /// Validates a single open-answer review score within `[0..maxPoints]`.
  static bool isValidReviewScore({
    required double score,
    required double maxPoints,
  }) =>
      score >= 0 && score <= maxPoints;
}

