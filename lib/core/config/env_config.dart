import 'package:flutter/foundation.dart';

/// Environment configuration injected via `--dart-define`.
class EnvConfig {
  EnvConfig._();

  /// Base API URL. Override in staging/production via:
  /// `--dart-define=API_BASE_URL=https://api.example.com`
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    // defaultValue: 'http://192.168.1.108:8000',
    defaultValue: 'http://192.168.1.132/nelson/backend',
  );

  /// API path prefix. Override via `--dart-define=API_PROJECT_PATH=/mobile/`.
  static const String apiProjectPath = String.fromEnvironment(
    'API_PROJECT_PATH',
    defaultValue: '/mobile/',
  );

  /// Set `--dart-define=ALLOW_CLEARTEXT_HTTP=true` only if an internal release
  /// build intentionally targets an HTTP-only LAN server.
  static const bool allowCleartextHttp = bool.fromEnvironment(
    'ALLOW_CLEARTEXT_HTTP',
    defaultValue: false,
  );

  /// Validates that release builds use HTTPS unless explicitly opted in.
  static void validateForRelease() {
    if (kReleaseMode &&
        !allowCleartextHttp &&
        apiBaseUrl.startsWith('http://')) {
      throw StateError(
        'Insecure cleartext HTTP baseUrl ($apiBaseUrl) is not allowed in '
        'release builds. Pass --dart-define=API_BASE_URL=https://... or '
        '--dart-define=ALLOW_CLEARTEXT_HTTP=true.',
      );
    }
  }
}
