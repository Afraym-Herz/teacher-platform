import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../providers/courses_provider.dart';
import '../widgets/course_widgets.dart';

class CourseScreen extends ConsumerWidget {
  const CourseScreen({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(studentCourseDetailProvider(courseId));
    return AppAsyncView(
      value: detail,
      onRetry: () => ref.invalidate(studentCourseDetailProvider(courseId)),
      data: (data) {
        final course = data.course;
        if (course == null) {
          return const AppEmptyState(messageKey: 'common_not_found');
        }
        return RefreshIndicator(
          onRefresh: () async =>
              ref.invalidate(studentCourseDetailProvider(courseId)),
          child: ListView(
            padding: const EdgeInsets.all(Dimensions.paddingMD),
            children: [
              Text(course.title, style: Theme.of(context).textTheme.titleLarge),
              if (course.description.isNotEmpty) ...[
                const SizedBox(height: Dimensions.paddingSM),
                Text(course.description),
              ],
              const SizedBox(height: Dimensions.paddingMD),
              AppFeatureHeader(title: 'courses_lessons'.tr()),
              if (data.lessons.isEmpty)
                const AppEmptyState(messageKey: 'courses_no_lessons')
              else
                for (var i = 0; i < data.lessons.length; i++)
                  FadeInUp(
                    delay: Duration(milliseconds: 40 * i),
                    child: LessonTile(
                      courseId: courseId,
                      lesson: data.lessons[i],
                      isUnlocked:
                          data.unlockedLessonIds.contains(data.lessons[i].id),
                    ),
                  ),
            ],
          ),
        );
      },
    );
  }
}
