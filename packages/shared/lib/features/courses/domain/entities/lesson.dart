import 'lesson_attachment.dart';

/// Pure Dart lesson metadata (`lessons/{id}`). Never holds a video URL.
class Lesson {
  const Lesson({
    required this.id,
    required this.courseId,
    required this.title,
    required this.order,
    required this.durationSec,
    required this.isPublished,
    required this.createdAt,
    required this.updatedAt,
    this.thumbnail,
    this.attachments = const [],
    this.homeworkId,
    this.prerequisiteLessonId,
  });

  final String id;
  final String courseId;
  final String title;
  final int order;
  final int durationSec;
  final String? thumbnail;
  final List<LessonAttachment> attachments;
  final String? homeworkId;
  final String? prerequisiteLessonId;
  final bool isPublished;
  final DateTime createdAt;
  final DateTime updatedAt;
}

