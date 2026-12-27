/// Activation request status stored in `staffRequests/{uid}.status`.
enum StaffRequestStatus { pending, approved }

/// Pure Dart assistant activation request (`staffRequests/{uid}`).
class StaffRequest {
  const StaffRequest({
    required this.uid,
    required this.name,
    required this.email,
    required this.status,
    required this.createdAt,
  });

  final String uid;
  final String name;
  final String email;
  final StaffRequestStatus status;
  final DateTime createdAt;
}

