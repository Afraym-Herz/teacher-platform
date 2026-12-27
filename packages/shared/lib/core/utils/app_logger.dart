import 'dart:developer' as developer;

/// Structured logger backed by `dart:developer`.
abstract final class AppLogger {
  /// Logs an informational message.
  static void info(String message, {String name = 'teacher_platform'}) {
    developer.log(message, name: name, level: 800);
  }

  /// Logs a warning message.
  static void warning(
    String message, {
    String name = 'teacher_platform',
    Object? error,
  }) {
    developer.log(message, name: name, level: 900, error: error);
  }

  /// Logs a severe error with optional stack trace.
  static void error(
    String message, {
    String name = 'teacher_platform',
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: name,
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }
}

