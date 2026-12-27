import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../../../../core/server_time/server_clock.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/homework_entities.dart';
import '../logic/grading_logic.dart';
import '../logic/homework_logic.dart';
import '../repositories/homework_repository.dart';

/// Business service for homework submission, instant grading, review & deadlines.
class HomeworkService {
  const HomeworkService({
    required this._repository,
    required this._serverClock,
    required this._logAudit,
    this.onPublished,
    this.onReviewFinished,
  });

  final HomeworkRepository _repository;
  final ServerClock _serverClock;
  final Future<void> Function(String, String, String, Map<String, dynamic>) _logAudit;
  final Future<void> Function(Homework homework)? onPublished;
  final Future<void> Function(String studentUid, String submissionId)? onReviewFinished;

  /// Submits (or resubmits) a homework attempt before effective `dueAt`.
  /// Always resets previous manual grade & `reviews` on resubmission.
  FutureResult<HomeworkSubmission> submitHomework({
    required Homework homework,
    required List<HomeworkQuestion> questions,
    required String studentUid,
    required Map<String, Object?> answers,
    StudentDeadline? studentDeadline,
  }) async {
    if (!HomeworkDeadlineLogic.canSubmit(
      now: _serverClock.now(),
      homework: homework,
      studentDeadline: studentDeadline,
    )) {
      return Left(Failure.examClosed('homework_past_due'));
    }
    final openIds = GradingLogic.openQuestionIds(
      questions.map((q) => (id: q.id, type: q.type)).toList(),
    );
    final status =
        openIds.isEmpty ? SubmissionStatus.submitted : SubmissionStatus.needsReview;
    final id = HomeworkDeadlineLogic.submissionId(homework.id, studentUid);
    final draft = HomeworkSubmission(
      id: id,
      studentId: studentUid,
      homeworkId: homework.id,
      status: status,
      answers: answers,
      autoScore: 0,
      manualScore: null,
      finalScore: null,
      scoreVerified: false,
      reviews: const {},
      submittedAt: _serverClock.now(),
    );
    final writeRes = await _repository.submitHomework(draft);
    return writeRes.fold(Left.new, (_) async {
      await _repository.clearDraft(homework.id);
      final keyRes = await _repository.getHomeworkKey(homework.id);
      final autoScore = keyRes.fold(
        (_) => 0.0,
        (key) => key == null
            ? 0.0
            : GradingLogic.computeAutoScore(
                questions: questions
                    .map((q) => (id: q.id, type: q.type, points: q.points))
                    .toList(),
                studentAnswers: answers,
                answerKeys: key.answers,
              ),
      );
      final updated = HomeworkSubmission(
        id: draft.id,
        studentId: draft.studentId,
        homeworkId: draft.homeworkId,
        status: status,
        answers: answers,
        autoScore: autoScore,
        scoreVerified: false,
        reviews: const {},
        submittedAt: draft.submittedAt,
      );
      await _repository.submitHomework(updated);
      return Right(updated);
    });
  }

