import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/audit_log.dart';

part 'audit_log_model.freezed.dart';
part 'audit_log_model.g.dart';

@freezed
abstract class AuditLogModel with _$AuditLogModel {
  const AuditLogModel._();

  const factory AuditLogModel({
    required String id,
    required String actorId,
    required String actorRole,
    required String action,
    required String targetType,
    required String targetId,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime at,
    @Default({}) Map<String, dynamic> details,
  }) = _AuditLogModel;

  factory AuditLogModel.fromJson(Map<String, dynamic> json) =>
      _$AuditLogModelFromJson(json);

  AuditLog toDomain() => AuditLog(
        id: id,
        actorId: actorId,
        actorRole: actorRole,
        action: action,
        targetType: targetType,
        targetId: targetId,
        at: at,
        details: details,
      );
}

