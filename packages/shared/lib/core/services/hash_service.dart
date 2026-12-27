import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Pure Dart SHA-256 hashing service for unlock codes and device identifiers.
class HashService {
  const HashService();

  /// Returns lowercase hex SHA-256 digest of [input].
  String sha256Hex(String input) {
    final bytes = utf8.encode(input);
    return sha256.convert(bytes).toString();
  }
}

