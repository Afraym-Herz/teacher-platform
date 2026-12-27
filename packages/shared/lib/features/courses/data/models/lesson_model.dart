import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/lesson_attachment.dart';

part 'lesson_model.freezed.dart';
part 'lesson_model.g.dart';

@freezed
abstract class LessonAttachmentModel with _$LessonAttachmentModel {
  const LessonAttachmentModel._();

  const factory LessonAttachmentModel({
    required String attachmentId,
    required String name,
    required String storagePath,
    @Default('application/pdf') String contentType,
    @Default(0) int size,
  }) = _LessonAttachmentModel;

  factory LessonAttachmentModel.fromJson(Map<String, dynamic> json) =>
      _$LessonAttachmentModelFromJson(json);

  LessonAttachment toDomain() => LessonAttachment(
        attachmentId: attachmentId,
        name: name,
        storagePath: storagePath,
        contentType: contentType,
        size: size,
      );
}

@freezed
abstract class LessonModel with _$LessonModel {
  const LessonModel._();

  const factory LessonModel({
    required String id,
    required String courseId,
    required String title,
    @Default(0) int order,
    @Default(0) int durationSec,
    String? thumbnail,
    @Default([]) List<LessonAttachmentModel> attachments,
    String? homeworkId,
    String? prerequisiteLessonId,
    @Default(false) bool isPublished,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime updatedAt,
  }) = _LessonModel;

  factory LessonModel.fromJson(Map<String, dynamic> json) =>
      _$LessonModelFromJson(json);

  Lesson toDomain() => Lesson(
        id: id,
        courseId: courseId,
        title: title,
        order: order,
        durationSec: durationSec,
        thumbnail: thumbnail,
        attachments: attachments.map((a) => a.toDomain()).toList(),
        homeworkId: homeworkId,
        prerequisiteLessonId: prerequisiteLessonId,
        isPublished: isPublished,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}

