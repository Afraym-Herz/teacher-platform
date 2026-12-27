import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final unreadNotificationsCountProvider = StreamProvider<int>((ref) {
  final uid = ref.read(authServiceProvider).currentSession?.uid;
  if (uid == null) return const Stream.empty();
  return ref.watch(notificationServiceProvider).watchUnreadCount(uid);
});

class StudentNotificationsNotifier
    extends AsyncNotifier<PaginationState<AppNotification>> {
  @override
  Future<PaginationState<AppNotification>> build() => _fetch(reset: true);

  Future<void> fetchNextPage() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore || current.isFetchingMore) return;
    state = AsyncData(current.copyWith(isFetchingMore: true));
    final next = await _fetch(reset: false, cursor: current.lastCursorId);
    state = AsyncData(next.copyWith(items: [...current.items, ...next.items]));
  }

  Future<void> markRead(String notificationId) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return;
    final res = await ref.read(notificationServiceProvider).markNotificationRead(
          uid: uid,
          notificationId: notificationId,
        );
    res.fold((_) {}, (_) {
      final current = state.valueOrNull;
      if (current == null) return;
      state = AsyncData(
        current.copyWith(
          items: [
            for (final n in current.items)
              n.id == notificationId
                  ? AppNotification(
                      id: n.id,
                      title: n.title,
                      body: n.body,
                      type: n.type,
                      read: true,
                      createdAt: n.createdAt,
                      refId: n.refId,
                    )
                  : n,
          ],
        ),
      );
    });
  }

  Future<PaginationState<AppNotification>> _fetch({
    required bool reset,
    String? cursor,
  }) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return const PaginationState(hasMore: false);
    final res = await ref.read(notificationServiceProvider).getNotifications(
          uid: uid,
          startAfterId: reset ? null : cursor,
        );
    return res.fold((f) => throw f, (page) => page);
  }
}

final studentNotificationsProvider = AsyncNotifierProvider<
    StudentNotificationsNotifier, PaginationState<AppNotification>>(
  StudentNotificationsNotifier.new,
);

final studentAnnouncementsProvider =
    FutureProvider<List<Announcement>>((ref) async {
  final res = await ref.read(notificationServiceProvider).getAnnouncements();
  return res.fold((f) => throw f, (list) => list);
});

