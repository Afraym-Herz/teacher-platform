import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../common/app_paths.dart';
import '../../../../common/format_utils.dart';
import '../../../../common/ui_helpers.dart';

/// Course summary card used on My Courses.
class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: Dimensions.paddingMD),
      child: ListTile(
        leading: const Icon(Icons.menu_book_outlined),
        title: Text(course.title),
        subtitle: course.description.isEmpty ? null : Text(course.description),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(AppPaths.course(course.id)),
      ),
    );
  }
}

/// Lesson row with unlock status indicator.
class LessonTile extends StatelessWidget {
  const LessonTile({
    super.key,
    required this.courseId,
    required this.lesson,
    required this.isUnlocked,
  });

  final String courseId;
  final Lesson lesson;
  final bool isUnlocked;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: Dimensions.paddingSM),
      child: ListTile(
        leading: Icon(
          isUnlocked ? Icons.play_circle_outline : Icons.lock_outline,
        ),
        title: Text(lesson.title),
        subtitle: Text(
          isUnlocked
              ? formatDuration(lesson.durationSec)
              : 'courses_locked'.tr(),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(AppPaths.lesson(courseId, lesson.id)),
      ),
    );
  }
}

/// Protected PDF attachment row that resolves its URL on tap.
class AttachmentTile extends ConsumerWidget {
  const AttachmentTile({super.key, required this.attachment});

  final LessonAttachment attachment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.picture_as_pdf_outlined),
      title: Text(attachment.name),
      subtitle: Text(
        '${(attachment.size / (1024 * 1024)).toStringAsFixed(1)} MB',
      ),
      trailing: const Icon(Icons.open_in_new),
      onTap: () async {
        final res = await ref
            .read(courseServiceProvider)
            .getAttachmentUrl(attachment.storagePath);
        if (!context.mounted) return;
        await res.fold(
          (f) async => showFailure(context, f),
          (url) => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
        );
      },
    );
  }
}

/// Homework / revision row for a lesson.
class LessonHomeworkTile extends StatelessWidget {
  const LessonHomeworkTile({super.key, required this.homework});

  final Homework homework;

  @override
  Widget build(BuildContext context) {
    final route = homework.isRevision
        ? AppPaths.revision(homework.id)
        : AppPaths.homeworkAttempt(homework.id);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        homework.isRevision ? Icons.auto_stories : Icons.assignment_outlined,
      ),
      title: Text(homework.title),
      subtitle: Text(
        homework.isRevision
            ? 'revision_title'.tr()
            : 'homework_due'.tr(
                namedArgs: {'date': formatDateTime(homework.dueAt)},
              ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push(route),
    );
  }
}
