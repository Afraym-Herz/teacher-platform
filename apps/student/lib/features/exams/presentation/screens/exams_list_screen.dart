import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/app_paths.dart';
import '../providers/exam_providers.dart';
import '../widgets/exam_list_card.dart';

class ExamsListScreen extends ConsumerWidget {
  const ExamsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(studentExamsOverviewProvider);
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(studentExamsOverviewProvider),
      data: (rows) => RefreshIndicator(
        onRefresh: () async => ref.invalidate(studentExamsOverviewProvider),
        child: rows.isEmpty
            ? ListView(
                children: [
                  const SizedBox(height: Dimensions.paddingXL * 2),
                  AppEmptyState(messageKey: 'exams_empty'),
                ],
              )
            : ListView.builder(
                padding: const EdgeInsets.all(Dimensions.paddingMD),
                itemCount: rows.length,
                itemBuilder: (context, index) {
                  final row = rows[index];
                  return FadeInUp(
                    delay: Duration(milliseconds: 50 * index),
                    child: ExamListCard(
                      exam: row.exam,
                      submission: row.submission,
                      window: row.window,
                      onTap: () {
                        final sub = row.submission;
                        if (sub != null &&
                            sub.status == ExamSubmissionStatus.inProgress) {
                          context.push(AppPaths.examTaking(row.exam.id));
                        } else if (sub != null) {
                          context.push(AppPaths.examResult(row.exam.id));
                        } else {
                          context.push(AppPaths.examRules(row.exam.id));
                        }
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
