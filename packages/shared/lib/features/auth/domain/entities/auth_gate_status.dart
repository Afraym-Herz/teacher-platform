/// Evaluated account gate controlling navigation in both apps.
enum AuthGateStatus {
  unauthenticated,
  needsProfile,
  needsEmailVerification,
  suspended,
  deviceMismatch,
  waitingForActivation,
  ready,
}

