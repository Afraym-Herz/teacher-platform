// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuditLogModel _$AuditLogModelFromJson(Map<String, dynamic> json) =>
    _AuditLogModel(
      id: json['id'] as String,
      actorId: json['actorId'] as String,
      actorRole: json['actorRole'] as String,
      action: json['action'] as String,
      targetType: json['targetType'] as String,
      targetId: json['targetId'] as String,
      at: dateTimeFromJson(json['at']),
      details: json['details'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$AuditLogModelToJson(_AuditLogModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'actorId': instance.actorId,
      'actorRole': instance.actorRole,
      'action': instance.action,
      'targetType': instance.targetType,
      'targetId': instance.targetId,
      'at': instance.at.toIso8601String(),
      'details': instance.details,
    };
