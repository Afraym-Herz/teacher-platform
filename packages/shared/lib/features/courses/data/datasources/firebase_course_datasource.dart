import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/chunk_utils.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../domain/entities/course.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/lesson_attachment.dart';
import '../models/course_model.dart';
import '../models/lesson_model.dart';

/// Firestore + Storage datasource for courses, lessons, and PDF attachments.
class FirebaseCourseDatasource {
  FirebaseCourseDatasource({
    required this._firestore,
    required this._storage,
    Uuid? uuid,
  })  : _uuid = uuid ?? const Uuid();

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;
  final Uuid _uuid;

  CollectionReference<Map<String, dynamic>> get _courses =>
      _firestore.collection(FirebaseConstants.courses);

  CollectionReference<Map<String, dynamic>> get _lessons =>
      _firestore.collection(FirebaseConstants.lessons);

  Future<List<CourseModel>> getCourses({required bool publishedOnly}) async {
    Query<Map<String, dynamic>> q = _courses;
    if (publishedOnly) q = q.where('isPublished', isEqualTo: true);
    final snap = await q.orderBy('order').get();
    return snap.docs
        .map((d) => CourseModel.fromJson({...d.data(), 'id': d.id}))
        .toList();
  }

  Future<CourseModel?> getCourse(String id) async {
    final s = await _courses.doc(id).get();
    if (!s.exists || s.data() == null) return null;
    return CourseModel.fromJson({...s.data()!, 'id': s.id});
  }

  Future<CourseModel> saveCourse(Course course) async {
    final ref = course.id.isEmpty ? _courses.doc() : _courses.doc(course.id);
    await ref.set({
      'title': course.title,
      'desc': course.description,
      'thumbnail': course.thumbnail,
      'order': course.order,
      'isPublished': course.isPublished,
      'createdBy': course.createdBy,
      'createdAt': course.id.isEmpty
          ? FieldValue.serverTimestamp()
          : Timestamp.fromDate(course.createdAt),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    return (await getCourse(ref.id))!;
  }

  Future<void> setCoursePublished(String id, bool published) =>
      _courses.doc(id).update({
        'isPublished': published,
        'updatedAt': FieldValue.serverTimestamp(),
      });

  Future<void> deleteCourse(String id) => _courses.doc(id).delete();

  Future<List<LessonModel>> getLessons(String courseId, bool published) async {
    Query<Map<String, dynamic>> q = _lessons.where('courseId', isEqualTo: courseId);
    if (published) q = q.where('isPublished', isEqualTo: true);
    final snap = await q.orderBy('order').get();
    return snap.docs
        .map((d) => LessonModel.fromJson({...d.data(), 'id': d.id}))
        .toList();
  }

  Future<List<LessonModel>> getLessonsByIds(List<String> ids) async {
    if (ids.isEmpty) return [];
    final results = <LessonModel>[];
    for (final chunk in ChunkUtils.chunk(ids, FirebaseConstants.whereInChunkSize)) {
      final snap =
          await _lessons.where(FieldPath.documentId, whereIn: chunk).get();
      results.addAll(
        snap.docs.map((d) => LessonModel.fromJson({...d.data(), 'id': d.id})),
      );
    }
    return results;
  }

  Future<LessonModel?> getLesson(String id) async {
    final s = await _lessons.doc(id).get();
    if (!s.exists || s.data() == null) return null;
    return LessonModel.fromJson({...s.data()!, 'id': s.id});
  }

  Future<LessonModel> saveLesson(Lesson lesson) async {
    final ref = lesson.id.isEmpty ? _lessons.doc() : _lessons.doc(lesson.id);
    await ref.set({
      'courseId': lesson.courseId,
      'title': lesson.title,
      'order': lesson.order,
      'durationSec': lesson.durationSec,
      'thumbnail': lesson.thumbnail,
      'attachments': lesson.attachments
          .map((a) => {
                'attachmentId': a.attachmentId,
                'name': a.name,
                'storagePath': a.storagePath,
                'contentType': a.contentType,
                'size': a.size,
              })
          .toList(),
      'homeworkId': lesson.homeworkId,
      'prerequisiteLessonId': lesson.prerequisiteLessonId,
      'isPublished': lesson.isPublished,
      'createdAt': lesson.id.isEmpty
          ? FieldValue.serverTimestamp()
          : Timestamp.fromDate(lesson.createdAt),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    return (await getLesson(ref.id))!;
  }

  Future<void> setLessonPublished(String id, bool published) =>
      _lessons.doc(id).update({
        'isPublished': published,
        'updatedAt': FieldValue.serverTimestamp(),
      });

  Future<void> deleteLesson(String id) => _lessons.doc(id).delete();

  Future<LessonAttachment> uploadAttachment({
    required String courseId,
    required String lessonId,
    required String fileName,
    required Uint8List bytes,
  }) async {
    final id = _uuid.v4();
    final path =
        '${FirebaseConstants.attachmentsPrefix}/$courseId/$lessonId/$id';
    await _storage.ref(path).putData(
          bytes,
          SettableMetadata(contentType: 'application/pdf'),
        );
    return LessonAttachment(
      attachmentId: id,
      name: fileName,
      storagePath: path,
      contentType: 'application/pdf',
      size: bytes.length,
    );
  }

  Future<String> getAttachmentUrl(String path) =>
      _storage.ref(path).getDownloadURL();

  Future<void> deleteAttachment(String path) => _storage.ref(path).delete();
}

