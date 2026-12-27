import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final studentHomeworkHistoryProvider =
    FutureProvider<List<HomeworkSubmission>>((ref) async {
  final uid = ref.read(authServiceProvider).currentSession?.uid;
  if (uid == null) return const [];
  final res = await ref.read(homeworkServiceProvider).getStudentSubmissions(uid);
  return res.fold((f) => throw f, (list) => list);
});

/// Handles local draft persistence, unlimited resubmission & instant grading.
class HomeworkAttemptNotifier extends AsyncNotifier<HomeworkSubmission?> {
  @override
  Future<HomeworkSubmission?> build() async => null;

  Future<Map<String, Object?>> loadDraft(String homeworkId) async =>
      (await ref.read(homeworkServiceProvider).loadDraft(homeworkId)) ?? {};

  Future<void> saveDraft(String homeworkId, Map<String, Object?> answers) =>
      ref.read(homeworkServiceProvider).saveDraft(homeworkId, answers);

  Future<Result<HomeworkSubmission>> submit({
    required Homework homework,
    required List<HomeworkQuestion> questions,
    required Map<String, Object?> answers,
    StudentDeadline? studentDeadline,
  }) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return Left(Failure.unauthenticated());
    state = const AsyncLoading();
    final res = await ref.read(homeworkServiceProvider).submitHomework(
          homework: homework,
          questions: questions,
          studentUid: uid,
          answers: answers,
          studentDeadline: studentDeadline,
        );
    state = res.fold(
      (f) => AsyncError(f, StackTrace.current),
      (sub) => AsyncData(sub),
    );
    return res;
  }
}

final homeworkAttemptProvider =
    AsyncNotifierProvider<HomeworkAttemptNotifier, HomeworkSubmission?>(
  HomeworkAttemptNotifier.new,
);

/// Pure local Revision check (nothing stored in Firestore).
final revisionCheckProvider =
    Provider<RevisionFeedback Function(HomeworkQuestion, Object?)>(
  (_) => (question, answer) => RevisionLogic.checkAnswer(
        question: question,
        studentAnswer: answer,
      ),
);
