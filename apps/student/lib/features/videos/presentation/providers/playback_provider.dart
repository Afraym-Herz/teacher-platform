import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';
import 'package:video_player/video_player.dart';

import '../../../../common/secure_screen.dart';
import 'my_videos_provider.dart' show watermarkLogicProvider;

/// Identity of a playback session; equality drives autoDispose caching.
class VideoPlaybackArgs {
  const VideoPlaybackArgs({
    required this.lessonId,
    required this.video,
    required this.uid,
    required this.initialProgress,
    required this.studentName,
    required this.studentPhone,
  });

  final String lessonId;
  final LessonVideo video;
  final String uid;
  final WatchProgress? initialProgress;
  final String studentName;
  final String studentPhone;

  @override
  bool operator ==(Object other) =>
      other is VideoPlaybackArgs &&
      other.lessonId == lessonId &&
      other.video.videoId == video.videoId &&
      other.uid == uid;

  @override
  int get hashCode => Object.hash(lessonId, video.videoId, uid);
}

/// Immutable playback UI state (controller lives in the notifier).
class VideoPlaybackState {
  const VideoPlaybackState({
    this.initialized = false,
    this.playing = false,
    this.ended = false,
    this.completed = false,
    this.speed = 1.0,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.watchedSeconds = 0,
    this.watermark,
    this.errorKey,
  });

  final bool initialized;
  final bool playing;
  final bool ended;
  final bool completed;
  final double speed;
  final Duration position;
  final Duration duration;
  final int watchedSeconds;
  final WatermarkPosition? watermark;
  final String? errorKey;

  double get progress => duration.inSeconds <= 0
      ? 0
      : (position.inSeconds / duration.inSeconds).clamp(0.0, 1.0);

  VideoPlaybackState copyWith({
    bool? initialized,
    bool? playing,
    bool? ended,
    bool? completed,
    double? speed,
    Duration? position,
    Duration? duration,
    int? watchedSeconds,
    WatermarkPosition? watermark,
    String? errorKey,
  }) =>
      VideoPlaybackState(
        initialized: initialized ?? this.initialized,
        playing: playing ?? this.playing,
        ended: ended ?? this.ended,
        completed: completed ?? this.completed,
        speed: speed ?? this.speed,
        position: position ?? this.position,
        duration: duration ?? this.duration,
        watchedSeconds: watchedSeconds ?? this.watchedSeconds,
        watermark: watermark ?? this.watermark,
        errorKey: errorKey ?? this.errorKey,
      );
}

