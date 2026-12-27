import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

/// Handles unlock code redemption with pre-check & lost-response retry.
class RedeemCodeNotifier extends AsyncNotifier<Unit?> {
  @override
  Future<Unit?> build() async => null;

  Future<Result<Unit>> redeem({
    required String lessonId,
    required String rawCode,
  }) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return Left(Failure.unauthenticated());
    state = const AsyncLoading();
    final res = await ref.read(unlockServiceProvider).redeemCode(
          uid: uid,
          lessonId: lessonId,
          rawCode: rawCode,
        );
    state = res.fold(
      (f) => AsyncError(f, StackTrace.current),
      (u) => AsyncData(u),
    );
    return res;
  }
}

final redeemCodeProvider = AsyncNotifierProvider<RedeemCodeNotifier, Unit?>(
  RedeemCodeNotifier.new,
);

