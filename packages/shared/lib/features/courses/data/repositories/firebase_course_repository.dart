import 'dart:typed_data';

import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/course.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/lesson_attachment.dart';
import '../../domain/repositories/course_repository.dart';
import '../datasources/firebase_course_datasource.dart';

class FirebaseCourseRepository implements CourseRepository {
  const FirebaseCourseRepository(this._datasource);

  final FirebaseCourseDatasource _datasource;

  @override
  FutureResult<List<Course>> getCourses({required bool publishedOnly}) =>
      _guard(() async => (await _datasource.getCourses(
            publishedOnly: publishedOnly,
          ))
              .map((m) => m.toDomain())
              .toList());

  @override
  FutureResult<Course?> getCourse(String courseId) =>
      _guard(() async => (await _datasource.getCourse(courseId))?.toDomain());

  @override
  FutureResult<Course> saveCourse(Course course) =>
      _guard(() async => (await _datasource.saveCourse(course)).toDomain());

  @override
  FutureResult<Unit> setCoursePublished({
    required String courseId,
    required bool isPublished,
  }) =>
      _guard(() async {
        await _datasource.setCoursePublished(courseId, isPublished);
        return unit;
      });

  @override
  FutureResult<Unit> deleteDraftCourse(String courseId) => _guard(() async {
        await _datasource.deleteCourse(courseId);
        return unit;
      });

  @override
  FutureResult<List<Lesson>> getLessons({
    required String courseId,
    required bool publishedOnly,
  }) =>
      _guard(() async => (await _datasource.getLessons(courseId, publishedOnly))
          .map((m) => m.toDomain())
          .toList());

  @override
  FutureResult<List<Lesson>> getLessonsByIds(List<String> lessonIds) =>
      _guard(() async => (await _datasource.getLessonsByIds(lessonIds))
          .map((m) => m.toDomain())
          .toList());

  @override
  FutureResult<Lesson?> getLesson(String lessonId) =>
      _guard(() async => (await _datasource.getLesson(lessonId))?.toDomain());

  @override
  FutureResult<Lesson> saveLesson(Lesson lesson) =>
      _guard(() async => (await _datasource.saveLesson(lesson)).toDomain());

  @override
  FutureResult<Unit> setLessonPublished({
    required String lessonId,
    required bool isPublished,
  }) =>
      _guard(() async {
        await _datasource.setLessonPublished(lessonId, isPublished);
        return unit;
      });

  @override
  FutureResult<Unit> deleteDraftLesson(String lessonId) => _guard(() async {
        await _datasource.deleteLesson(lessonId);
        return unit;
      });

  @override
  FutureResult<LessonAttachment> uploadAttachment({
    required String courseId,
    required String lessonId,
    required String fileName,
    required Uint8List bytes,
  }) =>
      _guard(() => _datasource.uploadAttachment(
            courseId: courseId,
            lessonId: lessonId,
            fileName: fileName,
            bytes: bytes,
          ));

  @override
  FutureResult<String> getAttachmentUrl(String storagePath) =>
      _guard(() => _datasource.getAttachmentUrl(storagePath));

  @override
  FutureResult<Unit> deleteAttachment(String storagePath) => _guard(() async {
        await _datasource.deleteAttachment(storagePath);
        return unit;
      });

  FutureResult<T> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (error) {
      return Left(mapUnknownException(error));
    }
  }
}

