import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

/// Hive-backed local storage strictly for homework drafts, exam-in-progress
/// marker, and UI preferences (language/theme). Never queues Firestore writes.
class LocalStorageService {
  static const String _boxName = 'teacher_platform_local';
  static const String keyExamMarker = 'exam_in_progress_marker';
  static const String keyHomeworkDraftPrefix = 'homework_draft_';
  static const String keyLocale = 'app_locale';
  static const String keyThemeMode = 'app_theme_mode';
  static const String keyBunnyLibraryId = 'bunny_library_id';

  Box<String>? _box;

  Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox<String>(_boxName);
  }

  Box<String> get _requireBox {
    final box = _box;
    if (box == null) {
      throw StateError('LocalStorageService.init() must be called first.');
    }
    return box;
  }

  Future<void> writeJson(String key, Map<String, dynamic> value) =>
      _requireBox.put(key, jsonEncode(value));

  Map<String, dynamic>? readJson(String key) {
    final raw = _requireBox.get(key);
    if (raw == null || raw.isEmpty) return null;
    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic> ? decoded : null;
  }

  Future<void> writeString(String key, String value) =>
      _requireBox.put(key, value);

  String? readString(String key) => _requireBox.get(key);

  Future<void> remove(String key) => _requireBox.delete(key);
}

