import 'package:b_platform_mobile/core/logging/app_logger.dart';
import 'package:b_platform_mobile/core/security/url_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UrlPolicy.image', () {
    test('accepts https', () {
      expect(UrlPolicy.image('https://cdn.example/a.png'), isNotNull);
    });

    test('rejects http unless the host is a dev host', () {
      expect(UrlPolicy.image('http://evil.example/a.png'), isNull);
      expect(
        UrlPolicy.image('http://10.0.2.2:3000/a.png', devHosts: {'10.0.2.2'}),
        isNotNull,
      );
    });

    test('rejects relative, empty and data URLs', () {
      expect(UrlPolicy.image('/uploads/a.png'), isNull);
      expect(UrlPolicy.image(''), isNull);
      expect(UrlPolicy.image(null), isNull);
      expect(UrlPolicy.image('data:image/png;base64,AAAA'), isNull);
    });
  });

  group('UrlPolicy.link', () {
    test('allows contact schemes', () {
      expect(UrlPolicy.link('tel:+37410000000'), isNotNull);
      expect(UrlPolicy.link('mailto:jobs@example.com'), isNotNull);
      expect(UrlPolicy.link('geo:40.18,44.51'), isNotNull);
      expect(UrlPolicy.link('HTTPS://example.com'), isNotNull);
    });

    test('blocks script and file schemes', () {
      expect(UrlPolicy.link('javascript:alert(1)'), isNull);
      expect(UrlPolicy.link('file:///etc/passwd'), isNull);
      expect(UrlPolicy.link('intent://scan#Intent;end'), isNull);
      expect(UrlPolicy.link('https://'), isNull);
    });
  });

  test('logger redacts tokens and emails', () {
    final out = AppLogger.redact('Bearer abc.def-123 for a.b@example.com');
    expect(out, 'Bearer <redacted> for <email>');
  });
}
