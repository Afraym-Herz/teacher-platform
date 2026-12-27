import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final studentCoursesProvider = FutureProvider<List<Course>>((ref) async {
  final res = await ref.read(courseServiceProvider).getPublishedCourses();
  return res.fold((f) => throw f, (list) => list);
});

final studentCourseLessonsProvider =
    FutureProvider.family<List<Lesson>, String>((ref, courseId) async {
  final res = await ref
      .read(courseServiceProvider)
      .getCourseLessons(courseId, publishedOnly: true);
  return res.fold((f) => throw f, (list) => list);
});

final studentCourseDetailProvider = FutureProvider.family<
    ({
      Course? course,
      List<Lesson> lessons,
      Set<String> unlockedLessonIds,
    }), String>(
  (ref, courseId) async {
    final course = (await ref.read(courseServiceProvider).getCourse(courseId))
        .fold((_) => null, (c) => c);
    if (course == null || !course.isPublished) {
      return (
        course: null,
        lessons: const <Lesson>[],
        unlockedLessonIds: const <String>{},
      );
    }
    final lessons = await ref.watch(studentCourseLessonsProvider(courseId).future);
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    final unlocked = <String>{};
    if (uid != null) {
      final unlockSvc = ref.read(unlockServiceProvider);
      for (final lesson in lessons) {
        final res = await unlockSvc.isLessonUnlocked(
          uid: uid,
          lessonId: lesson.id,
        );
        if (res.getOrElse(() => false)) unlocked.add(lesson.id);
      }
    }
    return (
      course: course,
      lessons: lessons,
      unlockedLessonIds: unlocked,
    );
  },
);

class LessonDetail {
  const LessonDetail({
    required this.lesson,
    required this.course,
    required this.isUnlocked,
    this.video,
    this.progress,
    this.prerequisiteTitle,
    this.homeworks = const [],
  });

  final Lesson? lesson;
  final Course? course;
  final bool isUnlocked;
  final LessonVideo? video;
  final WatchProgress? progress;
  final String? prerequisiteTitle;
  final List<Homework> homeworks;
}

final lessonDetailProvider =
    FutureProvider.family<LessonDetail, String>((ref, lessonId) async {
  final uid = ref.read(authServiceProvider).currentSession?.uid;
  final lesson = (await ref.read(courseServiceProvider).getLesson(lessonId))
      .fold((_) => null, (l) => l);
  if (isLessonUnavailable(lesson)) {
    return const LessonDetail(lesson: null, course: null, isUnlocked: false);
  }
  final validLesson = lesson!;
  final course = (await ref
          .read(courseServiceProvider)
          .getCourse(validLesson.courseId))
      .fold((_) => null, (c) => c);
  if (course == null || !course.isPublished) {
    return const LessonDetail(lesson: null, course: null, isUnlocked: false);
  }
  String? prerequisiteTitle;
  if (validLesson.prerequisiteLessonId != null) {
    final pre = (await ref
            .read(courseServiceProvider)
            .getLesson(validLesson.prerequisiteLessonId!))
        .fold((_) => null, (l) => l);
    prerequisiteTitle = pre?.title;
  }
  if (uid == null) {
    return LessonDetail(
      lesson: validLesson,
      course: course,
      isUnlocked: false,
      prerequisiteTitle: prerequisiteTitle,
    );
  }
  final unlocked = (await ref
          .read(unlockServiceProvider)
          .isLessonUnlocked(uid: uid, lessonId: lessonId))
      .getOrElse(() => false);
  if (!unlocked) {
    return LessonDetail(
      lesson: validLesson,
      course: course,
      isUnlocked: false,
      prerequisiteTitle: prerequisiteTitle,
    );
  }
  final video = (await ref.read(videoServiceProvider).getPlayback(lessonId))
      .fold((_) => null, (v) => v);
  final progress = (await ref
          .read(videoServiceProvider)
          .getProgress(uid: uid, lessonId: lessonId))
      .fold((_) => null, (p) => p);
  final homeworks = (await ref.read(homeworkServiceProvider).getHomeworksForLesson(
        lessonId: lessonId,
        publishedOnly: true,
      ))
      .getOrElse(() => const <Homework>[]);
  return LessonDetail(
    lesson: validLesson,
    course: course,
    isUnlocked: true,
    video: video,
    progress: progress,
    prerequisiteTitle: prerequisiteTitle,
    homeworks: homeworks,
  );
});

bool isLessonUnavailable(Lesson? lesson) =>
    lesson == null || !lesson.isPublished;
