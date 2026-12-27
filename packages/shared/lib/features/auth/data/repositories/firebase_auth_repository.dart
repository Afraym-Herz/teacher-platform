import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_remote_datasource.dart';

class FirebaseAuthRepository implements AuthRepository {
  const FirebaseAuthRepository(this._remote);

  final FirebaseAuthRemoteDatasource _remote;

  @override
  Stream<AuthSession?> watchAuthState() => _remote.watchAuthState();

  @override
  AuthSession? get currentSession => _remote.currentSession;

  @override
  FutureResult<AuthSession> signInWithEmail({
    required String email,
    required String password,
  }) =>
      _guard(() => _remote.signInWithEmail(email, password));

  @override
  FutureResult<AuthSession> registerWithEmail({
    required String email,
    required String password,
  }) =>
      _guard(() => _remote.registerWithEmail(email, password));

  @override
  FutureResult<AuthSession> signInWithGoogle() =>
      _guard(_remote.signInWithGoogle);

  @override
  FutureResult<Unit> sendPasswordReset(String email) => _guard(() async {
        await _remote.sendPasswordReset(email);
        return unit;
      });

  @override
  FutureResult<Unit> sendEmailVerification() => _guard(() async {
        await _remote.sendEmailVerification();
        return unit;
      });

  @override
  FutureResult<AuthSession?> reloadSession() => _guard(_remote.reloadSession);

  @override
  FutureResult<Unit> changePassword(String newPassword) => _guard(() async {
        await _remote.changePassword(newPassword);
        return unit;
      });

  @override
  FutureResult<Unit> changeEmail(String newEmail) => _guard(() async {
        await _remote.changeEmail(newEmail);
        return unit;
      });

  @override
  FutureResult<Unit> signOut() => _guard(() async {
        await _remote.signOut();
        return unit;
      });

  FutureResult<T> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (error) {
      return Left(mapUnknownException(error));
    }
  }
}

