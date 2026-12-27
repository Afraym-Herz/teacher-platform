import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../../../../core/server_time/server_clock.dart';
import '../../../../core/utils/chunk_utils.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../../homework/domain/entities/homework_entities.dart';
import '../../../homework/domain/logic/grading_logic.dart';
import '../../../questions/domain/entities/question.dart';
import '../entities/exam_entities.dart';
import '../logic/exam_logic.dart';
import '../repositories/exam_repository.dart';

/// Business service for timed exams, 6-step submit, recovery & chunked grading.
class ExamService {
  const ExamService({
    required this._repository,
    required this._serverClock,
    required this._logAudit,
    this.onPublished,
    this.onGraded,
    this.onReviewFinished,
  });

  final ExamRepository _repository;
  final ServerClock _serverClock;
  final Future<void> Function(String, String, String, Map<String, dynamic>) _logAudit;
  final Future<void> Function(Exam exam)? onPublished;
  final Future<void> Function(Exam exam, List<ExamSubmission> submissions)? onGraded;
  final Future<void> Function(String studentUid, String submissionId)? onReviewFinished;

  /// Starts an exam online while window is open and stores the local marker.
  FutureResult<({ExamSubmission submission, DateTime deadline})> startExam({
    required Exam exam,
    required String studentUid,
  }) async {
    final window = ExamLogic.windowState(exam: exam, now: _serverClock.now());
    if (exam.status != ExamStatus.published || window != ExamWindowState.open) {
      return Left(Failure.examClosed());
    }
    final res = await _repository.startExam(examId: exam.id, studentUid: studentUid);
    return res.fold(Left.new, (sub) async {
      _serverClock.syncWithServerTime(sub.startedAt);
      final deadline = ExamLogic.deriveDeadline(
        startedAt: sub.startedAt,
        durationMin: exam.durationMin,
        examEndAt: exam.endAt,
      );
      await _repository.writeExamMarker(ExamMarker(
        examId: exam.id,
        submissionId: sub.id,
        startedAt: sub.startedAt,
      ));
      return Right((submission: sub, deadline: deadline));
    });
  }

  /// Flushes latest answers then submits the exam (`inProgress -> submitted`).
  FutureResult<Unit> flushAndSubmitExam({
    required String submissionId,
    required Map<String, Object?> latestAnswers,
  }) async {
    final flushRes = await _repository.saveExamAnswers(
      submissionId: submissionId,
      answers: latestAnswers,
    );
    if (flushRes.isLeft()) return flushRes;
    final submitRes = await _repository.submitExam(
      submissionId: submissionId,
      answers: latestAnswers,
    );
    return submitRes.fold(Left.new, (_) async {
      await _repository.clearExamMarker();
      return const Right(unit);
    });
  }

  /// App-launch recovery: if a kill marker exists and submission is still
  /// `inProgress`, submits immediately with server-saved answers.
  FutureResult<bool> recoverAbandonedExam() async {
    final marker = await _repository.readExamMarker();
    if (marker == null) return const Right(false);
    final subRes = await _repository.getSubmission(marker.submissionId);
    return subRes.fold(Left.new, (sub) async {
      if (sub == null || sub.status != ExamSubmissionStatus.inProgress) {
        await _repository.clearExamMarker();
        return const Right(false);
      }
      final submitRes = await _repository.submitExam(
        submissionId: sub.id,
        answers: sub.answers,
      );
      return submitRes.fold(Left.new, (_) async {
        await _repository.clearExamMarker();
        return const Right(true);
      });
    });
  }

  /// Grades all pending submissions in chunks of 400 (resumable, idempotent).
  /// Marks exam `graded` only in the final write so results never appear partial.
  FutureResult<int> gradeExam({
    required Exam exam,
    required String staffUid,
    void Function(GradingProgress progress)? onProgress,
  }) async {
    final window = ExamLogic.windowState(exam: exam, now: _serverClock.now());
    if (window != ExamWindowState.closed) {
      return Left(Failure.validation('exams_window_not_closed'));
    }
    final keyRes = await _repository.getExamKey(exam.id);
    final qRes = await _repository.getQuestions(exam.id);
    final sRes = await _repository.getSubmissionsForExam(exam.id);
    return keyRes.fold(Left.new, (key) {
      if (key == null) return Left(Failure.notFound());
      return qRes.fold(Left.new, (questions) {
        return sRes.fold(Left.new, (subs) async {
          final hasOpen = questions.any((q) => q.type == QuestionType.open);
          final pending = subs
              .where((s) =>
                  s.status == ExamSubmissionStatus.inProgress ||
                  s.status == ExamSubmissionStatus.submitted)
              .toList();
          var done = 0;
          onProgress?.call(GradingProgress(done: 0, total: pending.length));
          for (final chunk in ChunkUtils.chunk(
            pending,
            FirebaseConstants.batchChunkSize,
          )) {
            final graded = chunk.map((s) {
              final auto = GradingLogic.computeAutoScore(
                questions: questions
                    .map((q) => (id: q.id, type: q.type, points: q.points))
                    .toList(),
                studentAnswers: s.answers,
                answerKeys: key.answers,
              );
              return (
                submissionId: s.id,
                autoScore: auto,
                finalScore: auto,
                status: hasOpen
                    ? ExamSubmissionStatus.needsReview
                    : ExamSubmissionStatus.graded,
                gradedByUid: staffUid,
              );
            }).toList();
            final res = await _repository.writeGradedSubmissionsChunk(graded);
            if (res.isLeft()) return res.map((_) => done);
            done += chunk.length;
            onProgress?.call(GradingProgress(done: done, total: pending.length));
          }
          final markRes = await _repository.markExamGraded(
            examId: exam.id,
            gradedByUid: staffUid,
          );
          if (markRes.isLeft()) return markRes.map((_) => done);
          await _logAudit('gradeExam', 'exam', exam.id, {'gradedCount': done});
          await onGraded?.call(exam, subs);
          return Right(done);
        });
      });
    });
  }

