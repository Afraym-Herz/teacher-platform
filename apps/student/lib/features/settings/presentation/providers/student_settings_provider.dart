import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

class StudentSettingsNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<Result<Unit>> updateProfile({
    required String name,
    required String phone,
  }) async {
    final uid = ref.read(authServiceProvider).currentSession?.uid;
    if (uid == null) return Left(Failure.unauthenticated());
    return ref.read(deviceServiceProvider).updateProfile(
          uid: uid,
          name: name.trim(),
          phone: phone.trim(),
        );
  }

  Future<Result<Unit>> changePassword(String newPassword) =>
      ref.read(authServiceProvider).changePassword(newPassword);

  Future<Result<Unit>> signOut() => ref.read(authServiceProvider).signOut();
}

final studentSettingsProvider =
    AsyncNotifierProvider<StudentSettingsNotifier, void>(
  StudentSettingsNotifier.new,
);

/// Visibility toggle for the change-password fields on the student app.
final studentPasswordChangeVisibleProvider = StateProvider<bool>((_) => false);
