import 'dart:typed_data';

import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../entities/course.dart';
import '../entities/lesson.dart';
import '../entities/lesson_attachment.dart';
import '../repositories/course_repository.dart';

typedef CourseAuditLogger = Future<void> Function(
  String action,
  String targetType,
  String targetId,
  Map<String, dynamic> details,
);

/// Business service for courses, lessons, session catalog cache & attachments.
class CourseService {
  CourseService(this._repository, {CourseAuditLogger? auditLogger})
      : _logAudit = auditLogger;

  final CourseRepository _repository;
  final CourseAuditLogger? _logAudit;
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

  FutureResult<Course?> getCourse(String courseId) =>
      _repository.getCourse(courseId);

  FutureResult<List<Lesson>> getLessonsByIds(List<String> ids) =>
      _repository.getLessonsByIds(ids);

  FutureResult<Lesson?> getLesson(String lessonId) =>
      _repository.getLesson(lessonId);

  FutureResult<Course> saveCourse(Course course) async {
    final res = await _repository.saveCourse(course);
    await res.fold(
      (_) async {},
      (saved) => _logAudit?.call('saveCourse', 'course', saved.id, {
        'title': saved.title,
      }),
    );
    return res;
  }

  FutureResult<Unit> setCoursePublished(String courseId, bool isPublished) async {
    final res = await _repository.setCoursePublished(
      courseId: courseId,
      isPublished: isPublished,
    );
    await res.fold(
      (_) async {},
      (_) => _logAudit?.call(
        isPublished ? 'publishCourse' : 'unpublishCourse',
        'course',
        courseId,
        {},
      ),
    );
    return res;
  }

  FutureResult<Unit> deleteDraftCourse(Course course) async {
    if (course.isPublished) return Left(Failure.conflict());
    final res = await _repository.deleteDraftCourse(course.id);
    await res.fold(
      (_) async {},
      (_) => _logAudit?.call('deleteCourse', 'course', course.id, {}),
    );
    return res;
  }

  FutureResult<Lesson> saveLesson(Lesson lesson) async {
    final res = await _repository.saveLesson(lesson);
    await res.fold(
      (_) async {},
      (saved) => _logAudit?.call('saveLesson', 'lesson', saved.id, {
        'title': saved.title,
      }),
    );
    return res;
  }

  FutureResult<Unit> setLessonPublished(String lessonId, bool isPublished) async {
    final res = await _repository.setLessonPublished(
      lessonId: lessonId,
      isPublished: isPublished,
    );
    await res.fold(
      (_) async {},
      (_) => _logAudit?.call(
        isPublished ? 'publishLesson' : 'unpublishLesson',
        'lesson',
        lessonId,
        {},
      ),
    );
    return res;
  }

  FutureResult<Unit> deleteDraftLesson(Lesson lesson) async {
    if (lesson.isPublished) return Left(Failure.conflict());
    final res = await _repository.deleteDraftLesson(lesson.id);
    await res.fold(
      (_) async {},
      (_) => _logAudit?.call('deleteLesson', 'lesson', lesson.id, {}),
    );
    return res;
  }

  FutureResult<Unit> deleteAttachment(String storagePath) =>
      _repository.deleteAttachment(storagePath);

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
