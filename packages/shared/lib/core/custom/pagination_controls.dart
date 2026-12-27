import 'package:flutter/material.dart';

/// Placeholder Large Tablet pagination controls ([< Prev] [1] [2] [Next >]).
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
  Widget build(BuildContext context) => const SizedBox.shrink();
}

