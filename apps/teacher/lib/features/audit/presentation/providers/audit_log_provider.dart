import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

class AuditLogNotifier extends AsyncNotifier<PaginationState<AuditLog>> {
  @override
  Future<PaginationState<AuditLog>> build() => _fetch(reset: true);

  Future<void> fetchNextPage() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore || current.isFetchingMore) return;
    state = AsyncData(current.copyWith(isFetchingMore: true));
    final next = await _fetch(reset: false, cursor: current.lastCursorId);
    state = AsyncData(next.copyWith(items: [...current.items, ...next.items]));
  }

  Future<PaginationState<AuditLog>> _fetch({
    required bool reset,
    String? cursor,
  }) async {
    final res = await ref.read(auditServiceProvider).getAuditLogs(
          startAfterId: reset ? null : cursor,
        );
    return res.fold((f) => throw f, (page) => page);
  }
}

final auditLogProvider =
    AsyncNotifierProvider<AuditLogNotifier, PaginationState<AuditLog>>(
  AuditLogNotifier.new,
);

