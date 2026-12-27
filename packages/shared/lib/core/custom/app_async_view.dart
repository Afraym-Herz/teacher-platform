import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../errors/failure.dart';
import '../theme/dimensions.dart';
import 'app_button.dart';

/// Resolves a [Failure] (or unknown error) into localized user-facing text.
String failureText(Object? error) {
  if (error is Failure) {
    final translated = error.message.tr();
    final base = translated == error.message && error.message.contains(' ')
        ? error.message
        : translated;
    if (error.messages.isEmpty) return base;
    return '$base\n${error.messages.join('\n')}';
  }
  return 'error_internal'.tr();
}

/// Standard loading / error / data presenter for Riverpod [AsyncValue]s.
class AppAsyncView<T> extends StatelessWidget {
  const AppAsyncView({
    super.key,
    required this.value,
    required this.data,
    this.onRetry,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return value.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.paddingLG),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline,
                size: Dimensions.iconLG,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: Dimensions.paddingMD),
              Text(failureText(error), textAlign: TextAlign.center),
              if (onRetry != null) ...[
                const SizedBox(height: Dimensions.paddingMD),
                AppButton(
                  label: 'common_retry'.tr(),
                  isOutlined: true,
                  onPressed: onRetry,
                ),
              ],
            ],
          ),
        ),
      ),
      data: data,
    );
  }
}

/// Compact centered empty-state widget.
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({super.key, this.messageKey = 'common_empty'});

  final String messageKey;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Dimensions.paddingLG),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: Dimensions.iconLG,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: Dimensions.paddingSM),
            Text(
              messageKey.tr(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
