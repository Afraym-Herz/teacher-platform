import 'dart:typed_data';

import '../../../../core/result/result.dart';
import '../entities/course.dart';
import '../entities/lesson.dart';
import '../entities/lesson_attachment.dart';

/// Repository contract for courses, lessons, and PDF attachments.
abstract interface class CourseRepository {
  FutureResult<List<Course>> getCourses({required bool publishedOnly});
  FutureResult<Course?> getCourse(String courseId);
  FutureResult<Course> saveCourse(Course course);
  FutureResult<Unit> setCoursePublished({
    required String courseId,
    required bool isPublished,
  });
  FutureResult<Unit> deleteDraftCourse(String courseId);

  FutureResult<List<Lesson>> getLessons({
    required String courseId,
    required bool publishedOnly,
  });
  FutureResult<List<Lesson>> getLessonsByIds(List<String> lessonIds);
  FutureResult<Lesson?> getLesson(String lessonId);
  FutureResult<Lesson> saveLesson(Lesson lesson);
  FutureResult<Unit> setLessonPublished({
    required String lessonId,
    required bool isPublished,
  });
  FutureResult<Unit> deleteDraftLesson(String lessonId);

  FutureResult<LessonAttachment> uploadAttachment({
    required String courseId,
    required String lessonId,
    required String fileName,
    required Uint8List bytes,
  });
  FutureResult<String> getAttachmentUrl(String storagePath);
  FutureResult<Unit> deleteAttachment(String storagePath);
}

