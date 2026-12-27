import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import 'exam_providers.dart';

/// Boots the active exam session (resume in-progress or start a new attempt).
final examBootstrapProvider =
    FutureProvider.autoDispose.family<void, String>((ref, examId) async {
  final detail = await ref.watch(examDetailProvider(examId).future);
  final exam = detail.exam;
  if (exam == null) throw Failure.notFound();
  final res = await ref
      .read(examTakingProvider.notifier)
      .ensureStarted(exam, detail.submission);
  res.fold((f) => throw f, (_) {});
});
