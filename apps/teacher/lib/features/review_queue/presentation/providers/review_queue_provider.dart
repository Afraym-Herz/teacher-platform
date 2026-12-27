import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final homeworkReviewQueueProvider =
    FutureProvider<PaginationState<HomeworkSubmission>>((ref) async {
  final res = await ref.read(homeworkServiceProvider).getReviewQueue();
  return res.fold((f) => throw f, (page) => page);
});

final examReviewQueueProvider =
    FutureProvider<PaginationState<ExamSubmission>>((ref) async {
  final res = await ref.read(examServiceProvider).getReviewQueue();
  return res.fold((f) => throw f, (page) => page);
});

