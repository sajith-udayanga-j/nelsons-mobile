import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/core/services/quick_auth_service.dart';

class QuickAuthState {
  final bool isInitialized;
  final bool isBiometricSupported;
  final bool isBiometricEnabled;
  final bool isPinEnabled;
  final bool hasSavedCredentials;
  final String? savedUsername;
  final String? savedCluster;
  final String? savedBranch;

  const QuickAuthState({
    this.isInitialized = false,
    this.isBiometricSupported = false,
    this.isBiometricEnabled = false,
    this.isPinEnabled = false,
    this.hasSavedCredentials = false,
    this.savedUsername,
    this.savedCluster,
    this.savedBranch,
  });

  bool get canQuickLogin =>
      hasSavedCredentials && (isBiometricEnabled || isPinEnabled);

  QuickAuthState copyWith({
    bool? isInitialized,
    bool? isBiometricSupported,
    bool? isBiometricEnabled,
    bool? isPinEnabled,
    bool? hasSavedCredentials,
    String? savedUsername,
    String? savedCluster,
    String? savedBranch,
  }) {
    return QuickAuthState(
      isInitialized: isInitialized ?? this.isInitialized,
      isBiometricSupported: isBiometricSupported ?? this.isBiometricSupported,
      isBiometricEnabled: isBiometricEnabled ?? this.isBiometricEnabled,
      isPinEnabled: isPinEnabled ?? this.isPinEnabled,
      hasSavedCredentials: hasSavedCredentials ?? this.hasSavedCredentials,
      savedUsername: savedUsername ?? this.savedUsername,
      savedCluster: savedCluster ?? this.savedCluster,
      savedBranch: savedBranch ?? this.savedBranch,
    );
  }
}

class QuickAuthNotifier extends StateNotifier<QuickAuthState> {
  final QuickAuthStorage _storage;
  final BiometricAuthService _biometric;

  QuickAuthNotifier(this._storage, this._biometric)
      : super(const QuickAuthState()) {
    refresh();
  }

  Future<void> refresh() async {
    final supported = await _biometric.isSupported();
    final bioEnabled = await _storage.isBiometricEnabled();
    final pinEnabled = await _storage.hasPin();
    final creds = await _storage.readCredentials();

    state = state.copyWith(
      isInitialized: true,
      isBiometricSupported: supported,
      isBiometricEnabled: bioEnabled && supported,
      isPinEnabled: pinEnabled,
      hasSavedCredentials: creds != null,
      savedUsername: creds?.username,
      savedCluster: creds?.cluster,
      savedBranch: creds?.branch,
    );
  }

  Future<void> saveSessionCredentials(QuickAuthCredentials credentials) async {
    if (!credentials.isValid) return;
    await _storage.saveCredentials(credentials);
    state = state.copyWith(
      hasSavedCredentials: true,
      savedUsername: credentials.username,
      savedCluster: credentials.cluster,
      savedBranch: credentials.branch,
    );
  }

  Future<String?> setBiometricEnabled(bool enable) async {
    if (enable) {
      if (!state.isBiometricSupported) {
        return 'Biometric authentication is not available on this device.';
      }
      if (!state.hasSavedCredentials) {
        return 'Please sign in with your password first.';
      }
      final verified = await _biometric.authenticate(
        reason: 'Verify your fingerprint to enable biometric login',
      );
      if (!verified) {
        return 'Fingerprint verification was cancelled or failed.';
      }
    }
    await _storage.setBiometricEnabled(enable);
    state = state.copyWith(isBiometricEnabled: enable);
    return null;
  }

  Future<String?> setPin(String pin) async {
    if (!RegExp(r'^\d{6}$').hasMatch(pin)) {
      return 'PIN must be exactly 6 digits.';
    }
    if (!state.hasSavedCredentials) {
      return 'Please sign in with your password first.';
    }
    await _storage.savePin(pin);
    state = state.copyWith(isPinEnabled: true);
    return null;
  }

  Future<void> disablePin() async {
    await _storage.clearPin();
    state = state.copyWith(isPinEnabled: false);
  }

  Future<QuickAuthCredentials?> authenticateWithBiometric() async {
    if (!state.isBiometricEnabled || !state.hasSavedCredentials) return null;
    final ok = await _biometric.authenticate(
      reason: 'Unlock to sign in to Nelsons Sales',
    );
    if (!ok) return null;
    return _storage.readCredentials();
  }

  Future<QuickAuthCredentials?> authenticateWithPin(String pin) async {
    if (!state.isPinEnabled || !state.hasSavedCredentials) return null;
    final ok = await _storage.verifyPin(pin);
    if (!ok) return null;
    return _storage.readCredentials();
  }
}

final quickAuthStorageProvider = Provider<QuickAuthStorage>(
  (ref) => SecureQuickAuthStorage(),
);

final biometricAuthServiceProvider = Provider<BiometricAuthService>(
  (ref) => LocalAuthBiometricService(),
);

final quickAuthProvider =
    StateNotifierProvider<QuickAuthNotifier, QuickAuthState>((ref) {
  return QuickAuthNotifier(
    ref.read(quickAuthStorageProvider),
    ref.read(biometricAuthServiceProvider),
  );
});
