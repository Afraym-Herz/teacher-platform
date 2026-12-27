import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../../../../common/format_utils.dart';
import '../providers/exam_providers.dart';
import '../widgets/exam_result_card.dart';

class ExamResultScreen extends ConsumerWidget {
  const ExamResultScreen({super.key, required this.examId});

  final String examId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(examResultProvider(examId));
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(examResultProvider(examId)),
      data: (data) {
        final exam = data.exam;
        final sub = data.submission;
        if (exam == null) {
          return const AppEmptyState(messageKey: 'common_not_found');
        }
        if (sub == null) {
          return const AppEmptyState(messageKey: 'exams_not_attempted');
        }
        final visibleScore = sub.finalScore ?? sub.autoScore;
        final showScore = sub.status == ExamSubmissionStatus.graded ||
            sub.status == ExamSubmissionStatus.needsReview;
        return ListView(
          padding: const EdgeInsets.all(Dimensions.paddingMD),
          children: [
            Text(exam.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: Dimensions.paddingXS),
            Text(examSubmissionStatusKey(sub.status).tr()),
            if (showScore) ...[
              const SizedBox(height: Dimensions.paddingMD),
              AppSectionCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      sub.status == ExamSubmissionStatus.needsReview
                          ? 'exams_auto_score'.tr()
                          : 'exams_score'.tr(),
                    ),
                    Text(
                      '${formatScore(visibleScore)} / ${formatScore(exam.totalPoints)}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ],
            if (sub.status == ExamSubmissionStatus.needsReview)
              Padding(
                padding: const EdgeInsets.only(bottom: Dimensions.paddingMD),
                child: Text('exams_open_pending_review'.tr()),
              ),
            if (sub.status == ExamSubmissionStatus.inProgress ||
                sub.status == ExamSubmissionStatus.submitted)
              Padding(
                padding: const EdgeInsets.only(bottom: Dimensions.paddingMD),
                child: Text('exams_results_pending'.tr()),
              ),
            for (var i = 0; i < data.questions.length; i++)
              FadeInUp(
                delay: Duration(milliseconds: 40 * i),
                child: ExamResultCard(
                  index: i,
                  question: data.questions[i],
                  submission: sub,
                ),
              ),
          ],
        );
      },
    );
  }
}
