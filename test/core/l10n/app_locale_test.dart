import 'dart:ui';

import 'package:b_platform_mobile/core/l10n/app_locale.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('picks the first supported device locale', () {
    expect(
      AppLocale.fromDevice(const [Locale('de'), Locale('ru')]),
      AppLocale.ru,
    );
  });

  test('falls back to Armenian', () {
    expect(AppLocale.fromDevice(const [Locale('de')]), AppLocale.hy);
    expect(AppLocale.fromDevice(const []), AppLocale.hy);
  });

  test('tryParse ignores unknown codes', () {
    expect(AppLocale.tryParse('en'), AppLocale.en);
    expect(AppLocale.tryParse('fr'), isNull);
    expect(AppLocale.tryParse(null), isNull);
  });
}
