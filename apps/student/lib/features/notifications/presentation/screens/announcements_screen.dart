import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../../../../common/format_utils.dart';
import '../providers/notifications_provider.dart';

class AnnouncementsScreen extends ConsumerWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(studentAnnouncementsProvider);
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(studentAnnouncementsProvider),
      data: (items) => RefreshIndicator(
        onRefresh: () async => ref.invalidate(studentAnnouncementsProvider),
        child: items.isEmpty
            ? ListView(
                children: [
                  const SizedBox(height: Dimensions.paddingXL * 2),
                  const AppEmptyState(messageKey: 'announcements_empty'),
                ],
              )
            : ListView.builder(
                padding: const EdgeInsets.all(Dimensions.paddingMD),
                itemCount: items.length,
                itemBuilder: (context, index) => FadeInUp(
                  delay: Duration(milliseconds: 50 * index),
                  child: _AnnouncementCard(announcement: items[index]),
                ),
              ),
      ),
    );
  }
}

class _AnnouncementCard extends StatelessWidget {
  const _AnnouncementCard({required this.announcement});

  final Announcement announcement;

  @override
  Widget build(BuildContext context) {
    return AppSectionCard(
      title: announcement.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(announcement.body),
          const SizedBox(height: Dimensions.paddingSM),
          Text(
            formatDateTime(announcement.createdAt),
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
