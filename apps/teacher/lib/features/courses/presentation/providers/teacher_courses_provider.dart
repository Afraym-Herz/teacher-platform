import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final teacherCoursesProvider = FutureProvider<List<Course>>((ref) async {
  final res = await ref.read(courseServiceProvider).getAllCourses();
  return res.fold((f) => throw f, (list) => list);
});

final teacherLessonsProvider =
    FutureProvider.family<List<Lesson>, String>((ref, courseId) async {
  final res = await ref
      .read(courseServiceProvider)
      .getCourseLessons(courseId, publishedOnly: false);
  return res.fold((f) => throw f, (list) => list);
});

