/// Clock abstraction synced with server timestamps for UI countdowns only.
///
/// Event timestamps sent to Firestore must always use `serverTimestamp()`.
abstract interface class ServerClock {
  /// Estimated server time derived from device clock plus synced offset.
  DateTime now();

  /// Updates the offset after receiving a server-acknowledged timestamp.
  void syncWithServerTime(DateTime serverTime);

  /// Current offset in milliseconds (`serverTime - deviceTime`).
  Duration get offset;
}

