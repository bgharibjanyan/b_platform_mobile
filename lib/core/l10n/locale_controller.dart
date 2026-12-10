import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/preferences.dart';
import 'app_locale.dart';

/// Device locales, overridable in tests.
final deviceLocalesProvider = Provider<List<Locale>>(
  (ref) => PlatformDispatcher.instance.locales,
);

/// Current UI language, persisted in shared_preferences.
class LocaleController extends Notifier<AppLocale> {
  static const String storageKey = 'ui_locale';

  @override
  AppLocale build() {
    final saved = ref.read(sharedPreferencesProvider).getString(storageKey);
    return AppLocale.tryParse(saved) ??
        AppLocale.fromDevice(ref.read(deviceLocalesProvider));
  }

  Future<void> select(AppLocale locale) async {
    state = locale;
    await ref
        .read(sharedPreferencesProvider)
        .setString(storageKey, locale.code);
  }
}

final localeControllerProvider = NotifierProvider<LocaleController, AppLocale>(
  LocaleController.new,
);
