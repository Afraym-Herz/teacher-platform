import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final studentExamsListProvider = FutureProvider<List<Exam>>((ref) async {
  final res = await ref.read(examServiceProvider).getExams(publishedOnly: true);
  return res.fold((f) => throw f, (list) => list);
});

/// Published exams joined with the student's own submission.
final studentExamsOverviewProvider = FutureProvider<
    List<({Exam exam, ExamSubmission? submission, ExamWindowState window})>>(
  (ref) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    final exams = await ref.watch(studentExamsListProvider.future);
    final subs = uid == null
        ? const <ExamSubmission>[]
        : (await ref.read(examServiceProvider).getStudentSubmissions(uid))
            .getOrElse(() => const <ExamSubmission>[]);
    final byExam = {for (final s in subs) s.examId: s};
    final now = ref.read(serverClockProvider).now();
    return exams
        .map((exam) => (
              exam: exam,
              submission: byExam[exam.id],
              window: ExamLogic.windowState(exam: exam, now: now),
            ))
        .toList();
  },
);

final examDetailProvider =
    FutureProvider.family<({Exam? exam, ExamSubmission? submission}), String>(
  (ref, examId) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    final exam = (await ref.read(examServiceProvider).getExam(examId))
        .fold((_) => null, (e) => e);
    if (exam == null || exam.status == ExamStatus.draft) {
      return (exam: null, submission: null);
    }
    ExamSubmission? submission;
    if (uid != null) {
      final subs = (await ref
              .read(examServiceProvider)
              .getStudentSubmissions(uid))
          .getOrElse(() => const <ExamSubmission>[]);
      for (final s in subs) {
        if (s.examId == examId) submission = s;
      }
    }
    return (exam: exam, submission: submission);
  },
);

final examResultProvider = FutureProvider.family<
    ({
      Exam? exam,
      ExamSubmission? submission,
      List<ExamQuestion> questions,
    }), String>((ref, examId) async {
  final detail = await ref.watch(examDetailProvider(examId).future);
  if (detail.exam == null) {
    return (exam: null, submission: null, questions: const <ExamQuestion>[]);
  }
  final questions = (await ref.read(examServiceProvider).getQuestions(examId))
      .getOrElse(() => const <ExamQuestion>[]);
  return (
    exam: detail.exam,
    submission: detail.submission,
    questions: questions,
  );
});

/// Runs on student app launch: immediately submits any abandoned exam marker.
final examRecoveryProvider = FutureProvider<bool>((ref) async {
  final res = await ref.read(examServiceProvider).recoverAbandonedExam();
  final recovered = res.getOrElse(() => false);
  if (recovered) ref.invalidate(studentExamsOverviewProvider);
  return recovered;
});

/// 1-second tick used by exam countdown widgets (server clock + offset).
final examTickProvider =
    StreamProvider.autoDispose<int>((ref) => Stream.periodic(
          const Duration(seconds: 1),
          (i) => i,
        ));

/// Immutable state for active exam taking session.
class ExamTakingState {
  const ExamTakingState({
    this.examId,
    this.submissionId,
    this.deadline,
    this.questions = const [],
    this.answers = const {},
    this.flaggedIds = const {},
    this.isLocked = false,
    this.isSubmitted = false,
    this.offlineSubmitFailed = false,
  });

  final String? examId;
  final String? submissionId;
  final DateTime? deadline;
  final List<ExamQuestion> questions;
  final Map<String, Object?> answers;
  final Set<String> flaggedIds;
  final bool isLocked;
  final bool isSubmitted;
  final bool offlineSubmitFailed;

  ExamTakingState copyWith({
    String? examId,
    String? submissionId,
    DateTime? deadline,
    List<ExamQuestion>? questions,
    Map<String, Object?>? answers,
    Set<String>? flaggedIds,
    bool? isLocked,
    bool? isSubmitted,
    bool? offlineSubmitFailed,
  }) =>
      ExamTakingState(
        examId: examId ?? this.examId,
        submissionId: submissionId ?? this.submissionId,
        deadline: deadline ?? this.deadline,
        questions: questions ?? this.questions,
        answers: answers ?? this.answers,
        flaggedIds: flaggedIds ?? this.flaggedIds,
        isLocked: isLocked ?? this.isLocked,
        isSubmitted: isSubmitted ?? this.isSubmitted,
        offlineSubmitFailed: offlineSubmitFailed ?? this.offlineSubmitFailed,
      );
}

/// Manages active exam taking with 8s debounced autosave and the strict 6-step
/// leave/submit sequence: lock -> cancel debounce -> flush -> ack -> submit -> confirmed.
class ExamTakingNotifier extends Notifier<ExamTakingState> {
  Timer? _debounce;
  Timer? _deadlineTimer;
  bool _submitting = false;

  @override
  ExamTakingState build() {
    ref.onDispose(() {
      _debounce?.cancel();
      _deadlineTimer?.cancel();
    });
    return const ExamTakingState();
  }

