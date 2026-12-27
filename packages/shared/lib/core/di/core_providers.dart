import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../server_time/server_clock.dart';
import '../server_time/server_time_service.dart';
import '../services/connectivity_service.dart';
import '../services/device_id_service.dart';
import '../services/hash_service.dart';
import '../services/local_storage_service.dart';
import '../services/pdf_export_service.dart';
import '../services/remote_config_service.dart';
import '../services/secure_storage_service.dart';

/// Feature flag allowing per-feature migration from Firebase to HTTP later.
final useFirebaseProvider = Provider<bool>((_) => true);

/// Active actor context populated after sign-in for staff audit logging.
final currentActorProvider =
    StateProvider<({String uid, String role})?>((_) => null);

final firebaseAuthProvider = Provider<FirebaseAuth>((_) => FirebaseAuth.instance);

final firestoreProvider = Provider<FirebaseFirestore>((_) {
  final db = FirebaseFirestore.instance;
  db.settings = const Settings(persistenceEnabled: false);
  return db;
});

final firebaseStorageProvider =
    Provider<FirebaseStorage>((_) => FirebaseStorage.instance);

final localStorageServiceProvider =
    Provider<LocalStorageService>((_) => LocalStorageService());

final secureStorageServiceProvider =
    Provider<SecureStorageService>((_) => SecureStorageService());

final connectivityServiceProvider =
    Provider<ConnectivityService>((_) => ConnectivityService());

final isOnlineProvider = StreamProvider<bool>(
  (ref) => ref.watch(connectivityServiceProvider).watchIsOnline(),
);

final deviceIdServiceProvider = Provider<DeviceIdService>(
  (_) => DeviceIdService(),
);

final hashServiceProvider = Provider<HashService>((_) => const HashService());

final serverClockProvider = Provider<ServerClock>((_) => ServerTimeService());

final remoteConfigServiceProvider =
    Provider<RemoteConfigService>((_) => RemoteConfigService());

final updateRequiredProvider = FutureProvider<bool>(
  (ref) => ref.watch(remoteConfigServiceProvider).isUpdateRequired(),
);

final pdfExportServiceProvider =
    Provider<PdfExportService>((_) => const SimplePdfExportService());

