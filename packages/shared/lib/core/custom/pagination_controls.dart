import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../theme/dimensions.dart';

/// Classic Large Tablet pagination controls: [Prev] [page] [Next].
class PaginationControls extends StatelessWidget {
  const PaginationControls({
    super.key,
    required this.currentPage,
    required this.hasMore,
    this.onPrevious,
    this.onNext,
  });

  final int currentPage;
  final bool hasMore;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingMD),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          OutlinedButton.icon(
            onPressed: currentPage > 1 ? onPrevious : null,
            icon: const Icon(Icons.chevron_left),
            label: Text('common_prev'.tr()),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingMD),
            child: Text('$currentPage'),
          ),
          OutlinedButton.icon(
            onPressed: hasMore ? onNext : null,
            icon: const Icon(Icons.chevron_right),
            iconAlignment: IconAlignment.end,
            label: Text('common_next'.tr()),
          ),
        ],
      ),
    );
  }
}
