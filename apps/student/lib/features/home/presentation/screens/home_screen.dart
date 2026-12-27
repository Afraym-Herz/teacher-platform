import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../../../exams/presentation/providers/exam_providers.dart';
import '../providers/home_provider.dart';
import '../widgets/home_sections.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(examRecoveryProvider);
    final home = ref.watch(studentHomeProvider);
    final name = ref.watch(studentProfileProvider).valueOrNull?.name ?? '';
    final now = ref.watch(serverClockProvider).now();
    return AppAsyncView<StudentHomeData>(
      value: home,
      onRetry: () => ref.invalidate(studentHomeProvider),
      data: (data) => RefreshIndicator(
        onRefresh: () async => ref.invalidate(studentHomeProvider),
        child: ListView(
          padding: const EdgeInsets.all(Dimensions.paddingMD),
          children: [
            if (name.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: Dimensions.paddingSM),
                child: Text(
                  'home_welcome'.tr(namedArgs: {'name': name}),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            FadeInUp(
              child: ContinueWatchingSection(
                items: data.continueWatching,
                lessonsById: data.lessonsById,
              ),
            ),
            FadeInUp(
              delay: const Duration(milliseconds: 100),
              child: UpcomingExamsSection(
                exams: data.upcomingExams,
                now: now,
              ),
            ),
            FadeInUp(
              delay: const Duration(milliseconds: 200),
              child: PendingHomeworkSection(items: data.pendingHomework),
            ),
          ],
        ),
      ),
    );
  }
}
