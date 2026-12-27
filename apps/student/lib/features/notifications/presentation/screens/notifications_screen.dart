import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../../../../common/format_utils.dart';
import '../providers/notifications_provider.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(studentNotificationsProvider);
    final notifier = ref.read(studentNotificationsProvider.notifier);
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(studentNotificationsProvider),
      data: (page) => AppPagedList<AppNotification>(
        items: page.items,
        hasMore: page.hasMore,
        isFetchingMore: page.isFetchingMore,
        currentPage: page.currentPage,
        onLoadMore: notifier.fetchNextPage,
        emptyKey: 'notifications_empty',
        separator: const SizedBox(height: Dimensions.paddingSM),
        itemBuilder: (context, item) => _NotificationTile(
          notification: item,
          onTap: () => notifier.markRead(item.id),
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.notification, required this.onTap});

  final AppNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      color: notification.read ? null : scheme.primaryContainer.withValues(alpha: 0.35),
      child: ListTile(
        leading: Icon(
          notification.read
              ? Icons.notifications_none
              : Icons.notifications_active,
          color: notification.read ? null : scheme.primary,
        ),
        title: Text(notification.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (notification.body.isNotEmpty) Text(notification.body),
            const SizedBox(height: Dimensions.paddingXS),
            Text(
              formatDateTime(notification.createdAt),
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
