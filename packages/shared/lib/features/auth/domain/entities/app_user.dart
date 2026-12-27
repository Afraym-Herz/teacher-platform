/// Student account status stored in `users/{uid}.status`.
enum StudentStatus { active, suspended }

/// Pure Dart student entity (`users/{uid}`).
class AppUser {
  const AppUser({
    required this.uid,
    required this.name,
    required this.phone,
    required this.email,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.deviceId,
    this.deviceSetAt,
  });

  final String uid;
  final String name;
  final String phone;
  final String email;
  final StudentStatus status;
  final String? deviceId;
  final DateTime? deviceSetAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isActive => status == StudentStatus.active;
  bool get isSuspended => status == StudentStatus.suspended;
}

