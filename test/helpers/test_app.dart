import 'package:b_platform_mobile/app/app.dart';
import 'package:b_platform_mobile/core/config/app_config.dart';
import 'package:b_platform_mobile/core/l10n/locale_controller.dart';
import 'package:b_platform_mobile/core/network/connectivity_provider.dart';
import 'package:b_platform_mobile/core/storage/preferences.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final testConfig = AppConfig.parse(
  apiUrl: 'http://10.0.2.2:3000',
  siteUrl: 'http://10.0.2.2:3000',
);

Future<Widget> buildTestApp({
  Map<String, Object> prefs = const {},
  List<Locale> deviceLocales = const [Locale('en')],
  bool offline = false,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final preferences = await SharedPreferences.getInstance();
  return ProviderScope(
    overrides: [
      appConfigProvider.overrideWithValue(testConfig),
      sharedPreferencesProvider.overrideWithValue(preferences),
      deviceLocalesProvider.overrideWithValue(deviceLocales),
      isOfflineProvider.overrideWith((ref) => Stream.value(offline)),
    ],
    child: const BPlatformApp(),
  );
}
