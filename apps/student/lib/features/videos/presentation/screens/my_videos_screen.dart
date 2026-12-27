import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/app_paths.dart';
import '../providers/my_videos_provider.dart';

class MyVideosScreen extends ConsumerWidget {
  const MyVideosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(myVideosProvider);
    final notifier = ref.read(myVideosProvider.notifier);
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(myVideosProvider),
      data: (page) => AppPagedList<({Lesson lesson, WatchProgress? progress})>(
        items: page.items,
        hasMore: page.hasMore,
        isFetchingMore: page.isFetchingMore,
        onLoadMore: notifier.fetchNextPage,
        currentPage: page.currentPage,
        emptyKey: 'videos_empty',
        itemBuilder: (context, item) => _VideoTile(item: item),
      ),
    );
  }
}

class _VideoTile extends StatelessWidget {
  const _VideoTile({required this.item});

  final ({Lesson lesson, WatchProgress? progress}) item;

  @override
  Widget build(BuildContext context) {
    final progress = item.progress;
    final ratio = progress == null
        ? 0.0
        : CompletionLogic.progressRatio(
            watchedSeconds: progress.watchedSeconds,
            durationSec: item.lesson.durationSec,
          );
    return Card(
      margin: const EdgeInsets.only(bottom: Dimensions.paddingSM),
      child: ListTile(
        leading: Icon(
          progress?.completed == true
              ? Icons.check_circle
              : Icons.play_circle_outline,
        ),
        title: Text(item.lesson.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: Dimensions.paddingXS),
            LinearProgressIndicator(value: ratio),
            const SizedBox(height: Dimensions.paddingXS),
            Text(
              progress?.completed == true
                  ? 'videos_completed'.tr()
                  : '${(ratio * 100).round()}%',
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(
          AppPaths.lesson(item.lesson.courseId, item.lesson.id),
        ),
      ),
    );
  }
}
