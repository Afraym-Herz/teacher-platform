/// Generic immutable pagination state used by paged lists across both apps.
class PaginationState<T> {
  const PaginationState({
    this.items = const [],
    this.currentPage = 1,
    this.hasMore = true,
    this.isFetchingMore = false,
    this.lastCursorId,
  });

  final List<T> items;
  final int currentPage;
  final bool hasMore;
  final bool isFetchingMore;
  final String? lastCursorId;

  PaginationState<T> copyWith({
    List<T>? items,
    int? currentPage,
    bool? hasMore,
    bool? isFetchingMore,
    String? lastCursorId,
  }) {
    return PaginationState<T>(
      items: items ?? this.items,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isFetchingMore: isFetchingMore ?? this.isFetchingMore,
      lastCursorId: lastCursorId ?? this.lastCursorId,
    );
  }
}

