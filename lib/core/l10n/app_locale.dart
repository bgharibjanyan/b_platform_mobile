import 'dart:ui';

/// The three UI languages the app ships with.
enum AppLocale {
  hy('hy'),
  ru('ru'),
  en('en');

  const AppLocale(this.code);

  final String code;

  static const AppLocale fallback = AppLocale.hy;

  Locale get locale => Locale(code);

  static AppLocale? tryParse(String? code) {
    for (final value in AppLocale.values) {
      if (value.code == code) return value;
    }
    return null;
  }

  /// Picks the first supported device language, else [fallback].
  static AppLocale fromDevice(List<Locale> deviceLocales) {
    for (final locale in deviceLocales) {
      final match = tryParse(locale.languageCode);
      if (match != null) return match;
    }
    return fallback;
  }
}
