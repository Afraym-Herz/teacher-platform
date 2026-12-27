import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/auth_session.dart';

/// Firebase Auth + Google Sign-In datasource.
class FirebaseAuthRemoteDatasource {
  FirebaseAuthRemoteDatasource({
    required this._auth,
    GoogleSignIn? googleSignIn,
  })  : _googleSignIn = googleSignIn ?? GoogleSignIn();

  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  Stream<AuthSession?> watchAuthState() =>
      _auth.userChanges().map(_toSession);

  AuthSession? get currentSession => _toSession(_auth.currentUser);

  Future<AuthSession> signInWithEmail(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _requireSession(cred.user);
  }

  Future<AuthSession> registerWithEmail(String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = cred.user;
    if (user != null && !user.emailVerified) {
      await user.sendEmailVerification();
    }
    return _requireSession(user);
  }

  Future<AuthSession> signInWithGoogle() async {
    final account = await _googleSignIn.signIn();
    if (account == null) throw Failure.unauthenticated('auth_login');
    final tokens = await account.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: tokens.accessToken,
      idToken: tokens.idToken,
    );
    final cred = await _auth.signInWithCredential(credential);
    return _requireSession(cred.user);
  }

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email);

  Future<void> sendEmailVerification() async =>
      _auth.currentUser?.sendEmailVerification();

  Future<AuthSession?> reloadSession() async {
    await _auth.currentUser?.reload();
    return _toSession(_auth.currentUser);
  }

  Future<void> changePassword(String newPassword) async =>
      _requireUser().updatePassword(newPassword);

  Future<void> changeEmail(String newEmail) async =>
      _requireUser().verifyBeforeUpdateEmail(newEmail);

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  User _requireUser() {
    final user = _auth.currentUser;
    if (user == null) throw Failure.unauthenticated();
    return user;
  }

  AuthSession _requireSession(User? user) {
    final session = _toSession(user);
    if (session == null) throw Failure.unauthenticated();
    return session;
  }

  AuthSession? _toSession(User? user) {
    if (user == null) return null;
    return AuthSession(
      uid: user.uid,
      email: user.email ?? '',
      emailVerified: user.emailVerified,
      displayName: user.displayName,
    );
  }
}

