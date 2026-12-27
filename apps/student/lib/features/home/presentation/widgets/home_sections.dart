import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/app_paths.dart';
import '../../../../common/format_utils.dart';

/// "Continue watching" horizontal cards with resume progress.
class ContinueWatchingSection extends StatelessWidget {
  const ContinueWatchingSection({
    super.key,
    required this.items,
    required this.lessonsById,
  });

  final List<WatchProgress> items;
  final Map<String, Lesson> lessonsById;

  @override
  Widget build(BuildContext context) {
    return AppSectionCard(
      title: 'home_continue_watching'.tr(),
      child: items.isEmpty
          ? AppEmptyState(messageKey: 'home_no_continue')
          : Column(
              children: [
                for (final p in items)
                  if (lessonsById[p.lessonId] case final lesson?)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.play_circle_outline),
                      title: Text(lesson.title),
                      subtitle: LinearProgressIndicator(
                        value: CompletionLogic.progressRatio(
                          watchedSeconds: p.watchedSeconds,
                          durationSec: lesson.durationSec,
                        ),
                      ),
                      trailing: Text('common_resume'.tr()),
                      onTap: () => context.push(
                        AppPaths.lesson(lesson.courseId, lesson.id),
                      ),
                    ),
              ],
            ),
    );
  }
}

/// Upcoming / open exams list.
class UpcomingExamsSection extends StatelessWidget {
  const UpcomingExamsSection({super.key, required this.exams, required this.now});

  final List<Exam> exams;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    return AppSectionCard(
      title: 'home_upcoming_exams'.tr(),
      child: exams.isEmpty
          ? AppEmptyState(messageKey: 'home_no_exams')
          : Column(
              children: [
                for (final exam in exams)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.quiz_outlined),
                    title: Text(exam.title),
                    subtitle: Text(formatDateTime(exam.startAt)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        context.push(AppPaths.examRules(exam.id)),
                  ),
              ],
            ),
    );
  }
}

/// Pending homework list linking to attempts.
class PendingHomeworkSection extends StatelessWidget {
  const PendingHomeworkSection({super.key, required this.items});

  final List<Homework> items;

  @override
  Widget build(BuildContext context) {
    return AppSectionCard(
      title: 'home_pending_homework'.tr(),
      child: items.isEmpty
          ? AppEmptyState(messageKey: 'home_no_homework')
          : Column(
              children: [
                for (final hw in items)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.assignment_outlined),
                    title: Text(hw.title),
                    subtitle: Text(
                      'homework_due'.tr(namedArgs: {'date': formatDateTime(hw.dueAt)}),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        context.push(AppPaths.homeworkAttempt(hw.id)),
                  ),
              ],
            ),
    );
  }
}
