import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/app_paths.dart';
import '../../../../common/format_utils.dart';
import '../providers/grades_provider.dart';

class GradesOverviewScreen extends ConsumerWidget {
  const GradesOverviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(studentGradesOverviewProvider);
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(studentGradesOverviewProvider),
      data: (data) {
        if (data.homework.isEmpty && data.exams.isEmpty) {
          return const AppEmptyState(messageKey: 'grades_empty');
        }
        return RefreshIndicator(
          onRefresh: () async =>
              ref.invalidate(studentGradesOverviewProvider),
          child: ListView(
            padding: const EdgeInsets.all(Dimensions.paddingMD),
            children: [
              _SectionHeader(title: 'homework_title'.tr()),
              if (data.homework.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(bottom: Dimensions.paddingMD),
                  child: AppEmptyState(messageKey: 'homework_empty'),
                )
              else
                for (final row in data.homework) _HomeworkGradeCard(row: row),
              _SectionHeader(title: 'exams_title'.tr()),
              if (data.exams.isEmpty)
                const AppEmptyState(messageKey: 'exams_empty')
              else
                for (final row in data.exams) _ExamGradeCard(row: row),
            ],
          ),
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: Dimensions.paddingSM),
        child: AppFeatureHeader(title: title),
      );
}

class _HomeworkGradeRow extends StatelessWidget {
  const _HomeworkGradeRow({required this.row});

  final HomeworkGradeRow row;

  @override
  Widget build(BuildContext context) {
    final sub = row.submission;
    final hw = row.homework;
    final graded = sub.status == SubmissionStatus.graded;
    return Card(
      margin: const EdgeInsets.only(bottom: Dimensions.paddingSM),
      child: ListTile(
        title: Text(hw?.title ?? sub.homeworkId),
        subtitle: Text(
          formatDateTime(sub.gradedAt ?? sub.submittedAt),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(graded
                ? '${formatScore(sub.finalScore ?? sub.autoScore)} / ${formatScore(hw?.totalPoints)}'
                : submissionStatusKey(sub.status).tr()),
            if (!graded) Text('common_pending_review'.tr()),
          ],
        ),
        onTap: () =>
            context.push(AppPaths.homeworkResult(sub.homeworkId)),
      ),
    );
  }
}

class _HomeworkGradeCard extends StatelessWidget {
  const _HomeworkGradeCard({required this.row});

  final HomeworkGradeRow row;

  @override
  Widget build(BuildContext context) => _HomeworkGradeRow(row: row);
}

class _ExamGradeCard extends StatelessWidget {
  const _ExamGradeCard({required this.row});

  final ExamGradeRow row;

  @override
  Widget build(BuildContext context) {
    final sub = row.submission;
    final exam = row.exam;
    final graded = sub.status == ExamSubmissionStatus.graded;
    return Card(
      margin: const EdgeInsets.only(bottom: Dimensions.paddingSM),
      child: ListTile(
        title: Text(exam?.title ?? sub.examId),
        subtitle: Text(formatDateTime(sub.gradedAt ?? sub.submittedAt)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              (graded || sub.status == ExamSubmissionStatus.needsReview)
                  ? '${formatScore(sub.finalScore ?? sub.autoScore)} / ${formatScore(exam?.totalPoints)}'
                  : examSubmissionStatusKey(sub.status).tr(),
            ),
            if (sub.status == ExamSubmissionStatus.needsReview)
              Text('common_pending_review'.tr()),
          ],
        ),
        onTap: () => context.push(AppPaths.examResult(sub.examId)),
      ),
    );
  }
}
