import '../entities/course.dart';
import '../entities/lesson.dart';

/// Pure Dart single-class lesson access and advisory prerequisite rules.
abstract final class LessonAccessLogic {
  /// Returns true when both course and lesson are published for active student.
  static bool canAccessLesson({
    required bool isStudentActiveAndVerified,
    required Course course,
    required Lesson lesson,
  }) =>
      isStudentActiveAndVerified && course.isPublished && lesson.isPublished;

  /// Resolves advisory prerequisite label title (never blocks access).
  static String? prerequisiteTitle({
    required Lesson lesson,
    required Map<String, Lesson> lessonById,
  }) {
    final prereqId = lesson.prerequisiteLessonId;
    if (prereqId == null) return null;
    return lessonById[prereqId]?.title;
  }
}

