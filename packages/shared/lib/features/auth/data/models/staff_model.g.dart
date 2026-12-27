// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffModel _$StaffModelFromJson(Map<String, dynamic> json) => _StaffModel(
  uid: json['uid'] as String,
  role: json['role'] as String,
  name: json['name'] as String,
  isActive: json['isActive'] as bool,
  createdAt: dateTimeFromJson(json['createdAt']),
  createdBy: json['createdBy'] as String,
);

Map<String, dynamic> _$StaffModelToJson(_StaffModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'role': instance.role,
      'name': instance.name,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt.toIso8601String(),
      'createdBy': instance.createdBy,
    };
