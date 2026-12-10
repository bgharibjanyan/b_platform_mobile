import 'package:flutter/foundation.dart';

/// Small logging wrapper. Never pass tokens or personal data to it;
/// [redact] is applied to every message as a second line of defence.
class AppLogger {
  const AppLogger._();

  static final RegExp _bearer = RegExp(r'Bearer\s+[A-Za-z0-9._~+/=-]+');
  static final RegExp _email = RegExp(r'[\w.+-]+@[\w-]+\.[\w.]+');

  static String redact(String message) => message
      .replaceAll(_bearer, 'Bearer <redacted>')
      .replaceAll(_email, '<email>');

  static void info(String message) => _log('INFO', message);

  static void warn(String message) => _log('WARN', message);

  static void error(String message, [Object? error]) {
    final suffix = error == null ? '' : ' (${error.runtimeType})';
    _log('ERROR', '$message$suffix');
  }

  static void _log(String level, String message) {
    if (kReleaseMode) return;
    debugPrint('[$level] ${redact(message)}');
  }
}
