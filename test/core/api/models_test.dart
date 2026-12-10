import 'package:b_platform_mobile/core/api/models/app_meta.dart';
import 'package:b_platform_mobile/core/api/models/paged.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppMeta', () {
    final meta = AppMeta.fromJson({
      'minSupportedAppVersion': '1.2.0',
      'latestAppVersion': '1.4.0',
      'locales': ['hy', 'ru', 'en'],
    });

    test('parses and defaults missing lists', () {
      expect(meta.locales, ['hy', 'ru', 'en']);
      expect(meta.contentLocales, isEmpty);
    });

    test('requiresUpdate compares versions numerically', () {
      expect(meta.requiresUpdate('1.1.9'), isTrue);
      expect(meta.requiresUpdate('1.2.0+7'), isFalse);
      expect(meta.requiresUpdate('1.10.0'), isFalse);
    });
  });

  group('Paged', () {
    test('keeps 16-digit ids as strings', () {
      final page = Paged<String>.fromJson({
        'items': ['9100000000000001'],
        'nextCursor': 'abc',
      }, (json) => json! as String);
      expect(page.items.single, '9100000000000001');
      expect(page.hasMore, isTrue);
    });

    test('no cursor means no more pages', () {
      final page = Paged<String>.fromJson({
        'items': <Object?>[],
        'nextCursor': null,
      }, (json) => json! as String);
      expect(page.hasMore, isFalse);
    });
  });
}
