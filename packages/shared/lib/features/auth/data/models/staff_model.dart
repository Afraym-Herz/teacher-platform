import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/staff_member.dart';

part 'staff_model.freezed.dart';
part 'staff_model.g.dart';

@freezed
abstract class StaffModel with _$StaffModel {
  const StaffModel._();

  const factory StaffModel({
    required String uid,
    required String role,
    required String name,
    required bool isActive,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
    required String createdBy,
  }) = _StaffModel;

  factory StaffModel.fromJson(Map<String, dynamic> json) =>
      _$StaffModelFromJson(json);

  StaffMember toDomain() => StaffMember(
        uid: uid,
        role: role == FirebaseConstants.roleTeacher
            ? StaffRole.teacher
            : StaffRole.assistant,
        name: name,
        isActive: isActive,
        createdAt: createdAt,
        createdBy: createdBy,
      );
}