/// Owns the video controller, 15s progress saves, watched-time accounting,
/// moving watermark and FLAG_SECURE for one playback session.
class VideoPlaybackNotifier
    extends AutoDisposeFamilyAsyncNotifier<VideoPlaybackState, VideoPlaybackArgs> {
  VideoPlayerController? _controller;
  Timer? _tick;
  Timer? _save;
  Timer? _watermark;
  VideoService? _service;
  int _watched = 0;
  int _lastPos = 0;
  int _viewCount = 1;
  bool _online = true;
  bool _disposed = false;
  late String _lessonId;
  late String _uid;
  int _fallbackDuration = 0;

  VideoPlayerController? get controller => _controller;

  @override
  Future<VideoPlaybackState> build(VideoPlaybackArgs arg) async {
    ref.onDispose(_dispose);
    _lessonId = arg.lessonId;
    _uid = arg.uid;
    _fallbackDuration = arg.video.durationSec;
    _service = ref.read(videoServiceProvider);
    _online = ref.read(isOnlineProvider).valueOrNull ?? true;
    ref.listen(isOnlineProvider, (_, next) {
      _online = next.valueOrNull ?? true;
    });
    _watched = arg.initialProgress?.watchedSeconds ?? 0;
    _viewCount = (arg.initialProgress?.viewCount ?? 0) + 1;
    await SecureScreen.setEnabled(true);
    final c = VideoPlayerController.networkUrl(Uri.parse(arg.video.hlsUrl));
    _controller = c;
    try {
      await c.initialize();
      if (_disposed) return const VideoPlaybackState();
      final resume = arg.initialProgress?.lastPosition ?? 0;
      final maxPos = c.value.duration.inSeconds;
      if (resume > 0 && resume < maxPos) {
        await c.seekTo(Duration(seconds: resume));
        _lastPos = resume;
      }
      _scheduleWatermark(arg);
      _startTimers();
      await c.play();
      return VideoPlaybackState(
        initialized: true,
        playing: true,
        position: Duration(seconds: resume),
        duration: c.value.duration,
        watchedSeconds: _watched,
        watermark: _pendingWatermark,
      );
    } on Object {
      return const VideoPlaybackState(errorKey: 'lesson_video_unavailable');
    }
  }

  WatermarkPosition? _pendingWatermark;

  void _scheduleWatermark(VideoPlaybackArgs arg) {
    final pos = ref.read(watermarkLogicProvider).nextPosition(
          studentName: arg.studentName,
          fullPhone: arg.studentPhone,
        );
    _pendingWatermark = pos;
    final current = state.valueOrNull;
    if (current != null && !_disposed) {
      state = AsyncData(current.copyWith(watermark: pos));
    }
    _watermark = Timer(
      Duration(seconds: pos.nextChangeInSeconds),
      () {
        if (!_disposed) _scheduleWatermark(arg);
      },
    );
  }

  void _startTimers() {
    _tick?.cancel();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) => _onTick());
    _save?.cancel();
    _save = Timer.periodic(
      const Duration(seconds: FirebaseConstants.progressSaveSeconds),
      (_) => _saveProgress(),
    );
  }

  void _onTick() {
    final c = _controller;
    final current = state.valueOrNull;
    if (c == null || current == null || _disposed) return;
    final value = c.value;
    final pos = value.position.inSeconds;
    final delta = pos - _lastPos;
    _watched = CompletionLogic.accumulateWatchedSeconds(
      currentWatched: _watched,
      positionDeltaSeconds: delta,
      durationSec: value.duration.inSeconds,
    );
    _lastPos = pos;
    state = AsyncData(
      current.copyWith(
        position: value.position,
        duration: value.duration,
        watchedSeconds: _watched,
        playing: value.isPlaying,
        ended: _atEnd(value),
        watermark: current.watermark ?? _pendingWatermark,
      ),
    );
    if (_atEnd(value)) _onEnded();
  }

  bool _atEnd(VideoPlayerValue value) =>
      value.duration > Duration.zero && value.position >= value.duration;

  bool _endHandled = false;

  Future<void> _onEnded() async {
    if (_endHandled) return;
    _endHandled = true;
    await _saveProgress();
  }

  Future<void> togglePlay() async {
    _endHandled = false;
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    final current = state.valueOrNull;
    if (current == null) return;
    if (c.value.isPlaying) {
      await c.pause();
      await _saveProgress();
      if (!_disposed) state = AsyncData(current.copyWith(playing: false));
    } else {
      if (_atEnd(c.value)) await c.seekTo(Duration.zero);
      await c.play();
      _lastPos = c.value.position.inSeconds;
      if (!_disposed) state = AsyncData(current.copyWith(playing: true, ended: false));
    }
  }

  Future<void> seekTo(Duration target) async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    await c.seekTo(target);
    _lastPos = target.inSeconds;
  }

  Future<void> setSpeed(double speed) async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    await c.setPlaybackSpeed(speed);
    final current = state.valueOrNull;
    if (current != null && !_disposed) {
      state = AsyncData(current.copyWith(speed: speed));
    }
  }

  Future<void> _saveProgress() async {
    if (!_online) return;
    final c = _controller;
    final svc = _service;
    final current = state.valueOrNull;
    if (c == null || svc == null || current == null) return;
    if (!c.value.isInitialized) return;
    final duration = c.value.duration.inSeconds > 0
        ? c.value.duration.inSeconds
        : _fallbackDuration;
    if (duration <= 0) return;
    final res = await svc.saveProgress(
      uid: _uid,
      lessonId: _lessonId,
      lastPosition: c.value.position.inSeconds,
      watchedSeconds: _watched,
      durationSec: duration,
      viewCount: _viewCount,
    );
    final completed = res.getOrElse(() => false);
    if (completed && !_disposed) {
      final latest = state.valueOrNull;
      if (latest != null) {
        state = AsyncData(latest.copyWith(completed: true));
      }
    }
  }

  Future<void> _dispose() async {
    if (_disposed) return;
    final c = _controller;
    await _saveProgress();
    _disposed = true;
    _tick?.cancel();
    _save?.cancel();
    _watermark?.cancel();
    await c?.dispose();
    await SecureScreen.setEnabled(false);
  }
}

final videoPlaybackProvider = AsyncNotifierProvider.autoDispose
    .family<VideoPlaybackNotifier, VideoPlaybackState, VideoPlaybackArgs>(
  VideoPlaybackNotifier.new,
);
