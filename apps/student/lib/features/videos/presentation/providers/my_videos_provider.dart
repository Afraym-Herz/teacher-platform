import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

/// Joins unlocked lesson IDs with published lesson metadata & watch progress.
class MyVideosNotifier
    extends AsyncNotifier<PaginationState<({Lesson lesson, WatchProgress? progress})>> {
  @override
  Future<PaginationState<({Lesson lesson, WatchProgress? progress})>> build() =>
      _fetch(reset: true);

  Future<void> fetchNextPage() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore || current.isFetchingMore) return;
    state = AsyncData(current.copyWith(isFetchingMore: true));
    final next = await _fetch(reset: false, cursor: current.lastCursorId);
    state = AsyncData(next.copyWith(items: [...current.items, ...next.items]));
  }

  Future<PaginationState<({Lesson lesson, WatchProgress? progress})>> _fetch({
    required bool reset,
    String? cursor,
  }) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return const PaginationState(hasMore: false);
    final unlocksRes = await ref
        .read(unlockServiceProvider)
        .getMyUnlocks(uid: uid, startAfterId: reset ? null : cursor);
    return unlocksRes.fold((f) => throw f, (page) async {
      final ids = page.items.map((u) => u.lessonId).toList();
      final lessons = (await ref.read(courseServiceProvider).getLessonsByIds(ids))
          .getOrElse(() => const []);
      final progressList = (await ref
              .read(videoServiceProvider)
              .getProgressForLessons(uid, ids))
          .getOrElse(() => const []);
      final progressMap = {for (final p in progressList) p.lessonId: p};
      final joined = lessons
          .map((l) => (lesson: l, progress: progressMap[l.id]))
          .toList();
      return PaginationState(
        items: joined,
        hasMore: page.hasMore,
        lastCursorId: page.lastCursorId,
      );
    });
  }
}

final myVideosProvider = AsyncNotifierProvider<
    MyVideosNotifier,
    PaginationState<({Lesson lesson, WatchProgress? progress})>>(
  MyVideosNotifier.new,
);

/// Tracks moving watermark overlay position (jumps every 10-15s).
final watermarkLogicProvider = Provider<WatermarkLogic>((_) => WatermarkLogic());

