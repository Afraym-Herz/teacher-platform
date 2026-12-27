import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/app_paths.dart';
import '../../../../common/format_utils.dart';
import '../providers/exam_providers.dart';

class ExamRulesScreen extends ConsumerWidget {
  const ExamRulesScreen({super.key, required this.examId});

  final String examId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(examDetailProvider(examId));
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(examDetailProvider(examId)),
      data: (detail) {
        final exam = detail.exam;
        if (exam == null) {
          return const AppEmptyState(messageKey: 'common_not_found');
        }
        final now = ref.watch(serverClockProvider).now();
        final window = ExamLogic.windowState(exam: exam, now: now);
        final sub = detail.submission;
        final offline = isOffline(ref);
        return ListView(
          padding: const EdgeInsets.all(Dimensions.paddingMD),
          children: [
            Text(exam.title, style: Theme.of(context).textTheme.titleLarge),
            if (exam.description.isNotEmpty) ...[
              const SizedBox(height: Dimensions.paddingSM),
              Text(exam.description),
            ],
            const SizedBox(height: Dimensions.paddingMD),
            AppSectionCard(
              title: 'exams_rules_title'.tr(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _RuleRow(icon: Icons.schedule, text: 'exams_rule_window'.tr(
                    namedArgs: {
                      'start': formatDateTime(exam.startAt),
                      'end': formatDateTime(exam.endAt),
                    },
                  )),
                  _RuleRow(icon: Icons.timer_outlined, text:
                      'exams_rule_duration'.tr(
                    namedArgs: {'min': '${exam.durationMin}'},
                  )),
                  _RuleRow(icon: Icons.grade_outlined, text:
                      'exams_rule_points'.tr(
                    namedArgs: {'points': formatScore(exam.totalPoints)},
                  )),
                  _RuleRow(icon: Icons.lock_clock, text: 'exams_rule_single'.tr()),
                  _RuleRow(icon: Icons.warning_amber, text:
                      'exams_leave_warning'.tr()),
                ],
              ),
            ),
            const SizedBox(height: Dimensions.paddingSM),
            if (sub != null && sub.status == ExamSubmissionStatus.inProgress)
              AppButton(
                label: 'exams_resume'.tr(),
                icon: Icons.play_arrow,
                onPressed: offline
                    ? null
                    : () => context.push(AppPaths.examTaking(examId)),
              )
            else if (sub != null)
              AppButton(
                label: 'exams_view_result'.tr(),
                icon: Icons.assessment_outlined,
                onPressed: () => context.push(AppPaths.examResult(examId)),
              )
            else ...[
              if (window == ExamWindowState.upcoming)
                Padding(
                  padding: const EdgeInsets.only(bottom: Dimensions.paddingSM),
                  child: Text('exams_starts_at'.tr(namedArgs: {
                    'date': formatDateTime(exam.startAt),
                  })),
                ),
              if (window == ExamWindowState.closed)
                Padding(
                  padding: const EdgeInsets.only(bottom: Dimensions.paddingSM),
                  child: Text('exams_window_closed'.tr()),
                ),
              AppButton(
                label: 'exams_start'.tr(),
                icon: Icons.play_arrow,
                onPressed: window != ExamWindowState.open || offline
                    ? null
                    : () => _confirmStart(context),
              ),
            ],
          ],
        );
      },
    );
  }

  Future<void> _confirmStart(BuildContext context) async {
    final ok = await confirmAction(
      context,
      titleKey: 'exams_start',
      messageKey: 'exams_rule_single',
      confirmKey: 'exams_start',
    );
    if (ok && context.mounted) context.push(AppPaths.examTaking(examId));
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Dimensions.paddingSM),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: Dimensions.iconSM),
          const SizedBox(width: Dimensions.paddingSM),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
