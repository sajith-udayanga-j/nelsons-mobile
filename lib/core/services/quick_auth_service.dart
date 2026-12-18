import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';

class QuickAuthCredentials {
  final String username;
  final String password;
  final String cluster;
  final String branch;

  const QuickAuthCredentials({
    required this.username,
    required this.password,
    required this.cluster,
    required this.branch,
  });

  Map<String, dynamic> toJson() => {
        'username': username,
        'password': password,
        'cluster': cluster,
        'branch': branch,
      };

  factory QuickAuthCredentials.fromJson(Map<String, dynamic> json) {
    return QuickAuthCredentials(
      username: json['username']?.toString() ?? '',
      password: json['password']?.toString() ?? '',
      cluster: json['cluster']?.toString() ?? '',
      branch: json['branch']?.toString() ?? '',
    );
  }

  bool get isValid =>
      username.isNotEmpty &&
      password.isNotEmpty &&
      cluster.isNotEmpty &&
      branch.isNotEmpty;
}

/// Abstraction for persisting quick-login credentials, biometric flag, and salted PIN hash.
abstract class QuickAuthStorage {
  Future<void> saveCredentials(QuickAuthCredentials credentials);
  Future<QuickAuthCredentials?> readCredentials();
  Future<void> clearCredentials();

  Future<void> setBiometricEnabled(bool enabled);
  Future<bool> isBiometricEnabled();

  Future<void> savePin(String pin);
  Future<bool> verifyPin(String pin);
  Future<bool> hasPin();
  Future<void> clearPin();
}

/// Abstraction for device biometric hardware checks and authentication prompts.
abstract class BiometricAuthService {
  Future<bool> isSupported();
  Future<bool> authenticate({required String reason});
}

class SecureQuickAuthStorage implements QuickAuthStorage {
  static const _credentialsKey = 'quick_auth_credentials_v1';
  static const _biometricKey = 'quick_auth_biometric_enabled_v1';
  static const _pinHashKey = 'quick_auth_pin_hash_v1';
  static const _pinSaltKey = 'quick_auth_pin_salt_v1';

  final FlutterSecureStorage _storage;

  SecureQuickAuthStorage({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  @override
  Future<void> saveCredentials(QuickAuthCredentials credentials) async {
    await _storage.write(
      key: _credentialsKey,
      value: jsonEncode(credentials.toJson()),
    );
  }

  @override
  Future<QuickAuthCredentials?> readCredentials() async {
    final raw = await _storage.read(key: _credentialsKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final creds = QuickAuthCredentials.fromJson(decoded);
      return creds.isValid ? creds : null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> clearCredentials() async {
    await _storage.delete(key: _credentialsKey);
  }

  @override
  Future<void> setBiometricEnabled(bool enabled) async {
    await _storage.write(
      key: _biometricKey,
      value: enabled ? 'true' : 'false',
    );
  }

  @override
  Future<bool> isBiometricEnabled() async {
    return (await _storage.read(key: _biometricKey)) == 'true';
  }

  @override
  Future<void> savePin(String pin) async {
    final salt = _generateSalt();
    final hash = _hashPin(pin, salt);
    await _storage.write(key: _pinSaltKey, value: salt);
    await _storage.write(key: _pinHashKey, value: hash);
  }

  @override
  Future<bool> verifyPin(String pin) async {
    final salt = await _storage.read(key: _pinSaltKey);
    final expectedHash = await _storage.read(key: _pinHashKey);
    if (salt == null || expectedHash == null) return false;
    return _hashPin(pin, salt) == expectedHash;
  }

  @override
  Future<bool> hasPin() async {
    final hash = await _storage.read(key: _pinHashKey);
    return hash != null && hash.isNotEmpty;
  }

  @override
  Future<void> clearPin() async {
    await _storage.delete(key: _pinHashKey);
    await _storage.delete(key: _pinSaltKey);
  }

  String _generateSalt() {
    final rng = Random.secure();
    final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
    return base64UrlEncode(bytes);
  }

  String _hashPin(String pin, String salt) {
    final bytes = utf8.encode('$salt:$pin');
    return sha256.convert(bytes).toString();
  }
}

class LocalAuthBiometricService implements BiometricAuthService {
  final LocalAuthentication _localAuth;

  LocalAuthBiometricService({LocalAuthentication? localAuth})
      : _localAuth = localAuth ?? LocalAuthentication();

  @override
  Future<bool> isSupported() async {
    try {
      final canCheck = await _localAuth.canCheckBiometrics;
      final isDeviceSupported = await _localAuth.isDeviceSupported();
      if (!canCheck || !isDeviceSupported) return false;
      final available = await _localAuth.getAvailableBiometrics();
      return available.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> authenticate({required String reason}) async {
    try {
      return await _localAuth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } catch (_) {
      return false;
    }
  }
}
