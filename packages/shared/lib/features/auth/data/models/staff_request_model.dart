import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/staff_request.dart';

part 'staff_request_model.freezed.dart';
part 'staff_request_model.g.dart';

@freezed
abstract class StaffRequestModel with _$StaffRequestModel {
  const StaffRequestModel._();

  const factory StaffRequestModel({
    required String uid,
    required String name,
    required String email,
    required String status,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
  }) = _StaffRequestModel;

  factory StaffRequestModel.fromJson(Map<String, dynamic> json) =>
      _$StaffRequestModelFromJson(json);

  StaffRequest toDomain() => StaffRequest(
        uid: uid,
        name: name,
        email: email,
        status: status == FirebaseConstants.staffApproved
            ? StaffRequestStatus.approved
            : StaffRequestStatus.pending,
        createdAt: createdAt,
      );
}