  FutureResult<Unit> saveExamAnswerReview({
    required String submissionId,
    required String questionId,
    required double score,
    required double maxPoints,
    required String reviewedByUid,
    String? comment,
  }) async {
    if (!GradingLogic.isValidReviewScore(score: score, maxPoints: maxPoints)) {
      return Left(Failure.validation('error_validation'));
    }
    return _repository.saveExamAnswerReview(
      submissionId: submissionId,
      questionId: questionId,
      review: AnswerReview(
        score: score,
        comment: comment,
        reviewedAt: _serverClock.now(),
        reviewedBy: reviewedByUid,
      ),
    );
  }

  FutureResult<Unit> finishExamReview({
    required ExamSubmission submission,
    required List<ExamQuestion> questions,
    required String gradedByUid,
  }) async {
    final openIds = GradingLogic.openQuestionIds(
      questions.map((q) => (id: q.id, type: q.type)).toList(),
    );
    if (!GradingLogic.canFinishReview(
      openQuestionIds: openIds,
      reviews: submission.reviews,
    )) {
      return Left(Failure.validation('error_validation'));
    }
    final manual = GradingLogic.computeManualScore(submission.reviews);
    final finalScore = (submission.autoScore ?? 0) + manual;
    final res = await _repository.finishExamReview(
      submissionId: submission.id,
      manualScore: manual,
      finalScore: finalScore,
      gradedByUid: gradedByUid,
    );
    await res.fold(
      (_) async {},
      (_) async {
        await _logAudit('finishExamReview', 'examSubmission', submission.id, {
          'manualScore': manual,
          'finalScore': finalScore,
        });
        await onReviewFinished?.call(submission.studentId, submission.id);
      },
    );
    return res;
  }

  FutureResult<Unit> resetExamAttempt(String submissionId) async {
    final res = await _repository.resetExamAttempt(submissionId);
    await res.fold(
      (_) async {},
      (_) => _logAudit('resetExamAttempt', 'examSubmission', submissionId, {}),
    );
    return res;
  }

  FutureResult<List<Exam>> getExams({required bool publishedOnly, int? limit}) =>
      _repository.getExams(publishedOnly: publishedOnly, limit: limit);

  FutureResult<Exam?> getExam(String examId) => _repository.getExam(examId);

  FutureResult<Exam> saveExam(Exam exam) => _repository.saveExam(exam);

  FutureResult<Unit> saveDraftQuestions({
    required String examId,
    required List<ExamQuestion> questions,
  }) =>
      _repository.saveDraftQuestions(examId: examId, questions: questions);

  FutureResult<Unit> publishExam({
    required Exam exam,
    required List<ExamQuestion> questions,
    required ExamKey key,
  }) async {
    if (questions.isEmpty) {
      return Left(Failure.validation('error_validation'));
    }
    final saved = await _repository.saveDraftQuestions(
      examId: exam.id,
      questions: questions,
    );
    if (saved.isLeft()) return saved;
    final res = await _repository.publishExam(
      exam: exam,
      questions: questions,
      key: key,
    );
    await res.fold(
      (_) async {},
      (_) async {
        await _logAudit('publishExam', 'exam', exam.id, {'title': exam.title});
        await onPublished?.call(exam);
      },
    );
    return res;
  }

  FutureResult<Unit> ensureNoSubmissions(String examId) =>
      _repository.ensureNoSubmissions(examId);

  FutureResult<Unit> unpublishExam(String examId) async {
    final res = await _repository.unpublishExam(examId);
    await res.fold(
      (_) async {},
      (_) => _logAudit('unpublishExam', 'exam', examId, {}),
    );
    return res;
  }

  FutureResult<Unit> deleteDraftExam(String examId) async {
    final res = await _repository.deleteDraftExam(examId);
    await res.fold(
      (_) async {},
      (_) => _logAudit('deleteExam', 'exam', examId, {}),
    );
    return res;
  }

  FutureResult<ExamKey?> getExamKey(String examId) =>
      _repository.getExamKey(examId);

  FutureResult<ExamSubmission?> getSubmission(String submissionId) =>
      _repository.getSubmission(submissionId);

  FutureResult<List<ExamSubmission>> getSubmissionsForExam(String examId) =>
      _repository.getSubmissionsForExam(examId);

  FutureResult<List<ExamQuestion>> getQuestions(String examId) =>
      _repository.getQuestions(examId);

  FutureResult<List<ExamSubmission>> getStudentSubmissions(String uid) =>
      _repository.getStudentSubmissions(uid);

  FutureResult<Unit> saveExamAnswers({
    required String submissionId,
    required Map<String, Object?> answers,
  }) =>
      _repository.saveExamAnswers(submissionId: submissionId, answers: answers);

  FutureResult<PaginationState<ExamSubmission>> getReviewQueue({
    String? startAfterId,
  }) =>
      _repository.getReviewQueue(
        limit: FirebaseConstants.pageSubmissions,
        startAfterId: startAfterId,
      );
}
