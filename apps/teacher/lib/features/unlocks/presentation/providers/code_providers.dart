import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final codeBatchesProvider = FutureProvider<List<CodeBatch>>((ref) async {
  final res = await ref.read(unlockServiceProvider).getBatches();
  return res.fold((f) => throw f, (list) => list);
});

class CodeGeneratorNotifier extends AsyncNotifier<GeneratedCodeBatch?> {
  @override
  Future<GeneratedCodeBatch?> build() async => null;

  Future<Result<GeneratedCodeBatch>> generate({
    required String lessonId,
    required int count,
    String? note,
  }) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return Left(Failure.unauthenticated());
    state = const AsyncLoading();
    final res = await ref.read(unlockServiceProvider).generateCodes(
          lessonId: lessonId,
          count: count,
          createdByUid: uid,
          note: note,
        );
    state = res.fold(
      (f) => AsyncError(f, StackTrace.current),
      (batch) => AsyncData(batch),
    );
    return res;
  }

  Future<Result<int>> revokeBatch(String batchId) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return Left(Failure.unauthenticated());
    return ref.read(unlockServiceProvider).revokeCodeBatch(
          batchId: batchId,
          revokedByUid: uid,
        );
  }
}

final codeGeneratorProvider =
    AsyncNotifierProvider<CodeGeneratorNotifier, GeneratedCodeBatch?>(
  CodeGeneratorNotifier.new,
);
