// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffRequestModel _$StaffRequestModelFromJson(Map<String, dynamic> json) =>
    _StaffRequestModel(
      uid: json['uid'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      status: json['status'] as String,
      createdAt: dateTimeFromJson(json['createdAt']),
    );

Map<String, dynamic> _$StaffRequestModelToJson(_StaffRequestModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'name': instance.name,
      'email': instance.email,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
    };
