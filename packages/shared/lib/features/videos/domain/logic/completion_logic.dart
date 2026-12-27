import '../../../../core/utils/firebase_constants.dart';

/// Pure Dart video completion & real watched-time accumulator.
///
/// Seeking is ignored; playback speed (e.g. 2x) advances watched seconds by
/// real video seconds played during each tick.
abstract final class CompletionLogic {
  /// Returns true when accumulated [watchedSeconds] reaches 90% of duration.
  static bool isCompleted({
    required int watchedSeconds,
    required int durationSec,
  }) {
    if (durationSec <= 0) return false;
    return watchedSeconds >=
        (durationSec * FirebaseConstants.videoCompletionRatio);
  }

  /// Accumulates a playback delta while ignoring large jumps caused by seeks.
  static int accumulateWatchedSeconds({
    required int currentWatched,
    required int positionDeltaSeconds,
    required int durationSec,
    int maxTickSeconds = 5,
  }) {
    if (positionDeltaSeconds <= 0 || positionDeltaSeconds > maxTickSeconds) {
      return currentWatched;
    }
    final next = currentWatched + positionDeltaSeconds;
    return durationSec > 0 && next > durationSec ? durationSec : next;
  }

  /// Computes completion progress `[0.0..1.0]`.
  static double progressRatio({
    required int watchedSeconds,
    required int durationSec,
  }) {
    if (durationSec <= 0) return 0;
    return (watchedSeconds / durationSec).clamp(0.0, 1.0);
  }
}

