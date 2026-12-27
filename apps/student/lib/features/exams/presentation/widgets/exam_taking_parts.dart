import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/app_paths.dart';
import '../../../../common/format_utils.dart';

/// Header with countdown timer and remaining question count.
class ExamTimerBar extends StatelessWidget {
  const ExamTimerBar({
    super.key,
    required this.title,
    required this.remaining,
    required this.locked,
  });

  final String title;
  final Duration remaining;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final urgent = remaining.inMinutes < 1;
    return AppSectionCard(
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Icon(
            Icons.timer_outlined,
            color: urgent ? scheme.error : scheme.primary,
            size: Dimensions.iconSM,
          ),
          const SizedBox(width: Dimensions.paddingXS),
          Text(
            locked ? 'exams_time_up'.tr() : formatCountdown(remaining),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: urgent ? scheme.error : null,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
          ),
        ],
      ),
    );
  }
}

/// Banner shown when the final submit could not reach the server.
class ExamSubmitFailureBanner extends StatelessWidget {
  const ExamSubmitFailureBanner({
    super.key,
    required this.offline,
    required this.onRetry,
  });

  final bool offline;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AppSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.cloud_off, color: AppColors.warning),
              const SizedBox(width: Dimensions.paddingSM),
              Expanded(child: Text('exams_not_submitted_offline'.tr())),
            ],
          ),
          const SizedBox(height: Dimensions.paddingSM),
          AppButton(
            label: 'exams_retry_submit'.tr(),
            isOutlined: true,
            onPressed: offline ? null : onRetry,
          ),
        ],
      ),
    );
  }
}

/// Final confirmed state shown after the submission is acknowledged.
class ExamConfirmedView extends StatelessWidget {
  const ExamConfirmedView({super.key, required this.examId});

  final String examId;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(Dimensions.paddingLG),
        child: ZoomIn(
          child: AppSectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.check_circle,
                  size: Dimensions.iconLG * 2,
                  color: AppColors.success,
                ),
                const SizedBox(height: Dimensions.paddingMD),
                Text(
                  'exams_submitted'.tr(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: Dimensions.paddingSM),
                Text(
                  'exams_submitted_body'.tr(),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: Dimensions.paddingLG),
                AppButton(
                  label: 'exams_view_result'.tr(),
                  onPressed: () => context.pushReplacement(
                    AppPaths.examResult(examId),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
