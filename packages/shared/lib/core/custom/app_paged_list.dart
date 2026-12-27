import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../responsive/responsive_extensions.dart';
import '../theme/dimensions.dart';
import 'app_async_view.dart';
import 'pagination_controls.dart';

/// Adaptive list: infinite scroll on Mobile/Small Tablet and classic
/// pagination controls on Large Tablet.
class AppPagedList<T> extends StatelessWidget {
  const AppPagedList({
    super.key,
    required this.items,
    required this.itemBuilder,
    required this.hasMore,
    required this.isFetchingMore,
    required this.onLoadMore,
    this.currentPage = 1,
    this.onPreviousPage,
    this.emptyKey = 'common_empty',
    this.separator = const SizedBox.shrink(),
  });

  final List<T> items;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final bool hasMore;
  final bool isFetchingMore;
  final VoidCallback onLoadMore;
  final int currentPage;
  final VoidCallback? onPreviousPage;
  final String emptyKey;
  final Widget separator;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return isFetchingMore
          ? const Center(child: CircularProgressIndicator())
          : AppEmptyState(messageKey: emptyKey);
    }
    final list = ListView.separated(
      padding: const EdgeInsets.all(Dimensions.paddingMD),
      itemCount: items.length + (hasMore ? 1 : 0),
      separatorBuilder: (_, _) => separator,
      itemBuilder: (context, index) {
        if (index >= items.length) {
          return const Padding(
            padding: EdgeInsets.all(Dimensions.paddingMD),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        return itemBuilder(context, items[index]);
      },
    );
    if (!context.isLargeTabletOrDesktop) {
      return NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          final metrics = notification.metrics;
          if (metrics.pixels >= metrics.maxScrollExtent - 200 &&
              hasMore &&
              !isFetchingMore) {
            onLoadMore();
          }
          return false;
        },
        child: list,
      );
    }
    return Column(
      children: [
        Expanded(child: list),
        PaginationControls(
          currentPage: currentPage,
          hasMore: hasMore,
          onPrevious: currentPage > 1 ? onPreviousPage : null,
          onNext: onLoadMore,
        ),
      ],
    );
  }
}

/// Centered progress indicator used by tabbed pages.
class AppLoading extends StatelessWidget {
  const AppLoading({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}

/// Standard form width wrapper for Small Tablet readability.
class AppFormFrame extends StatelessWidget {
  const AppFormFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Dimensions.formMaxWidth),
        child: child,
      ),
    );
  }
}

/// Helper text for simple error rows.
String appErrorText(Object? error) => failureText(error);

/// Convenience for translating common keys in logic-light screens.
String tKey(String key) => key.tr();
