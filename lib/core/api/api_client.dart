import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../l10n/locale_controller.dart';
import '../storage/token_storage.dart';
import 'api_exception.dart';
import 'interceptors.dart';
import 'session_events.dart';

/// Thin wrapper over [Dio] that always throws [ApiException].
///
/// Paths end with `/` (`jobs/`, `jobs/{id}/`): the site uses trailing
/// slashes and answers other paths with a redirect.
class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  Future<Map<String, Object?>> getJson(
    String path, {
    Map<String, Object?>? query,
  }) async {
    try {
      final response = await _dio.get<Map<String, Object?>>(
        path,
        queryParameters: _clean(query),
      );
      return response.data ?? const {};
    } on DioException catch (e) {
      final mapped = e.error;
      throw mapped is ApiException
          ? mapped
          : const ApiException(kind: ApiErrorKind.unknown);
    }
  }

  static Map<String, Object?>? _clean(Map<String, Object?>? query) {
    if (query == null) return null;
    return {
      for (final entry in query.entries)
        if (entry.value != null && entry.value != '') entry.key: entry.value,
    };
  }
}

Dio buildDio({
  required AppConfig config,
  required TokenStorage tokens,
  required String Function() languageCode,
  required Future<void> Function() onUnauthorized,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl.toString(),
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      responseType: ResponseType.json,
      headers: {'Accept': 'application/json', 'X-Api-Version': '1'},
    ),
  );
  dio.interceptors.addAll([
    AuthInterceptor(tokens),
    LanguageInterceptor(languageCode),
    ErrorInterceptor(onUnauthorized: onUnauthorized),
  ]);
  return dio;
}

final dioProvider = Provider<Dio>((ref) {
  final tokens = ref.watch(tokenStorageProvider);
  return buildDio(
    config: ref.watch(appConfigProvider),
    tokens: tokens,
    languageCode: () => ref.read(localeControllerProvider).code,
    onUnauthorized: () async {
      await tokens.clear();
      ref.read(sessionEventsProvider.notifier).signedOut();
    },
  );
});

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(ref.watch(dioProvider)),
);
