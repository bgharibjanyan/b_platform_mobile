/// Stable error kinds the UI can map to messages.
enum ApiErrorKind {
  network,
  timeout,
  notFound,
  validation,
  unauthorized,
  forbidden,
  rateLimited,
  conflict,
  server,
  unknown,
}

/// Typed error raised by the API client for every failed request.
class ApiException implements Exception {
  const ApiException({
    required this.kind,
    this.code,
    this.message,
    this.statusCode,
    this.fieldErrors = const {},
  });

  final ApiErrorKind kind;

  /// Server error code from `{ error: { code } }`, when present.
  final String? code;

  /// Server message, for logs only; the UI uses localised text.
  final String? message;
  final int? statusCode;
  final Map<String, String> fieldErrors;

  @override
  String toString() => 'ApiException($kind, code: $code, status: $statusCode)';
}
