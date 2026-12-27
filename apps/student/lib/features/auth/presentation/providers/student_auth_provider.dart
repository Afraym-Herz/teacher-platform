import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

/// Watches Firebase auth session for the student app.
final studentAuthSessionProvider = StreamProvider<AuthSession?>(
  (ref) => ref.watch(authServiceProvider).watchAuthState(),
);

/// Watches student Firestore profile once signed in.
final studentProfileProvider = StreamProvider<AppUser?>((ref) {
  final session = ref.watch(studentAuthSessionProvider).valueOrNull;
  if (session == null) return const Stream.empty();
  return ref.watch(deviceServiceProvider).watchProfile(session.uid);
});

/// Evaluates student account gate (verification, suspension, device lock).
final studentAuthGateProvider = FutureProvider<AuthGateStatus>((ref) async {
  final session = ref.watch(studentAuthSessionProvider).valueOrNull;
  final profile = ref.watch(studentProfileProvider).valueOrNull;
  String? deviceId;
  if (session != null && profile != null && session.emailVerified) {
    deviceId = await ref.read(deviceIdServiceProvider).getHashedDeviceId();
    if (profile.isActive && profile.deviceId == null) {
      await ref.read(deviceServiceProvider).registerOrVerifyDevice(profile);
    }
  }
  return AuthGateLogic.evaluateStudent(
    session: session,
    profile: profile,
    currentDeviceId: deviceId,
  );
});

/// Scoped visibility state for auth password fields.
final studentPasswordVisibleProvider = StateProvider<bool>((_) => false);

/// Handles email/password, Google sign-in, register, reset, verification.
class StudentAuthActionNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<Result<AuthSession>> signInWithEmail(String email, String password) async {
    state = const AsyncLoading();
    final res = await ref
        .read(authServiceProvider)
        .signInWithEmail(email: email, password: password);
    state = const AsyncData(null);
    return res;
  }

  Future<Result<AuthSession>> registerWithEmail(String email, String password) async {
    state = const AsyncLoading();
    final res = await ref
        .read(authServiceProvider)
        .registerWithEmail(email: email, password: password);
    state = const AsyncData(null);
    return res;
  }

  Future<Result<AuthSession>> signInWithGoogle() async {
    state = const AsyncLoading();
    final res = await ref.read(authServiceProvider).signInWithGoogle();
    state = const AsyncData(null);
    return res;
  }

  Future<Result<Unit>> completeProfile({
    required String name,
    required String phone,
  }) async {
    final session = ref.read(authServiceProvider).currentSession;
    if (session == null) return Left(Failure.unauthenticated());
    return ref.read(deviceServiceProvider).createProfile(
          uid: session.uid,
          name: name.trim(),
          phone: phone.trim(),
          email: session.email,
        ).then((r) => r.map((_) => unit));
  }

  Future<Result<Unit>> resendVerification() =>
      ref.read(authServiceProvider).sendEmailVerification();

  Future<Result<Unit>> sendPasswordReset(String email) =>
      ref.read(authServiceProvider).sendPasswordReset(email);

  /// Reloads the Firebase user (e.g. after clicking the verification email).
  Future<Result<AuthSession?>> reloadSession() async {
    final res = await ref.read(authServiceProvider).reloadSession();
    if (res.getOrElse(() => null)?.emailVerified ?? false) {
      ref.invalidate(studentAuthSessionProvider);
    }
    ref.invalidate(studentAuthGateProvider);
    return res;
  }

  Future<Result<Unit>> signOut() => ref.read(authServiceProvider).signOut();

  void refreshGate() => ref.invalidate(studentAuthGateProvider);
}

final studentAuthActionProvider =
    AsyncNotifierProvider<StudentAuthActionNotifier, void>(
  StudentAuthActionNotifier.new,
);
