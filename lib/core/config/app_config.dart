import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Build-time configuration passed with `--dart-define`.
///
/// `API_URL` and `SITE_URL` are origins such as `http://10.0.2.2:3000`.
class AppConfig {
  const AppConfig({required this.apiUrl, required this.siteUrl});

  /// Reads the `--dart-define` values and fails fast if one is missing.
  factory AppConfig.fromEnvironment() {
    return AppConfig.parse(
      apiUrl: const String.fromEnvironment('API_URL'),
      siteUrl: const String.fromEnvironment('SITE_URL'),
    );
  }

  /// Validates raw values. Throws [StateError] when a value is missing or
  /// is not an absolute http(s) URL.
  factory AppConfig.parse({required String apiUrl, required String siteUrl}) {
    return AppConfig(
      apiUrl: _requireOrigin('API_URL', apiUrl),
      siteUrl: _requireOrigin('SITE_URL', siteUrl),
    );
  }

  final Uri apiUrl;
  final Uri siteUrl;

  static const String apiBasePath = '/api/mobile/v1/';

  /// Base URL for every mobile API request.
  Uri get apiBaseUrl => apiUrl.replace(path: apiBasePath);

  static Uri _requireOrigin(String name, String value) {
    if (value.isEmpty) {
      throw StateError('Missing --dart-define=$name');
    }
    final uri = Uri.tryParse(value);
    final validScheme =
        uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
    if (!validScheme || uri.host.isEmpty) {
      throw StateError('$name must be an absolute http(s) URL');
    }
    return uri.replace(path: '', query: null, fragment: null);
  }
}

/// Overridden in `main()` with [AppConfig.fromEnvironment].
final appConfigProvider = Provider<AppConfig>(
  (ref) => throw UnimplementedError('appConfigProvider must be overridden'),
);
