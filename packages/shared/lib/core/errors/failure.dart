import 'app_error_code.dart';

/// Immutable domain failure carrying a standard [AppErrorCode].
class Failure {
  const Failure({
    required this.code,
    required this.message,
    this.messages = const [],
  });

  final AppErrorCode code;
  final String message;
  final List<String> messages;

  factory Failure.unauthenticated([String message = 'error_unauthenticated']) =>
      Failure(code: AppErrorCode.unauthenticated, message: message);

  factory Failure.forbidden([String message = 'error_forbidden']) =>
      Failure(code: AppErrorCode.forbidden, message: message);

  factory Failure.deviceMismatch([String message = 'error_device_mismatch']) =>
      Failure(code: AppErrorCode.deviceMismatch, message: message);

  factory Failure.notFound([String message = 'error_not_found']) =>
      Failure(code: AppErrorCode.notFound, message: message);

  factory Failure.conflict([String message = 'error_conflict']) =>
      Failure(code: AppErrorCode.conflict, message: message);

  factory Failure.validation(
    String message, [
    List<String> messages = const [],
  ]) =>
      Failure(
        code: AppErrorCode.validation,
        message: message,
        messages: messages,
      );

  factory Failure.rateLimited([String message = 'error_rate_limited']) =>
      Failure(code: AppErrorCode.rateLimited, message: message);

  factory Failure.examClosed([String message = 'error_exam_closed']) =>
      Failure(code: AppErrorCode.examClosed, message: message);

  factory Failure.network([String message = 'error_network']) =>
      Failure(code: AppErrorCode.network, message: message);

  factory Failure.internal([String message = 'error_internal']) =>
      Failure(code: AppErrorCode.internal, message: message);

  @override
  String toString() => 'Failure(${code.wireCode}: $message)';
}

