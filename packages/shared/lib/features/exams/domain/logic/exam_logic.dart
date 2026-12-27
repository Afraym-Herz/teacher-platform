import 'dart:math';

import '../../../../core/utils/firebase_constants.dart';
import '../entities/exam_entities.dart';

/// Pure Dart exam deadline derivation, window state, and deterministic shuffle.
abstract final class ExamLogic {
  /// Deterministic submission ID guaranteeing one attempt per student.
  static String submissionId(String examId, String studentUid) =>
      '${examId}_$studentUid';

  /// Derives the fixed deadline: `min(startedAt + durationMin, endAt)`.
  /// Exams cannot be extended.
  static DateTime deriveDeadline({
    required DateTime startedAt,
    required int durationMin,
    required DateTime examEndAt,
  }) {
    final byDuration = startedAt.toUtc().add(Duration(minutes: durationMin));
    final endUtc = examEndAt.toUtc();
    return byDuration.isBefore(endUtc) ? byDuration : endUtc;
  }

  /// Includes the +5s grace window allowed by Firestore rules for final flush.
  static bool canWriteSubmission({
    required DateTime now,
    required DateTime deadline,
  }) {
    final cutoff =
        deadline.toUtc().add(const Duration(seconds: FirebaseConstants.examGraceSeconds));
    return !now.toUtc().isAfter(cutoff);
  }

  /// Computes `upcoming | open | closed` from `startAt` / `endAt` (never stored).
  static ExamWindowState windowState({
    required Exam exam,
    required DateTime now,
  }) {
    final utcNow = now.toUtc();
    if (utcNow.isBefore(exam.startAt.toUtc())) return ExamWindowState.upcoming;
    if (!utcNow.isBefore(exam.endAt.toUtc())) return ExamWindowState.closed;
    return ExamWindowState.open;
  }

  /// Shuffles question display order deterministically per student while
  /// preserving option order (answers are keyed by stable id).
  static List<ExamQuestion> maybeShuffle({
    required List<ExamQuestion> questions,
    required bool shuffle,
    required String studentUid,
    required String examId,
  }) {
    if (!shuffle) return questions;
    final copy = List<ExamQuestion>.from(questions);
    final seed = '$examId:$studentUid'.hashCode;
    copy.shuffle(Random(seed));
    return copy;
  }
}

