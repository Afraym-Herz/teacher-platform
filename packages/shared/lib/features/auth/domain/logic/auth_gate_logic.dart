import '../entities/app_user.dart';
import '../entities/auth_gate_status.dart';
import '../entities/auth_session.dart';
import '../entities/staff_member.dart';

/// Pure Dart role, status, email-verification, and device-lock gating logic.
abstract final class AuthGateLogic {
  /// Evaluates gating state for the Student app.
  static AuthGateStatus evaluateStudent({
    required AuthSession? session,
    required AppUser? profile,
    required String? currentDeviceId,
  }) {
    if (session == null) return AuthGateStatus.unauthenticated;
    if (profile == null) return AuthGateStatus.needsProfile;
    if (profile.isSuspended) return AuthGateStatus.suspended;
    if (!session.emailVerified) return AuthGateStatus.needsEmailVerification;
    if (profile.deviceId != null &&
        currentDeviceId != null &&
        profile.deviceId != currentDeviceId) {
      return AuthGateStatus.deviceMismatch;
    }
    return AuthGateStatus.ready;
  }

  /// Evaluates gating state for the Teacher app.
  static AuthGateStatus evaluateStaff({
    required AuthSession? session,
    required StaffMember? staff,
  }) {
    if (session == null) return AuthGateStatus.unauthenticated;
    if (staff == null || !staff.isActive) {
      return AuthGateStatus.waitingForActivation;
    }
    return AuthGateStatus.ready;
  }
}

