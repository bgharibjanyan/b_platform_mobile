import 'package:dio/dio.dart';

import 'api_exception.dart';

/// Converts a [DioException] into an [ApiException] using the
/// `{ error: { code, message, fields? } }` body the mobile API returns.
ApiException mapDioException(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const ApiException(kind: ApiErrorKind.timeout);
    case DioExceptionType.connectionError:
      return const ApiException(kind: ApiErrorKind.network);
    case DioExceptionType.badResponse:
      return _fromResponse(error.response);
    case DioExceptionType.badCertificate:
    case DioExceptionType.cancel:
    case DioExceptionType.unknown:
      return const ApiException(kind: ApiErrorKind.unknown);
  }
}

ApiException _fromResponse(Response<Object?>? response) {
  final status = response?.statusCode;
  final body = _errorBody(response?.data);
  final code = body?['code'];
  final message = body?['message'];
  return ApiException(
    kind: _kindFor(status, code is String ? code : null),
    code: code is String ? code : null,
    message: message is String ? message : null,
    statusCode: status,
    fieldErrors: _fields(body?['fields']),
  );
}

Map<String, Object?>? _errorBody(Object? data) {
  if (data is Map<String, Object?>) {
    final error = data['error'];
    if (error is Map<String, Object?>) return error;
  }
  return null;
}

Map<String, String> _fields(Object? raw) {
  if (raw is! Map<String, Object?>) return const {};
  return {
    for (final entry in raw.entries)
      if (entry.value is String) entry.key: entry.value! as String,
  };
}

ApiErrorKind _kindFor(int? status, String? code) {
  switch (code) {
    case 'not_found':
      return ApiErrorKind.notFound;
    case 'validation':
      return ApiErrorKind.validation;
    case 'unauthorized':
      return ApiErrorKind.unauthorized;
    case 'forbidden':
      return ApiErrorKind.forbidden;
    case 'rate_limited':
      return ApiErrorKind.rateLimited;
    case 'conflict':
      return ApiErrorKind.conflict;
  }
  return switch (status) {
    400 || 422 => ApiErrorKind.validation,
    401 => ApiErrorKind.unauthorized,
    403 => ApiErrorKind.forbidden,
    404 => ApiErrorKind.notFound,
    409 => ApiErrorKind.conflict,
    429 => ApiErrorKind.rateLimited,
    final int s when s >= 500 => ApiErrorKind.server,
    _ => ApiErrorKind.unknown,
  };
}
