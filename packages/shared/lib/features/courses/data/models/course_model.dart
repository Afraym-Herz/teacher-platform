import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/course.dart';

part 'course_model.freezed.dart';
part 'course_model.g.dart';

@freezed
abstract class CourseModel with _$CourseModel {
  const CourseModel._();

  const factory CourseModel({
    required String id,
    required String title,
    @Default('') String desc,
    String? thumbnail,
    @Default(0) int order,
    @Default(false) bool isPublished,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime updatedAt,
    @Default('') String createdBy,
  }) = _CourseModel;

  factory CourseModel.fromJson(Map<String, dynamic> json) =>
      _$CourseModelFromJson(json);

  Course toDomain() => Course(
        id: id,
        title: title,
        description: desc,
        thumbnail: thumbnail,
        order: order,
        isPublished: isPublished,
        createdAt: createdAt,
        updatedAt: updatedAt,
        createdBy: createdBy,
      );
}

