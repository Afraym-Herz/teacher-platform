import 'dart:math';

import '../../../../core/services/hash_service.dart';

/// Pure Dart 12-char unlock code generator, normalizer, and SHA-256 hasher.
/// Excludes ambiguous characters (`0`, `O`, `1`, `I`).
class CodeLogic {
  CodeLogic({
    HashService? hashService,
    Random? random,
  })  : _hashService = hashService ?? const HashService(),
        _random = random ?? Random.secure();

  static const String alphabet = '23456789ABCDEFGHJKLMNPQRSTUVWXYZ';
  static const int codeLength = 12;

  final HashService _hashService;
  final Random _random;

  /// Strips whitespace/hyphens and uppercases input before hashing.
  String normalize(String raw) =>
      raw.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  /// Validates that normalized code has exact length and allowed alphabet.
  bool isValidFormat(String raw) {
    final clean = normalize(raw);
    if (clean.length != codeLength) return false;
    return clean.split('').every(alphabet.contains);
  }

  /// Returns SHA-256 hex digest of the normalized code.
  String hashCodeString(String raw) => _hashService.sha256Hex(normalize(raw));

  /// Generates [count] unique plaintext codes and their corresponding hashes.
  List<({String plain, String hash})> generateUniqueCodes(int count) {
    final seen = <String>{};
    final result = <({String plain, String hash})>[];
    while (result.length < count) {
      final buffer = StringBuffer();
      for (var i = 0; i < codeLength; i++) {
        buffer.write(alphabet[_random.nextInt(alphabet.length)]);
      }
      final plain = buffer.toString();
      if (seen.add(plain)) {
        result.add((plain: plain, hash: _hashService.sha256Hex(plain)));
      }
    }
    return result;
  }
}

