import 'package:cloud_firestore/cloud_firestore.dart';

/// Parses Firestore [Timestamp], ISO string, or [DateTime] into UTC [DateTime].
DateTime parseDateTime(dynamic value) {
  if (value is Timestamp) return value.toDate().toUtc();
  if (value is DateTime) return value.toUtc();
  if (value is String) return DateTime.parse(value).toUtc();
  return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
}

/// Parses nullable Firestore date values into UTC [DateTime?].
DateTime? parseNullableDateTime(dynamic value) {
  if (value == null) return null;
  return parseDateTime(value);
}

/// JSON converter helper for required [DateTime] fields in `@freezed` models.
DateTime dateTimeFromJson(dynamic value) => parseDateTime(value);

/// JSON converter helper for nullable [DateTime] fields in `@freezed` models.
DateTime? nullableDateTimeFromJson(dynamic value) =>
    parseNullableDateTime(value);

