import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../../common/format_utils.dart';

/// One published exam row with window state and attempt status.
class ExamListCard extends StatelessWidget {
  const ExamListCard({
    super.key,
    required this.exam,
    required this.submission,
    required this.window,
    required this.onTap,
  });

  final Exam exam;
  final ExamSubmission? submission;
  final ExamWindowState window;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final sub = submission;
    final statusKey = sub != null
        ? examSubmissionStatusKey(sub.status)
        : switch (window) {
            ExamWindowState.upcoming => 'exams_upcoming',
            ExamWindowState.open => 'exams_open',
            ExamWindowState.closed => 'exams_closed',
          };
    final trailingKey = sub != null && sub.status == ExamSubmissionStatus.graded
        ? null
        : (window == ExamWindowState.open && sub == null
            ? 'exams_start'
            : statusKey);
    return Card(
      margin: const EdgeInsets.only(bottom: Dimensions.paddingSM),
      child: ListTile(
        leading: const Icon(Icons.quiz_outlined),
        title: Text(exam.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: Dimensions.paddingXS),
            Text(formatDateTime(exam.startAt)),
            Text('exam_window_end'.tr(namedArgs: {
              'date': formatDateTime(exam.endAt),
            })),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              trailingKey == null
                  ? formatScore(sub?.finalScore)
                  : trailingKey.tr(),
              style: Theme.of(context).textTheme.labelMedium,
            ),
            if (sub != null && sub.status == ExamSubmissionStatus.graded)
              Text(
                '${formatScore(sub.finalScore)} / ${formatScore(exam.totalPoints)}',
                style: Theme.of(context).textTheme.labelSmall,
              ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
