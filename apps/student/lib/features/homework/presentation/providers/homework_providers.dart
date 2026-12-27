import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../../../home/presentation/providers/home_provider.dart';

final studentHomeworkHistoryProvider = FutureProvider<
    List<({HomeworkSubmission submission, Homework? homework})>>((ref) async {
  final uid = ref.read(authServiceProvider).currentSession?.uid;
  if (uid == null) return const [];
  final res = await ref.read(homeworkServiceProvider).getStudentSubmissions(uid);
  final subs = res.getOrElse(() => const <HomeworkSubmission>[]);
  final cache = <String, Homework?>{};
  final rows = <({HomeworkSubmission submission, Homework? homework})>[];
  for (final sub in subs) {
    if (!cache.containsKey(sub.homeworkId)) {
      cache[sub.homeworkId] = (await ref
              .read(homeworkServiceProvider)
              .getHomework(sub.homeworkId))
          .fold((_) => null, (h) => h);
    }
    rows.add((submission: sub, homework: cache[sub.homeworkId]));
  }
  return rows;
});

final homeworkAttemptBaseProvider = FutureProvider.autoDispose.family<
    ({
      Homework? homework,
      List<HomeworkQuestion> questions,
      StudentDeadline? deadline,
      HomeworkSubmission? submission,
      Map<String, Object?> draft,
      bool canSubmit,
    }), String>((ref, homeworkId) async {
  final uid = ref.read(authServiceProvider).currentSession?.uid;
  if (uid == null) {
    return (
      homework: null,
      questions: const <HomeworkQuestion>[],
      deadline: null,
      submission: null,
      draft: const <String, Object?>{},
      canSubmit: false,
    );
  }
  final svc = ref.read(homeworkServiceProvider);
  final homework =
      (await svc.getHomework(homeworkId)).fold((_) => null, (h) => h);
  if (homework == null || !homework.isPublished) {
    return (
      homework: null,
      questions: const <HomeworkQuestion>[],
      deadline: null,
      submission: null,
      draft: const <String, Object?>{},
      canSubmit: false,
    );
  }
  final questions =
      (await svc.getQuestions(homeworkId)).getOrElse(() => const []);
  final deadlines =
      (await svc.getStudentDeadlines(uid)).getOrElse(() => const []);
  StudentDeadline? deadline;
  for (final d in deadlines) {
    if (d.homeworkId == homeworkId) deadline = d;
  }
  final submission = (await svc
          .getSubmission(HomeworkDeadlineLogic.submissionId(homeworkId, uid)))
      .fold((_) => null, (s) => s);
  final draft = (await svc.loadDraft(homeworkId)) ?? const <String, Object?>{};
  final canSubmit = HomeworkDeadlineLogic.canSubmit(
    now: ref.read(serverClockProvider).now(),
    homework: homework,
    studentDeadline: deadline,
  );
  return (
    homework: homework,
    questions: questions,
    deadline: deadline,
    submission: submission,
    draft: draft,
    canSubmit: canSubmit,
  );
});

/// Holds current answers, persists local draft and submits/resubmits.
class HomeworkAnswersNotifier
    extends AutoDisposeFamilyAsyncNotifier<Map<String, Object?>, String> {
  Timer? _debounce;

  @override
  Future<Map<String, Object?>> build(String homeworkId) async {
    ref.onDispose(() => _debounce?.cancel());
    final base = await ref.watch(homeworkAttemptBaseProvider(homeworkId).future);
    return base.draft;
  }

  void setAnswer(String questionId, Object? value) {
    final current = state.valueOrNull ?? const <String, Object?>{};
    final next = {...current, questionId: value};
    state = AsyncData(next);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () {
      ref.read(homeworkServiceProvider).saveDraft(arg, next);
    });
  }

  Future<Result<HomeworkSubmission>> submit() async {
    final base = await ref.read(homeworkAttemptBaseProvider(arg).future);
    final homework = base.homework;
    if (homework == null) return Left(Failure.notFound());
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return Left(Failure.unauthenticated());
    final answers = state.valueOrNull ?? const <String, Object?>{};
    final res = await ref.read(homeworkServiceProvider).submitHomework(
          homework: homework,
          questions: base.questions,
          studentUid: uid,
          answers: answers,
          studentDeadline: base.deadline,
        );
    res.fold(
      (_) {},
      (_) {
        ref.invalidate(homeworkAttemptBaseProvider(arg));
        ref.invalidate(homeworkResultProvider(arg));
        ref.invalidate(studentHomeworkHistoryProvider);
        ref.invalidate(studentHomeProvider);
      },
    );
    return res;
  }
}

final homeworkAnswersProvider = AsyncNotifierProvider.autoDispose
    .family<HomeworkAnswersNotifier, Map<String, Object?>, String>(
  HomeworkAnswersNotifier.new,
);

/// Scoped submit-in-flight flag for attempt buttons.
final homeworkSubmittingProvider =
    StateProvider.autoDispose.family<bool, String>((_, _) => false);

final homeworkResultProvider = FutureProvider.autoDispose.family<
    ({
      Homework? homework,
      List<HomeworkQuestion> questions,
      HomeworkSubmission? submission,
      HomeworkKey? key,
      StudentDeadline? deadline,
      bool canResubmit,
    }), String>((ref, homeworkId) async {
  final uid = ref.read(authServiceProvider).currentSession?.uid;
  final svc = ref.read(homeworkServiceProvider);
  final homework =
      (await svc.getHomework(homeworkId)).fold((_) => null, (h) => h);
  if (uid == null || homework == null) {
    return (
      homework: homework,
      questions: const <HomeworkQuestion>[],
      submission: null,
      key: null,
      deadline: null,
      canResubmit: false,
    );
  }
  final questions =
      (await svc.getQuestions(homeworkId)).getOrElse(() => const []);
  final submission = (await svc
          .getSubmission(HomeworkDeadlineLogic.submissionId(homeworkId, uid)))
      .fold((_) => null, (s) => s);
  final key = homework.showAnswers && !homework.isRevision
      ? (await svc.getHomeworkKey(homeworkId)).fold((_) => null, (k) => k)
      : null;
  final deadlines =
      (await svc.getStudentDeadlines(uid)).getOrElse(() => const []);
  StudentDeadline? deadline;
  for (final d in deadlines) {
    if (d.homeworkId == homeworkId) deadline = d;
  }
  final canResubmit = HomeworkDeadlineLogic.canSubmit(
    now: ref.read(serverClockProvider).now(),
    homework: homework,
    studentDeadline: deadline,
  );
  return (
    homework: homework,
    questions: questions,
    submission: submission,
    key: key,
    deadline: deadline,
    canResubmit: canResubmit,
  );
});

final revisionDetailProvider = FutureProvider.autoDispose.family<
    ({Homework? homework, List<HomeworkQuestion> questions}), String>(
  (ref, homeworkId) async {
    final svc = ref.read(homeworkServiceProvider);
    final homework =
        (await svc.getHomework(homeworkId)).fold((_) => null, (h) => h);
    if (homework == null ||
        !homework.isPublished ||
        !homework.isRevision) {
      return (homework: null, questions: const <HomeworkQuestion>[]);
    }
    final questions =
        (await svc.getQuestions(homeworkId)).getOrElse(() => const []);
    return (homework: homework, questions: questions);
  },
);

final revisionAnswersProvider =
    StateProvider.autoDispose.family<Map<String, Object?>, String>(
  (_, _) => const {},
);

final revisionCheckedProvider =
    StateProvider.autoDispose.family<Set<String>, String>(
  (_, _) => const {},
);
