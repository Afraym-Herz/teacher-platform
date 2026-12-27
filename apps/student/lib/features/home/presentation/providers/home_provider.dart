import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

/// Implements the MVP Plan §5 Home query strategy (no server-side joins).
class StudentHomeData {
  const StudentHomeData({
    required this.continueWatching,
    required this.upcomingExams,
    required this.pendingHomework,
    this.lessonsById = const {},
  });

  final List<WatchProgress> continueWatching;
  final List<Exam> upcomingExams;
  final List<Homework> pendingHomework;
  final Map<String, Lesson> lessonsById;

  Lesson? lessonFor(String id) => lessonsById[id];
}

final studentHomeProvider = FutureProvider<StudentHomeData>((ref) async {
  final session = ref.read(authServiceProvider).currentSession;
  if (session == null) {
    return const StudentHomeData(
      continueWatching: [],
      upcomingExams: [],
      pendingHomework: [],
      lessonsById: {},
    );
  }
  final courseSvc = ref.read(courseServiceProvider);
  final coursesRes = await courseSvc.getPublishedCourses();
  final courses = coursesRes.getOrElse(() => const []);
  final lessonIds = <String>[];
  for (final course in courses) {
    final lRes = await courseSvc.getCourseLessons(course.id, publishedOnly: true);
    lRes.fold((_) {}, (ls) => lessonIds.addAll(ls.map((l) => l.id)));
  }

  final cwRes = await ref.read(videoServiceProvider).getContinueWatching(session.uid);
  final hwRes = await ref.read(homeworkServiceProvider).getPendingHomework(
        publishedLessonIds: lessonIds,
        studentUid: session.uid,
      );
  final examRes = await ref.read(examServiceProvider).getExams(
        publishedOnly: true,
        limit: 10,
      );
  final now = ref.read(serverClockProvider).now();
  final exams = examRes
      .getOrElse(() => const [])
      .where((e) => ExamLogic.windowState(exam: e, now: now) != ExamWindowState.closed)
      .toList();

  final continueWatching = cwRes.getOrElse(() => const []);
  final lessonMap = <String, Lesson>{};
  if (continueWatching.isNotEmpty) {
    final lessonRes = await courseSvc.getLessonsByIds(
      continueWatching.map((p) => p.lessonId).toList(),
    );
    for (final lesson in lessonRes.getOrElse(() => const [])) {
      lessonMap[lesson.id] = lesson;
    }
  }

  return StudentHomeData(
    continueWatching: continueWatching,
    upcomingExams: exams,
    pendingHomework: hwRes.getOrElse(() => const []),
    lessonsById: lessonMap,
  );
});
