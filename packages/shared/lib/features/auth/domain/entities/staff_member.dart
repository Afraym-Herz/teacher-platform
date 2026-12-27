/// Staff roles stored in `staff/{uid}.role`.
enum StaffRole { teacher, assistant }

/// Pure Dart staff entity (`staff/{uid}`).
class StaffMember {
  const StaffMember({
    required this.uid,
    required this.role,
    required this.name,
    required this.isActive,
    required this.createdAt,
    required this.createdBy,
  });

  final String uid;
  final StaffRole role;
  final String name;
  final bool isActive;
  final DateTime createdAt;
  final String createdBy;

  bool get isTeacher => role == StaffRole.teacher && isActive;
}

