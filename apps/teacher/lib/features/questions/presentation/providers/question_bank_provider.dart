import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

/// Tracks 500ms debounced search query + `isSearching` flag per CLAUDE.md.
final questionSearchQueryProvider = StateProvider<String>((_) => '');
final questionIsSearchingProvider = StateProvider<bool>((_) => false);

class QuestionBankNotifier extends AsyncNotifier<PaginationState<BankQuestion>> {
  Timer? _debounce;

  @override
  Future<PaginationState<BankQuestion>> build() {
    ref.onDispose(() => _debounce?.cancel());
    return _fetch(reset: true);
  }

  void onSearchChanged(String raw) {
    ref.read(questionIsSearchingProvider.notifier).state = true;
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: FirebaseConstants.searchDebounceMs),
      () async {
        ref.read(questionSearchQueryProvider.notifier).state = raw.trim();
        await refresh();
        ref.read(questionIsSearchingProvider.notifier).state = false;
      },
    );
  }

  Future<void> refresh() async {
    state = AsyncData(await _fetch(reset: true));
  }

  Future<void> fetchNextPage() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore || current.isFetchingMore) return;
    state = AsyncData(current.copyWith(isFetchingMore: true));
    final next = await _fetch(reset: false, cursor: current.lastCursorId);
    state = AsyncData(next.copyWith(items: [...current.items, ...next.items]));
  }

  Future<PaginationState<BankQuestion>> _fetch({
    required bool reset,
    String? cursor,
  }) async {
    final tag = ref.read(questionSearchQueryProvider);
    final res = await ref.read(questionBankServiceProvider).getQuestions(
          tag: tag.isEmpty ? null : tag,
          startAfterId: reset ? null : cursor,
        );
    return res.fold((f) => throw f, (page) => page);
  }
}

final questionBankProvider =
    AsyncNotifierProvider<QuestionBankNotifier, PaginationState<BankQuestion>>(
  QuestionBankNotifier.new,
);

