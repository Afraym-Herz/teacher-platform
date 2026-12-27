import 'dart:typed_data';

import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../entities/course.dart';
import '../entities/lesson.dart';
import '../entities/lesson_attachment.dart';
import '../repositories/course_repository.dart';

/// Business service for courses, lessons, session catalog cache & attachments.
class CourseService {
  CourseService(this._repository);

  final CourseRepository _repository;
  List<Course>? _cachedCourses;
  final Map<String, List<Lesson>> _cachedLessons = {};

  FutureResult<List<Course>> getPublishedCourses({bool refresh = false}) async {
    if (!refresh && _cachedCourses != null) return Right(_cachedCourses!);
    final res = await _repository.getCourses(publishedOnly: true);
    res.fold((_) {}, (courses) => _cachedCourses = courses);
    return res;
  }

  FutureResult<List<Course>> getAllCourses() =>
      _repository.getCourses(publishedOnly: false);

  FutureResult<List<Lesson>> getCourseLessons(
    String courseId, {
    required bool publishedOnly,
    bool refresh = false,
  }) async {
    if (publishedOnly && !refresh && _cachedLessons.containsKey(courseId)) {
      return Right(_cachedLessons[courseId]!);
    }
    final res = await _repository.getLessons(
      courseId: courseId,
      publishedOnly: publishedOnly,
    );
    if (publishedOnly) {
      res.fold((_) {}, (lessons) => _cachedLessons[courseId] = lessons);
    }
    return res;
  }

  FutureResult<List<Lesson>> getLessonsByIds(List<String> ids) =>
      _repository.getLessonsByIds(ids);

  FutureResult<Lesson?> getLesson(String lessonId) =>
      _repository.getLesson(lessonId);

  FutureResult<Course> saveCourse(Course course) =>
      _repository.saveCourse(course);

  FutureResult<Unit> setCoursePublished(String courseId, bool isPublished) =>
      _repository.setCoursePublished(
        courseId: courseId,
        isPublished: isPublished,
      );

  FutureResult<Unit> deleteDraftCourse(Course course) {
    if (course.isPublished) return Future.value(Left(Failure.conflict()));
    return _repository.deleteDraftCourse(course.id);
  }

  FutureResult<Lesson> saveLesson(Lesson lesson) =>
      _repository.saveLesson(lesson);

  FutureResult<Unit> setLessonPublished(String lessonId, bool isPublished) =>
      _repository.setLessonPublished(
        lessonId: lessonId,
        isPublished: isPublished,
      );

  FutureResult<LessonAttachment> uploadPdfAttachment({
    required String courseId,
    required String lessonId,
    required String fileName,
    required Uint8List bytes,
  }) {
    if (bytes.length > FirebaseConstants.maxAttachmentBytes) {
      return Future.value(Left(Failure.validation('error_validation')));
    }
    return _repository.uploadAttachment(
      courseId: courseId,
      lessonId: lessonId,
      fileName: fileName,
      bytes: bytes,
    );
  }

  FutureResult<String> getAttachmentUrl(String storagePath) =>
      _repository.getAttachmentUrl(storagePath);

  void clearCache() {
    _cachedCourses = null;
    _cachedLessons.clear();
  }
}