  Future<Result<Unit>> start(Exam exam) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return Left(Failure.unauthenticated());
    _debounce?.cancel();
    _deadlineTimer?.cancel();
    final res = await ref.read(examServiceProvider).startExam(
          exam: exam,
          studentUid: uid,
        );
    return res.fold(Left.new, (started) async {
      final qRes = await ref.read(examServiceProvider).getQuestions(exam.id);
      final ordered = ExamLogic.maybeShuffle(
        questions: qRes.getOrElse(() => const []),
        shuffle: exam.shuffle,
        studentUid: uid,
        examId: exam.id,
      );
      state = ExamTakingState(
        examId: exam.id,
        submissionId: started.submission.id,
        deadline: started.deadline,
        questions: ordered,
      );
      _scheduleDeadline(ordered, started.deadline);
      return const Right(unit);
    });
  }

  /// Boots an exam taking session: resumes an existing inProgress attempt or
  /// starts a new one. Idempotent while the same session is active.
  Future<Result<Unit>> ensureStarted(Exam exam, ExamSubmission? existing) async {
    if (state.examId == exam.id &&
        (state.submissionId != null || state.isSubmitted)) {
      return const Right(unit);
    }
    if (existing != null) {
      if (existing.status != ExamSubmissionStatus.inProgress) {
        return Left(Failure.examClosed());
      }
      return resume(exam: exam, submission: existing);
    }
    return start(exam);
  }

  Future<Result<Unit>> resume({
    required Exam exam,
    required ExamSubmission submission,
  }) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return Left(Failure.unauthenticated());
    if (submission.status != ExamSubmissionStatus.inProgress) {
      return Left(Failure.examClosed());
    }
    _debounce?.cancel();
    _deadlineTimer?.cancel();
    final deadline = ExamLogic.deriveDeadline(
      startedAt: submission.startedAt,
      durationMin: exam.durationMin,
      examEndAt: exam.endAt,
    );
    final qRes = await ref.read(examServiceProvider).getQuestions(exam.id);
    final ordered = ExamLogic.maybeShuffle(
      questions: qRes.getOrElse(() => const []),
      shuffle: exam.shuffle,
      studentUid: uid,
      examId: exam.id,
    );
    state = ExamTakingState(
      examId: exam.id,
      submissionId: submission.id,
      deadline: deadline,
      questions: ordered,
      answers: submission.answers,
    );
    _scheduleDeadline(ordered, deadline);
    return const Right(unit);
  }

  void _scheduleDeadline(List<ExamQuestion> questions, DateTime deadline) {
    _deadlineTimer?.cancel();
    final remaining =
        deadline.difference(ref.read(serverClockProvider).now());
    _deadlineTimer = Timer(
      remaining.isNegative ? Duration.zero : remaining,
      lockAndSubmit,
    );
  }

  void setAnswer(String questionId, Object? value) {
    if (state.isLocked || state.isSubmitted) return;
    final next = {...state.answers, questionId: value};
    state = state.copyWith(answers: next);
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(seconds: FirebaseConstants.examAutosaveSeconds),
      _flushAnswers,
    );
  }

  void toggleFlag(String questionId) {
    final next = Set<String>.from(state.flaggedIds);
    if (!next.remove(questionId)) next.add(questionId);
    state = state.copyWith(flaggedIds: next);
  }

  /// Strict 6-step submit sequence called on button tap, timer=0, or app pause.
  Future<Result<Unit>> lockAndSubmit() async {
    final subId = state.submissionId;
    if (subId == null || state.isSubmitted) return const Right(unit);
    if (_submitting) return Left(Failure.conflict());
    _submitting = true;
    // 1. Lock input, 2. Cancel pending debounce timer.
    state = state.copyWith(isLocked: true, offlineSubmitFailed: false);
    _debounce?.cancel();
    _deadlineTimer?.cancel();
    // 3. Flush latest answers, 4. Wait ack, 5. Submit status.
    final res = await ref.read(examServiceProvider).flushAndSubmitExam(
          submissionId: subId,
          latestAnswers: state.answers,
        );
    _submitting = false;
    // 6. Display confirmed submission state (or offline failure message).
    return res.fold(
      (failure) {
        state = state.copyWith(offlineSubmitFailed: true);
        return Left(failure);
      },
      (_) {
        state = state.copyWith(isSubmitted: true);
        return const Right(unit);
      },
    );
  }

  Future<void> _flushAnswers() async {
    final subId = state.submissionId;
    if (subId == null || state.isLocked || state.isSubmitted) return;
    await ref.read(examServiceProvider).saveExamAnswers(
          submissionId: subId,
          answers: state.answers,
        );
  }
}

final examTakingProvider =
    NotifierProvider<ExamTakingNotifier, ExamTakingState>(
  ExamTakingNotifier.new,
);
