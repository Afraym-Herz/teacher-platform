/// Pure Dart audit log entity (`auditLogs/{id}`).
class AuditLog {
  const AuditLog({
    required this.id,
    required this.actorId,
    required this.actorRole,
    required this.action,
    required this.targetType,
    required this.targetId,
    required this.at,
    this.details = const {},
  });

  final String id;
  final String actorId;
  final String actorRole;
  final String action;
  final String targetType;
  final String targetId;
  final DateTime at;
  final Map<String, dynamic> details;
}

