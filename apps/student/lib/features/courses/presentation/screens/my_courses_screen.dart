import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../providers/courses_provider.dart';
import '../widgets/course_widgets.dart';

class MyCoursesScreen extends ConsumerWidget {
  const MyCoursesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(studentCoursesProvider);
    return AppAsyncView<List<Course>>(
      value: courses,
      onRetry: () => ref.invalidate(studentCoursesProvider),
      data: (list) => RefreshIndicator(
        onRefresh: () async => ref.invalidate(studentCoursesProvider),
        child: list.isEmpty
            ? ListView(
                children: const [
                  SizedBox(height: Dimensions.paddingXL * 2),
                  AppEmptyState(messageKey: 'courses_empty'),
                ],
              )
            : ListView(
                padding: const EdgeInsets.all(Dimensions.paddingMD),
                children: [
                  for (var i = 0; i < list.length; i++)
                    FadeInUp(
                      delay: Duration(milliseconds: 60 * i),
                      child: CourseCard(course: list[i]),
                    ),
                ],
              ),
      ),
    );
  }
}
