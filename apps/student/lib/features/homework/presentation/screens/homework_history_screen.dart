import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/app_paths.dart';
import '../../../../common/format_utils.dart';
import '../providers/homework_providers.dart';
import '../widgets/status_chip.dart';

class HomeworkHistoryScreen extends ConsumerWidget {
  const HomeworkHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(studentHomeworkHistoryProvider);
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(studentHomeworkHistoryProvider),
      data: (rows) => RefreshIndicator(
        onRefresh: () async => ref.invalidate(studentHomeworkHistoryProvider),
        child: rows.isEmpty
            ? ListView(
                children: [
                  const SizedBox(height: Dimensions.paddingXL * 2),
                  AppEmptyState(messageKey: 'homework_empty'),
                ],
              )
            : ListView.builder(
                padding: const EdgeInsets.all(Dimensions.paddingMD),
                itemCount: rows.length,
                itemBuilder: (context, index) {
                  final row = rows[index];
                  final hw = row.homework;
                  return Card(
                    margin: const EdgeInsets.only(bottom: Dimensions.paddingSM),
                    child: ListTile(
                      title: Text(hw?.title ?? row.submission.homeworkId),
                      subtitle: Text(
                        formatDateTime(row.submission.submittedAt),
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          StudentStatusChip(
                            labelKey:
                                submissionStatusKey(row.submission.status),
                          ),
                          if (row.submission.finalScore != null)
                            Text(
                              '${formatScore(row.submission.finalScore)} / '
                              '${formatScore(hw?.totalPoints)}',
                            ),
                        ],
                      ),
                      onTap: () => context.push(
                        AppPaths.homeworkResult(row.submission.homeworkId),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
