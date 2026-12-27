import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

/// Stores/reads Bunny Stream API key strictly in the device keystore.
class BunnyKeyNotifier extends AsyncNotifier<bool> {
  @override
  Future<bool> build() async {
    final key = await ref.read(secureStorageServiceProvider).readBunnyApiKey();
    return key != null && key.isNotEmpty;
  }

  Future<void> saveKey(String apiKey) async {
    await ref.read(secureStorageServiceProvider).saveBunnyApiKey(apiKey);
    state = AsyncData(apiKey.trim().isNotEmpty);
  }

  Future<void> clearKey() async {
    await ref.read(secureStorageServiceProvider).clearBunnyApiKey();
    state = const AsyncData(false);
  }
}

final bunnyKeyProvider = AsyncNotifierProvider<BunnyKeyNotifier, bool>(
  BunnyKeyNotifier.new,
);

