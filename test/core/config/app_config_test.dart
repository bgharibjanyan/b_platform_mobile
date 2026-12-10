import 'package:b_platform_mobile/core/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('builds the API base URL from the origin', () {
    final config = AppConfig.parse(
      apiUrl: 'http://10.0.2.2:3000/',
      siteUrl: 'https://b.example',
    );
    expect(config.apiBaseUrl.toString(), 'http://10.0.2.2:3000/api/mobile/v1/');
    expect(config.siteUrl.toString(), 'https://b.example');
  });

  test('fails fast when a value is missing', () {
    expect(
      () => AppConfig.parse(apiUrl: '', siteUrl: 'https://b.example'),
      throwsStateError,
    );
  });

  test('rejects non-http URLs', () {
    expect(
      () => AppConfig.parse(apiUrl: 'ftp://x', siteUrl: 'https://b.example'),
      throwsStateError,
    );
    expect(
      () => AppConfig.parse(apiUrl: 'not a url', siteUrl: 'https://b.example'),
      throwsStateError,
    );
  });
}
