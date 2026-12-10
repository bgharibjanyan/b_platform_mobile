import 'dart:async';

import 'package:alchemist/alchemist.dart';

/// Only CI-style goldens (text drawn as blocks) are compared, so the same
/// files pass on Windows, macOS and Linux runners.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  return AlchemistConfig.runWithConfig(
    config: const AlchemistConfig(
      platformGoldensConfig: PlatformGoldensConfig(enabled: false),
    ),
    run: testMain,
  );
}
