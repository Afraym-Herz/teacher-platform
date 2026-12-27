import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

/// Drives chunked `Grade exam` showing live `n / N` progress with safe retry.
class GradeExamNotifier extends AsyncNotifier<GradingProgress?> {
  @override
  Future<GradingProgress?> build() async => null;

  Future<Result<int>> runGradeExam(Exam exam) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return Left(Failure.unauthenticated());
    state = const AsyncData(GradingProgress(done: 0, total: 0));
    final res = await ref.read(examServiceProvider).gradeExam(
          exam: exam,
          staffUid: uid,
          onProgress: (progress) => state = AsyncData(progress),
        );
    res.fold((f) => state = AsyncError(f, StackTrace.current), (_) {});
    return res;
  }
}

final gradeExamProvider =
    AsyncNotifierProvider<GradeExamNotifier, GradingProgress?>(
  GradeExamNotifier.new,
);

