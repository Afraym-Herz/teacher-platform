/// Standard error codes matching future HTTP API status codes.
enum AppErrorCode {
  unauthenticated(401, 'UNAUTHENTICATED'),
  forbidden(403, 'FORBIDDEN'),
  deviceMismatch(403, 'DEVICE_MISMATCH'),
  notFound(404, 'NOT_FOUND'),
  conflict(409, 'CONFLICT'),
  validation(400, 'VALIDATION'),
  rateLimited(429, 'RATE_LIMITED'),
  examClosed(423, 'EXAM_CLOSED'),
  network(0, 'NETWORK'),
  internal(500, 'INTERNAL');

  const AppErrorCode(this.httpStatus, this.wireCode);

  final int httpStatus;
  final String wireCode;
}

