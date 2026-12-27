import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/app_user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required String uid,
    required String name,
    required String phone,
    required String email,
    required String status,
    String? deviceId,
    @JsonKey(fromJson: nullableDateTimeFromJson) DateTime? deviceSetAt,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  AppUser toDomain() => AppUser(
        uid: uid,
        name: name,
        phone: phone,
        email: email,
        status: status == FirebaseConstants.userSuspended
            ? StudentStatus.suspended
            : StudentStatus.active,
        deviceId: deviceId,
        deviceSetAt: deviceSetAt,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}

