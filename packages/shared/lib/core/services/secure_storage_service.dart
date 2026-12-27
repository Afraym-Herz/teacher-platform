import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Device keystore wrapper storing the teacher app Bunny Stream API key only.
/// Never store this key in Firestore or in the student app.
class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  static const String _bunnyApiKey = 'bunny_stream_api_key';
  final FlutterSecureStorage _storage;

  Future<void> saveBunnyApiKey(String apiKey) =>
      _storage.write(key: _bunnyApiKey, value: apiKey.trim());

  Future<String?> readBunnyApiKey() => _storage.read(key: _bunnyApiKey);

  /// Must be called on teacher app sign-out.
  Future<void> clearBunnyApiKey() => _storage.delete(key: _bunnyApiKey);
}