  FutureResult<Unit> saveAnswerReview({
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
    final review = AnswerReview(
      score: score,
      comment: comment,
      reviewedAt: _serverClock.now(),
      reviewedBy: reviewedByUid,
    );
    return _repository.saveAnswerReview(
      submissionId: submissionId,
      questionId: questionId,
      review: review,
    );
  }

  FutureResult<Unit> finishReview({
    required HomeworkSubmission submission,
    required List<HomeworkQuestion> questions,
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
    final finalScore = submission.autoScore + manual;
    final res = await _repository.finishReview(
      submissionId: submission.id,
      manualScore: manual,
      finalScore: finalScore,
      gradedByUid: gradedByUid,
    );
    await res.fold(
      (_) async {},
      (_) async {
        await _logAudit('finishReview', 'homeworkSubmission', submission.id, {
          'manualScore': manual,
          'finalScore': finalScore,
        });
        await onReviewFinished?.call(submission.studentId, submission.id);
      },
    );
    return res;
  }

  FutureResult<Unit> recalcHomeworkScores({
    required HomeworkSubmission submission,
    required List<HomeworkQuestion> questions,
    required HomeworkKey key,
    required String staffUid,
  }) async {
    final auto = GradingLogic.computeAutoScore(
      questions: questions
          .map((q) => (id: q.id, type: q.type, points: q.points))
          .toList(),
      studentAnswers: submission.answers,
      answerKeys: key.answers,
    );
    final manual = GradingLogic.computeManualScore(submission.reviews);
    final finalScore = auto + manual;
    final res = await _repository.updateRecalculatedScore(
      submissionId: submission.id,
      autoScore: auto,
      manualScore: manual,
      finalScore: finalScore,
      verifiedByUid: staffUid,
    );
    await res.fold(
      (_) async {},
      (_) => _logAudit('recalcHomeworkScores', 'homeworkSubmission', submission.id, {
        'autoScore': auto,
        'finalScore': finalScore,
      }),
    );
    return res;
  }

  FutureResult<Unit> extendDeadline({
    required String studentUid,
    required String homeworkId,
    required DateTime dueAt,
    required String extendedByUid,
  }) async {
    final res = await _repository.extendDeadline(
      studentUid: studentUid,
      homeworkId: homeworkId,
      dueAt: dueAt,
      extendedByUid: extendedByUid,
    );
    await res.fold(
      (_) async {},
      (_) => _logAudit('extendDeadline', 'deadline', '${studentUid}_$homeworkId', {
        'dueAt': dueAt.toIso8601String(),
      }),
    );
    return res;
  }

  FutureResult<Homework?> getHomework(String homeworkId) =>
      _repository.getHomework(homeworkId);

  FutureResult<List<Homework>> getHomeworksForLesson({
    required String lessonId,
    required bool publishedOnly,
  }) =>
      _repository.getHomeworksForLesson(
        lessonId: lessonId,
        publishedOnly: publishedOnly,
      );

  FutureResult<Homework> saveHomework(Homework homework) =>
      _repository.saveHomework(homework);

  FutureResult<List<HomeworkQuestion>> getQuestions(String homeworkId) =>
      _repository.getQuestions(homeworkId);

  FutureResult<Unit> saveDraftQuestions({
    required String homeworkId,
    required List<HomeworkQuestion> questions,
    required bool isRevision,
  }) =>
      _repository.saveDraftQuestions(
        homeworkId: homeworkId,
        questions: questions,
        isRevision: isRevision,
      );

  FutureResult<Unit> publishHomework({
    required Homework homework,
    required List<HomeworkQuestion> questions,
    required HomeworkKey? key,
  }) async {
    if (questions.isEmpty) {
      return Left(Failure.validation('error_validation'));
    }
    if (!homework.isRevision && key == null) {
      return Left(Failure.validation('error_validation'));
    }
    final savedQuestions = await _repository.saveDraftQuestions(
      homeworkId: homework.id,
      questions: questions,
      isRevision: homework.isRevision,
    );
    if (savedQuestions.isLeft()) return savedQuestions;
    final res = await _repository.publishHomework(
      homework: homework,
      questions: questions,
      key: key,
    );
    await res.fold(
      (_) async {},
      (_) async {
        await _logAudit('publishHomework', 'homework', homework.id, {
          'title': homework.title,
          'kind': homework.kind.name,
        });
        await onPublished?.call(homework);
      },
    );
    return res;
  }

  FutureResult<Unit> unpublishOrDeleteCheck(String homeworkId) =>
      _repository.unpublishOrDeleteCheck(homeworkId);

  FutureResult<Unit> unpublishHomework(String homeworkId) async {
    final res = await _repository.unpublishHomework(homeworkId);
    await res.fold(
      (_) async {},
      (_) => _logAudit('unpublishHomework', 'homework', homeworkId, {}),
    );
    return res;
  }

  FutureResult<Unit> deleteDraftHomework(String homeworkId) async {
    final res = await _repository.deleteDraftHomework(homeworkId);
    await res.fold(
      (_) async {},
      (_) => _logAudit('deleteHomework', 'homework', homeworkId, {}),
    );
    return res;
  }

  FutureResult<HomeworkKey?> getHomeworkKey(String homeworkId) =>
      _repository.getHomeworkKey(homeworkId);

  FutureResult<HomeworkSubmission?> getSubmission(String submissionId) =>
      _repository.getSubmission(submissionId);

  FutureResult<Unit> deleteSubmission(String submissionId) async {
    final res = await _repository.deleteSubmission(submissionId);
    await res.fold(
      (_) async {},
      (_) => _logAudit('deleteSubmission', 'homeworkSubmission', submissionId, {}),
    );
    return res;
  }

  FutureResult<List<StudentDeadline>> getStudentDeadlines(String uid) =>
      _repository.getStudentDeadlines(uid);

  FutureResult<List<HomeworkSubmission>> getStudentSubmissions(String uid) =>
      _repository.getStudentSubmissions(uid);

  FutureResult<PaginationState<HomeworkSubmission>> getReviewQueue({
    String? startAfterId,
  }) =>
      _repository.getReviewQueue(
        limit: FirebaseConstants.pageSubmissions,
        startAfterId: startAfterId,
      );

  FutureResult<List<Homework>> getPendingHomework({
    required List<String> publishedLessonIds,
    required String studentUid,
  }) async {
    final hwRes = await _repository.getHomeworksForLessons(
      lessonIds: publishedLessonIds,
      publishedOnly: true,
    );
    return hwRes.fold(Left.new, (homeworks) async {
      final subRes = await _repository.getStudentSubmissions(studentUid);
      final dlRes = await _repository.getStudentDeadlines(studentUid);
      final submittedIds = subRes.fold(
        (_) => <String>{},
        (subs) => subs.map((s) => s.homeworkId).toSet(),
      );
      final deadlines = dlRes.fold(
        (_) => <String, StudentDeadline>{},
        (list) => {for (final d in list) d.homeworkId: d},
      );
      final now = _serverClock.now();
      final pending = homeworks
          .where((h) => !h.isRevision && !submittedIds.contains(h.id))
          .where((h) => HomeworkDeadlineLogic.canSubmit(
                now: now,
                homework: h,
                studentDeadline: deadlines[h.id],
              ))
          .toList()
        ..sort((a, b) => HomeworkDeadlineLogic.effectiveDueAt(
              homework: a,
              studentDeadline: deadlines[a.id],
            ).compareTo(HomeworkDeadlineLogic.effectiveDueAt(
              homework: b,
              studentDeadline: deadlines[b.id],
            )));
      return Right(pending.take(5).toList());
    });
  }

  Future<Map<String, Object?>?> loadDraft(String hwId) => _repository.loadDraft(hwId);
  Future<void> saveDraft(String hwId, Map<String, Object?> ans) =>
      _repository.saveDraft(hwId, ans);
  Future<void> clearDraft(String hwId) => _repository.clearDraft(hwId);
}
