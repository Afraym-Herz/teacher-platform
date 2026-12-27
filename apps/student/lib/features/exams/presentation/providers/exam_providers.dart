import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final studentExamsListProvider = FutureProvider<List<Exam>>((ref) async {
  final res = await ref.read(examServiceProvider).getExams(publishedOnly: true);
  return res.fold((f) => throw f, (list) => list);
});

/// Runs on student app launch: immediately submits any abandoned exam marker.
final examRecoveryProvider = FutureProvider<bool>((ref) async {
  final res = await ref.read(examServiceProvider).recoverAbandonedExam();
  return res.getOrElse(() => false);
});

/// Immutable state for active exam taking session.
class ExamTakingState {
  const ExamTakingState({
    this.submissionId,
    this.deadline,
    this.questions = const [],
    this.answers = const {},
    this.flaggedIds = const {},
    this.isLocked = false,
    this.isSubmitted = false,
    this.offlineSubmitFailed = false,
  });

  final String? submissionId;
  final DateTime? deadline;
  final List<ExamQuestion> questions;
  final Map<String, Object?> answers;
  final Set<String> flaggedIds;
  final bool isLocked;
  final bool isSubmitted;
  final bool offlineSubmitFailed;

  ExamTakingState copyWith({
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

  @override
  ExamTakingState build() {
    ref.onDispose(() => _debounce?.cancel());
    return const ExamTakingState();
  }

  Future<Result<Unit>> start(Exam exam) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return Left(Failure.unauthenticated());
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
        submissionId: started.submission.id,
        deadline: started.deadline,
        questions: ordered,
      );
      return const Right(unit);
    });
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
    // 1. Lock input, 2. Cancel pending debounce timer.
    state = state.copyWith(isLocked: true, offlineSubmitFailed: false);
    _debounce?.cancel();
    // 3. Flush latest answers, 4. Wait ack, 5. Submit status.
    final res = await ref.read(examServiceProvider).flushAndSubmitExam(
          submissionId: subId,
          latestAnswers: state.answers,
        );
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
