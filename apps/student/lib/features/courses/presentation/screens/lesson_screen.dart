import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/app_paths.dart';
import '../../../auth/presentation/providers/student_auth_provider.dart';
import '../../../videos/presentation/providers/my_videos_provider.dart';
import '../../../videos/presentation/providers/playback_provider.dart';
import '../../../videos/presentation/widgets/video_player_view.dart';
import '../providers/courses_provider.dart';
import '../widgets/course_widgets.dart';

class LessonScreen extends ConsumerWidget {
  const LessonScreen({
    super.key,
    required this.courseId,
    required this.lessonId,
  });

  final String courseId;
  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(lessonDetailProvider(lessonId));
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(lessonDetailProvider(lessonId)),
      data: (detail) {
        if (detail.lesson == null || detail.course == null) {
          return const AppEmptyState(messageKey: 'common_not_found');
        }
        final lesson = detail.lesson!;
        final course = detail.course!;
        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(lessonDetailProvider(lessonId));
            ref.invalidate(studentCourseDetailProvider(courseId));
          },
          child: ListView(
            padding: const EdgeInsets.all(Dimensions.paddingMD),
            children: [
              Text(lesson.title, style: Theme.of(context).textTheme.titleLarge),
              Text(
                course.title,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (detail.prerequisiteTitle != null)
                Padding(
                  padding: const EdgeInsets.only(top: Dimensions.paddingSM),
                  child: Chip(
                    avatar: const Icon(Icons.lightbulb_outline, size: 16),
                    label: Text(
                      'courses_recommended_after'.tr(
                        namedArgs: {'lesson': detail.prerequisiteTitle!},
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: Dimensions.paddingMD),
              if (!detail.isUnlocked)
                _LockedLesson(
                  onUnlock: () => _openUnlock(context, ref, lesson.id, courseId),
                )
              else ...[
                _VideoSection(detail: detail),
                if (lesson.attachments.isNotEmpty) ...[
                  const SizedBox(height: Dimensions.paddingMD),
                  AppSectionCard(
                    title: 'courses_attachments'.tr(),
                    child: Column(
                      children: [
                        for (final a in lesson.attachments)
                          AttachmentTile(attachment: a),
                      ],
                    ),
                  ),
                ],
                if (detail.homeworks.isNotEmpty) ...[
                  const SizedBox(height: Dimensions.paddingMD),
                  AppSectionCard(
                    title: 'lesson_homework_title'.tr(),
                    child: Column(
                      children: [
                        for (final hw in detail.homeworks)
                          LessonHomeworkTile(homework: hw),
                      ],
                    ),
                  ),
                ],
              ],
            ],
          ),
        );
      },
    );
  }

  Future<void> _openUnlock(
    BuildContext context,
    WidgetRef ref,
    String lessonId,
    String courseId,
  ) async {
    final ok = await context.push<bool>(AppPaths.unlock(lessonId));
    if (ok == true && context.mounted) {
      ref.invalidate(lessonDetailProvider(lessonId));
      ref.invalidate(studentCourseDetailProvider(courseId));
      ref.invalidate(myVideosProvider);
    }
  }
}

class _LockedLesson extends StatelessWidget {
  const _LockedLesson({required this.onUnlock});

  final VoidCallback onUnlock;

  @override
  Widget build(BuildContext context) {
    return AppSectionCard(
      child: Column(
        children: [
          const Icon(Icons.lock_outline, size: Dimensions.iconLG),
          const SizedBox(height: Dimensions.paddingSM),
          Text('lesson_locked_body'.tr(), textAlign: TextAlign.center),
          const SizedBox(height: Dimensions.paddingMD),
          AppButton(
            label: 'unlocks_enter_code'.tr(),
            icon: Icons.key,
            onPressed: onUnlock,
          ),
        ],
      ),
    );
  }
}

class _VideoSection extends ConsumerWidget {
  const _VideoSection({required this.detail});

  final LessonDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final video = detail.video;
    if (video == null) {
      return AppSectionCard(child: AppEmptyState(messageKey: 'lesson_no_video'));
    }
    if (!video.isReady) {
      return AppSectionCard(
        child: AppEmptyState(messageKey: _statusKey(video.status)),
      );
    }
    final uid = ref.watch(authServiceProvider).currentSession?.uid;
    final profile = ref.watch(studentProfileProvider).valueOrNull;
    if (uid == null || profile == null) {
      return const AppSectionCard(child: AppLoading());
    }
    return LessonVideoPlayer(
      args: VideoPlaybackArgs(
        lessonId: detail.lesson!.id,
        video: video,
        uid: uid,
        initialProgress: detail.progress,
        studentName: profile.name,
        studentPhone: profile.phone,
      ),
    );
  }

  String _statusKey(VideoStatus status) => switch (status) {
        VideoStatus.uploading => 'videos_status_uploading',
        VideoStatus.processing => 'videos_status_processing',
        VideoStatus.failed => 'videos_status_failed',
        VideoStatus.ready => 'videos_status_ready',
      };
}
