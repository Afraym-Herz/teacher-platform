import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../../../core/errors/failure.dart';
import '../../../../core/services/secure_storage_service.dart';

/// Bunny Stream REST API datasource using the API key from device keystore.
class BunnyStreamDatasource {
  BunnyStreamDatasource({
    required this._secureStorage,
    http.Client? client,
    this._cdnHostname = '',
  })  : _client = client ?? http.Client();

  final SecureStorageService _secureStorage;
  final http.Client _client;
  final String _cdnHostname;

  Future<String> _requireKey() async {
    final key = await _secureStorage.readBunnyApiKey();
    if (key == null || key.isEmpty) {
      throw Failure.validation('settings_bunny_key');
    }
    return key;
  }

  Future<String> createVideo(String libraryId, String title) async {
    final key = await _requireKey();
    final res = await _client.post(
      Uri.parse('https://video.bunnycdn.com/library/$libraryId/videos'),
      headers: {'AccessKey': key, 'Content-Type': 'application/json'},
      body: jsonEncode({'title': title}),
    );
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Failure.internal('Bunny createVideo failed: ${res.statusCode}');
    }
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    return data['guid'] as String;
  }

  Future<void> uploadVideoFile(String libraryId, String videoId, String path) async {
    final key = await _requireKey();
    final bytes = await File(path).readAsBytes();
    final res = await _client.put(
      Uri.parse('https://video.bunnycdn.com/library/$libraryId/videos/$videoId'),
      headers: {'AccessKey': key, 'Content-Type': 'application/octet-stream'},
      body: bytes,
    );
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Failure.internal('Bunny upload failed: ${res.statusCode}');
    }
  }

  Future<({int status, int durationSec, String hlsUrl, String thumbUrl})>
      fetchStatus(String libraryId, String videoId) async {
    final key = await _requireKey();
    final res = await _client.get(
      Uri.parse('https://video.bunnycdn.com/library/$libraryId/videos/$videoId'),
      headers: {'AccessKey': key},
    );
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Failure.internal('Bunny status failed: ${res.statusCode}');
    }
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    final host = _cdnHostname.isEmpty ? 'vz-$libraryId.b-cdn.net' : _cdnHostname;
    return (
      status: (data['status'] as num?)?.toInt() ?? 0,
      durationSec: (data['length'] as num?)?.toInt() ?? 0,
      hlsUrl: 'https://$host/$videoId/playlist.m3u8',
      thumbUrl: 'https://$host/$videoId/thumbnail.jpg',
    );
  }

  Future<void> deleteVideo(String libraryId, String videoId) async {
    final key = await _requireKey();
    await _client.delete(
      Uri.parse('https://video.bunnycdn.com/library/$libraryId/videos/$videoId'),
      headers: {'AccessKey': key},
    );
  }
}

