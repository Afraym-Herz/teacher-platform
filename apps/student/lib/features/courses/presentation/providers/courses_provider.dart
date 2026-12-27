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

final lessonDetailProvider =
    FutureProvider.family<({Lesson? lesson, bool isUnlocked, LessonVideo? video}), String>(
  (ref, lessonId) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    final lesson = (await ref.read(courseServiceProvider).getLesson(lessonId))
        .fold((_) => null, (l) => l);
    if (uid == null || lesson == null) {
      return (lesson: lesson, isUnlocked: false, video: null);
    }
    final unlocked = (await ref
            .read(unlockServiceProvider)
            .isLessonUnlocked(uid: uid, lessonId: lessonId))
        .getOrElse(() => false);
    if (!unlocked) return (lesson: lesson, isUnlocked: false, video: null);
    final video = (await ref.read(videoServiceProvider).getPlayback(lessonId))
        .fold((_) => null, (v) => v);
    return (lesson: lesson, isUnlocked: true, video: video);
  },
);

