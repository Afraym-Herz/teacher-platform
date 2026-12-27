import '../../../../core/result/result.dart';
import '../entities/auth_session.dart';

/// Repository contract for authentication operations (Firebase now, HTTP later).
abstract interface class AuthRepository {
  Stream<AuthSession?> watchAuthState();
  AuthSession? get currentSession;

  FutureResult<AuthSession> signInWithEmail({
    required String email,
    required String password,
  });

  FutureResult<AuthSession> registerWithEmail({
    required String email,
    required String password,
  });

  FutureResult<AuthSession> signInWithGoogle();
  FutureResult<Unit> sendPasswordReset(String email);
  FutureResult<Unit> sendEmailVerification();
  FutureResult<AuthSession?> reloadSession();
  FutureResult<Unit> changePassword(String newPassword);
  FutureResult<Unit> changeEmail(String newEmail);
  FutureResult<Unit> signOut();
}

