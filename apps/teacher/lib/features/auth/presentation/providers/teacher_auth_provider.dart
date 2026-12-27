import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final teacherAuthSessionProvider = StreamProvider<AuthSession?>(
  (ref) => ref.watch(authServiceProvider).watchAuthState(),
);

/// Watches own `staff/{uid}` live so Waiting for Activation switches immediately
/// when the teacher approves an assistant request.
final ownStaffProvider = StreamProvider<StaffMember?>((ref) {
  final session = ref.watch(teacherAuthSessionProvider).valueOrNull;
  if (session == null) return const Stream.empty();
  return ref.watch(staffServiceProvider).watchOwnStaff(session.uid);
});

final ownStaffRequestProvider = StreamProvider<StaffRequest?>((ref) {
  final session = ref.watch(teacherAuthSessionProvider).valueOrNull;
  if (session == null) return const Stream.empty();
  return ref.watch(staffServiceProvider).watchOwnRequest(session.uid);
});

final teacherAuthGateProvider = Provider<AuthGateStatus>((ref) {
  final session = ref.watch(teacherAuthSessionProvider).valueOrNull;
  final staff = ref.watch(ownStaffProvider).valueOrNull;
  return AuthGateLogic.evaluateStaff(session: session, staff: staff);
});

/// Creates `staffRequests/{uid}` once when a signed-in non-staff user waits
/// for activation, watching `ownStaffProvider` so approval switches live.
final ensureActivationRequestProvider = FutureProvider<void>((ref) async {
  final session = ref.watch(teacherAuthSessionProvider).valueOrNull;
  if (session == null) return;
  final staffAsync = ref.watch(ownStaffProvider);
  if (!staffAsync.hasValue) return;
  if (staffAsync.valueOrNull != null) return;
  final requestAsync = ref.watch(ownStaffRequestProvider);
  if (requestAsync.isLoading || !requestAsync.hasValue) return;
  if (requestAsync.valueOrNull != null) return;
  final displayName = session.displayName?.trim() ?? '';
  final fallbackName = session.email.split('@').first;
  await ref.read(staffServiceProvider).createStaffRequest(
        uid: session.uid,
        name: displayName.isEmpty ? fallbackName : displayName,
        email: session.email,
      );
});

class TeacherAuthActionNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<Result<AuthSession>> signInWithEmail(String email, String password) =>
      ref
          .read(authServiceProvider)
          .signInWithEmail(email: email, password: password);

  Future<Result<AuthSession>> signInWithGoogle() =>
      ref.read(authServiceProvider).signInWithGoogle();

  Future<Result<StaffRequest>> submitActivationRequest(String name) async {
    final session = ref.read(authServiceProvider).currentSession;
    if (session == null) return Left(Failure.unauthenticated());
    return ref.read(staffServiceProvider).createStaffRequest(
          uid: session.uid,
          name: name,
          email: session.email,
        );
  }

  Future<Result<Unit>> signOut() => ref.read(authServiceProvider).signOut();
}

final teacherAuthActionProvider =
    AsyncNotifierProvider<TeacherAuthActionNotifier, void>(
  TeacherAuthActionNotifier.new,
);

