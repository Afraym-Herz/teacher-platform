import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/app_paths.dart';
import '../../../../common/format_utils.dart';
import '../providers/homework_providers.dart';
import '../widgets/homework_result_card.dart';
import '../widgets/status_chip.dart';

class HomeworkResultScreen extends ConsumerWidget {
  const HomeworkResultScreen({super.key, required this.homeworkId});

  final String homeworkId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(homeworkResultProvider(homeworkId));
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(homeworkResultProvider(homeworkId)),
      data: (data) {
        final hw = data.homework;
        final sub = data.submission;
        if (hw == null) {
          return const AppEmptyState(messageKey: 'common_not_found');
        }
        if (sub == null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingLG),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppEmptyState(messageKey: 'homework_not_submitted'),
                  if (data.canResubmit && !isOffline(ref))
                    AppButton(
                      label: 'homework_submit'.tr(),
                      onPressed: () => context.pushReplacement(
                        AppPaths.homeworkAttempt(homeworkId),
                      ),
                    ),
                ],
              ),
            ),
          );
        }
        final score = sub.finalScore ?? sub.autoScore;
        return ListView(
          padding: const EdgeInsets.all(Dimensions.paddingMD),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    hw.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                StudentStatusChip(labelKey: submissionStatusKey(sub.status)),
              ],
            ),
            const SizedBox(height: Dimensions.paddingMD),
            AppSectionCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('homework_score'.tr()),
                  Text(
                    '${formatScore(score)} / ${formatScore(hw.totalPoints)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            if (sub.status != SubmissionStatus.graded)
              Padding(
                padding: const EdgeInsets.only(bottom: Dimensions.paddingMD),
                child: Text('common_pending_review'.tr()),
              ),
            if (data.canResubmit && !isOffline(ref))
              Padding(
                padding: const EdgeInsets.only(bottom: Dimensions.paddingMD),
                child: AppButton(
                  label: 'homework_resubmit'.tr(),
                  isOutlined: true,
                  onPressed: () => context.pushReplacement(
                    AppPaths.homeworkAttempt(homeworkId),
                  ),
                ),
              ),
            for (var i = 0; i < data.questions.length; i++)
              FadeInUp(
                delay: Duration(milliseconds: 50 * i),
                child: HomeworkResultCard(
                  index: i,
                  question: data.questions[i],
                  submission: sub,
                  showAnswers: hw.showAnswers,
                  answerKey: data.key,
                ),
              ),
          ],
        );
      },
    );
  }
}
