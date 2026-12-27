import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/app_paths.dart';
import '../../../../common/format_utils.dart';
import '../../../../common/ui_helpers.dart';
import '../../../../common/widgets/question_input_card.dart';
import '../providers/homework_providers.dart';

class HomeworkAttemptScreen extends ConsumerWidget {
  const HomeworkAttemptScreen({super.key, required this.homeworkId});

  final String homeworkId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final baseAsync = ref.watch(homeworkAttemptBaseProvider(homeworkId));
    return AppAsyncView(
      value: baseAsync,
      onRetry: () => ref.invalidate(homeworkAttemptBaseProvider(homeworkId)),
      data: (base) {
        final hw = base.homework;
        if (hw == null) {
          return const AppEmptyState(messageKey: 'common_not_found');
        }
        if (hw.isRevision) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingLG),
              child: AppButton(
                label: 'revision_title'.tr(),
                onPressed: () => context.pushReplacement(
                  AppPaths.revision(homeworkId),
                ),
              ),
            ),
          );
        }
        final answersAsync = ref.watch(homeworkAnswersProvider(homeworkId));
        final answers = answersAsync.valueOrNull ?? base.draft;
        final answersNotifier =
            ref.read(homeworkAnswersProvider(homeworkId).notifier);
        final submitting = ref.watch(homeworkSubmittingProvider(homeworkId));
        final offline = isOffline(ref);
        final due = HomeworkDeadlineLogic.effectiveDueAt(
          homework: hw,
          studentDeadline: base.deadline,
        );
        return ListView(
          padding: const EdgeInsets.all(Dimensions.paddingMD),
          children: [
            Text(hw.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: Dimensions.paddingXS),
            Text('homework_due'.tr(namedArgs: {'date': formatDateTime(due)})),
            if (base.submission != null) ...[
              const SizedBox(height: Dimensions.paddingSM),
              Row(
                children: [
                  Expanded(child: Text('homework_latest_note'.tr())),
                  TextButton(
                    onPressed: () => context.push(
                      AppPaths.homeworkResult(homeworkId),
                    ),
                    child: Text('homework_view_result'.tr()),
                  ),
                ],
              ),
            ],
            if (!base.canSubmit) ...[
              const SizedBox(height: Dimensions.paddingSM),
              Text(
                'homework_past_due'.tr(),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: Dimensions.paddingMD),
            if (base.questions.isEmpty)
              const AppEmptyState(messageKey: 'homework_empty')
            else
              for (var i = 0; i < base.questions.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: Dimensions.paddingSM),
                  child: QuestionInputCard(
                    header: Text('${i + 1}.'),
                    questionText: base.questions[i].text,
                    type: base.questions[i].type,
                    points: base.questions[i].points,
                    options: base.questions[i].options,
                    value: answers[base.questions[i].id],
                    enabled: base.canSubmit && !submitting,
                    onChanged: (v) =>
                        answersNotifier.setAnswer(base.questions[i].id, v),
                  ),
                ),
            const SizedBox(height: Dimensions.paddingMD),
            AppButton(
              label: (base.submission == null
                      ? 'homework_submit'
                      : 'homework_resubmit')
                  .tr(),
              isLoading: submitting,
              icon: Icons.send,
              onPressed: (!base.canSubmit || submitting || offline)
                  ? null
                  : () async {
                      ref
                          .read(homeworkSubmittingProvider(homeworkId).notifier)
                          .state = true;
                      final res = await answersNotifier.submit();
                      if (!context.mounted) return;
                      ref
                          .read(homeworkSubmittingProvider(homeworkId).notifier)
                          .state = false;
                      res.fold(
                        (f) => showFailure(context, f),
                        (_) {
                          showSuccess(context, 'homework_submitted'.tr());
                          context.pushReplacement(
                            AppPaths.homeworkResult(homeworkId),
                          );
                        },
                      );
                    },
            ),
          ],
        );
      },
    );
  }
}
