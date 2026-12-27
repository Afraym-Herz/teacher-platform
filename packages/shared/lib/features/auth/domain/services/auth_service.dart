import '../../../../core/result/result.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

/// Business service handling sign-in, verification, and sign-out hooks.
class AuthService {
  const AuthService({
    required this._repository,
    this._onBeforeSignOut,
  });

  final AuthRepository _repository;
  final Future<void> Function()? _onBeforeSignOut;

  Stream<AuthSession?> watchAuthState() => _repository.watchAuthState();
  AuthSession? get currentSession => _repository.currentSession;

  FutureResult<AuthSession> signInWithEmail({
    required String email,
    required String password,
  }) =>
      _repository.signInWithEmail(email: email.trim(), password: password);

  FutureResult<AuthSession> registerWithEmail({
    required String email,
    required String password,
  }) =>
      _repository.registerWithEmail(email: email.trim(), password: password);

  FutureResult<AuthSession> signInWithGoogle() =>
      _repository.signInWithGoogle();

  FutureResult<Unit> sendPasswordReset(String email) =>
      _repository.sendPasswordReset(email.trim());

  FutureResult<Unit> sendEmailVerification() =>
      _repository.sendEmailVerification();

  FutureResult<AuthSession?> reloadSession() => _repository.reloadSession();

  FutureResult<Unit> changePassword(String newPassword) =>
      _repository.changePassword(newPassword);

  FutureResult<Unit> changeEmail(String newEmail) =>
      _repository.changeEmail(newEmail.trim());

  /// Signs out and clears teacher keystore secrets when configured.
  FutureResult<Unit> signOut() async {
    final hook = _onBeforeSignOut;
    if (hook != null) await hook();
    return _repository.signOut();
  }
}

