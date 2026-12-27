import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../di/core_providers.dart';

/// True when connectivity is known to be lost. Server actions are disabled.
bool isOffline(WidgetRef ref) =>
    ref.watch(isOnlineProvider).valueOrNull == false;
