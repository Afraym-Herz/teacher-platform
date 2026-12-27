import 'package:firebase_core/firebase_core.dart';

import 'failure.dart';

/// Maps Firebase exceptions to domain [Failure] values inside `data/`.
Failure mapFirebaseException(FirebaseException error) {
  return switch (error.code) {
    'unauthenticated' ||
    'user-not-found' ||
    'wrong-password' ||
    'invalid-credential' ||
    'requires-recent-login' =>
      Failure.unauthenticated(),
    'permission-denied' || 'unauthorized' => Failure.forbidden(),
    'not-found' || 'object-not-found' => Failure.notFound(),
    'already-exists' ||
    'aborted' ||
    'failed-precondition' ||
    'email-already-in-use' =>
      Failure.conflict(),
    'invalid-argument' ||
    'invalid-email' ||
    'weak-password' =>
      Failure.validation(error.message ?? 'error_validation'),
    'resource-exhausted' || 'too-many-requests' => Failure.rateLimited(),
    'unavailable' ||
    'deadline-exceeded' ||
    'network-request-failed' =>
      Failure.network(),
    _ => Failure.internal(error.message ?? 'error_internal'),
  };
}

/// Maps any caught error to a [Failure] so no raw exception leaks to UI.
Failure mapUnknownException(Object error) {
  if (error is Failure) return error;
  if (error is FirebaseException) return mapFirebaseException(error);
  return Failure.internal(error.toString());
}

