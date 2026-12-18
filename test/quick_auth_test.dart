import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/business_logic/providers/quick_auth_provider.dart';
import 'package:mobile_sales_app/core/services/quick_auth_service.dart';

class _InMemoryQuickAuthStorage implements QuickAuthStorage {
  QuickAuthCredentials? _creds;
  bool _bioEnabled = false;
  String? _pinHash;

  @override
  Future<void> saveCredentials(QuickAuthCredentials credentials) async {
    _creds = credentials;
  }

  @override
  Future<QuickAuthCredentials?> readCredentials() async => _creds;

  @override
  Future<void> clearCredentials() async => _creds = null;

  @override
  Future<void> setBiometricEnabled(bool enabled) async => _bioEnabled = enabled;

  @override
  Future<bool> isBiometricEnabled() async => _bioEnabled;

  @override
  Future<void> savePin(String pin) async {
    _pinHash = sha256.convert(utf8.encode('salt:$pin')).toString();
  }

  @override
  Future<bool> verifyPin(String pin) async {
    return _pinHash != null &&
        _pinHash == sha256.convert(utf8.encode('salt:$pin')).toString();
  }

  @override
  Future<bool> hasPin() async => _pinHash != null;

  @override
  Future<void> clearPin() async => _pinHash = null;
}

class _FakeBiometricService implements BiometricAuthService {
  bool supported = true;
  bool authResult = true;

  @override
  Future<bool> isSupported() async => supported;

  @override
  Future<bool> authenticate({required String reason}) async => authResult;
}

void main() {
  const sampleCreds = QuickAuthCredentials(
    username: 'rep1',
    password: 'secret',
    cluster: 'C1',
    branch: 'B1',
  );

  group('QuickAuthNotifier', () {
    test('enables biometric only after credentials exist and fingerprint verifies',
        () async {
      final storage = _InMemoryQuickAuthStorage();
      final bio = _FakeBiometricService();
      final notifier = QuickAuthNotifier(storage, bio);
      await notifier.refresh();

      // Cannot enable before saving credentials
      final noCredErr = await notifier.setBiometricEnabled(true);
      expect(noCredErr, isNotNull);
      expect(notifier.state.isBiometricEnabled, isFalse);

      // Save credentials, fail fingerprint
      await notifier.saveSessionCredentials(sampleCreds);
      bio.authResult = false;
      final cancelErr = await notifier.setBiometricEnabled(true);
      expect(cancelErr, isNotNull);
      expect(notifier.state.isBiometricEnabled, isFalse);

      // Succeed fingerprint
      bio.authResult = true;
      final okErr = await notifier.setBiometricEnabled(true);
      expect(okErr, isNull);
      expect(notifier.state.isBiometricEnabled, isTrue);
      expect(notifier.state.canQuickLogin, isTrue);

      final unlocked = await notifier.authenticateWithBiometric();
      expect(unlocked?.username, 'rep1');
      expect(unlocked?.cluster, 'C1');
    });

    test('sets, verifies, and disables 6-digit PIN', () async {
      final storage = _InMemoryQuickAuthStorage();
      final bio = _FakeBiometricService()..supported = false;
      final notifier = QuickAuthNotifier(storage, bio);
      await notifier.refresh();
      await notifier.saveSessionCredentials(sampleCreds);

      // Invalid PIN format rejected
      expect(await notifier.setPin('12345'), isNotNull);
      expect(await notifier.setPin('abcdef'), isNotNull);

      // Valid 6-digit PIN accepted
      expect(await notifier.setPin('123456'), isNull);
      expect(notifier.state.isPinEnabled, isTrue);

      // Wrong PIN returns null; right PIN returns credentials
      expect(await notifier.authenticateWithPin('654321'), isNull);
      final unlocked = await notifier.authenticateWithPin('123456');
      expect(unlocked?.username, 'rep1');

      // Disable PIN
      await notifier.disablePin();
      expect(notifier.state.isPinEnabled, isFalse);
      expect(await notifier.authenticateWithPin('123456'), isNull);
    });
  });
}
