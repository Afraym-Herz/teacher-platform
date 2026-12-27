import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';
import 'package:video_player/video_player.dart';

import '../../../../common/format_utils.dart';
import '../providers/playback_provider.dart';

/// Secure lesson video player with watermark, speed and progress controls.
class LessonVideoPlayer extends ConsumerWidget {
  const LessonVideoPlayer({
    super.key,
    required this.args,
  });

  final VideoPlaybackArgs args;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(videoPlaybackProvider(args));
    final notifier = ref.read(videoPlaybackProvider(args).notifier);
    return AppAsyncView<VideoPlaybackState>(
      value: async,
      data: (state) {
        if (state.errorKey != null) {
          return AppEmptyState(messageKey: state.errorKey!);
        }
        final controller = notifier.controller;
        if (!state.initialized || controller == null) {
          return const AppLoading();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(Dimensions.radiusMD),
              child: AspectRatio(
                aspectRatio: controller.value.aspectRatio <= 0
                    ? 16 / 9
                    : controller.value.aspectRatio,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    VideoPlayer(controller),
                    if (state.watermark != null)
                      _Watermark(watermark: state.watermark!),
                  ],
                ),
              ),
            ),
            const SizedBox(height: Dimensions.paddingSM),
            _PlayerControls(state: state, notifier: notifier),
            if (state.completed) ...[
              const SizedBox(height: Dimensions.paddingSM),
              Row(
                children: [
                  const Icon(Icons.verified, color: AppColors.success),
                  const SizedBox(width: Dimensions.paddingSM),
                  Text('videos_completed'.tr()),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

class _Watermark extends StatelessWidget {
  const _Watermark({required this.watermark});

  final WatermarkPosition watermark;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Stack(
        children: [
          Positioned(
            left: watermark.dx * constraints.maxWidth,
            top: watermark.dy * constraints.maxHeight,
            child: IgnorePointer(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingXS,
                  vertical: 2,
                ),
                color: AppColors.black.withValues(alpha: 0.55),
                child: Text(
                  watermark.label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlayerControls extends StatelessWidget {
  const _PlayerControls({required this.state, required this.notifier});

  final VideoPlaybackState state;
  final VideoPlaybackNotifier notifier;

  @override
  Widget build(BuildContext context) {
    final total = state.duration.inSeconds;
    final pos = state.position.inSeconds.clamp(0, total <= 0 ? 1 : total);
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              tooltip: state.playing ? 'videos_pause'.tr() : 'videos_play'.tr(),
              icon: Icon(state.playing ? Icons.pause : Icons.play_arrow),
              onPressed: notifier.togglePlay,
            ),
            Expanded(
              child: Slider(
                value: pos.toDouble(),
                max: total <= 0 ? 1 : total.toDouble(),
                onChanged: (v) =>
                    notifier.seekTo(Duration(seconds: v.round())),
              ),
            ),
            Text('${formatDuration(pos)} / ${formatDuration(total)}'),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('videos_speed'.tr()),
            DropdownButton<double>(
              value: FirebaseConstants.playbackSpeeds.contains(state.speed)
                  ? state.speed
                  : 1.0,
              items: [
                for (final s in FirebaseConstants.playbackSpeeds)
                  DropdownMenuItem(
                    value: s,
                    child: Text('${s == s.roundToDouble() ? s.toInt() : s}x'),
                  ),
              ],
              onChanged: (v) {
                if (v != null) notifier.setSpeed(v);
              },
            ),
          ],
        ),
      ],
    );
  }
}
