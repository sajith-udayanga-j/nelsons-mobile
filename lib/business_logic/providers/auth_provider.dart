import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/services/token_storage.dart';
import 'package:mobile_sales_app/repository/auth_repository.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return SecureTokenStorage();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repo = ref.read(authRepositoryProvider);
  final database = ref.read(appDatabaseProvider);
  final tokenStorage = ref.read(tokenStorageProvider);
  return AuthNotifier(
    repo: repo,
    database: database,
    tokenStorage: tokenStorage,
  );
});

class AuthState {
  final bool isAuthenticated;
  final bool isInitializing; // For app startup only
  final bool isLoggingIn; // For login process only
  final String? error;
  final bool justFailed;

  AuthState({
    this.isAuthenticated = false,
    this.isInitializing = true, // Changed from isLoading
    this.isLoggingIn = false, // New field
    this.error,
    this.justFailed = false,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    bool? isInitializing,
    bool? isLoggingIn,
    String? error,
    bool? justFailed,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isInitializing: isInitializing ?? this.isInitializing,
      isLoggingIn: isLoggingIn ?? this.isLoggingIn,
      error: error,
      justFailed: justFailed ?? this.justFailed,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repo;
  final AppDatabase _database;
  final TokenStorage _tokenStorage;
  final Logger _logger = Logger();
  AuthNotifier({
    required AuthRepository repo,
    required AppDatabase database,
    TokenStorage? tokenStorage,
  }) : _repo = repo,
       _database = database,
       _tokenStorage = tokenStorage ?? SecureTokenStorage(),
       super(AuthState(isInitializing: true)) {
    _initAuthState();
  }

  Future<void> login(
    String macAddress,
    String username,
    String password, {
    required String clusterCode,
    String? clusterName,
    required String branchCode,
    String? branchName,
    String? branchTelephone,
  }) async {
    // Only set isLoggingIn, NOT isInitializing
    state = state.copyWith(isLoggingIn: true, error: null, justFailed: false);

    try {
      final result = await _repo.login(
        maccAddress: macAddress,
        username: username,
        password: password,
        cluster: clusterCode,
        branch: branchCode,
      );

      final status = result['status'];
      final message = result['message']?.toString() ?? 'Unknown error';

      if (status == 200) {
        final data = result['data'];
        final rawUser = data is Map ? data['user'] : null;
        final rawDevice = data is Map ? data['device'] : null;
        final user =
            rawUser is Map
                ? Map<String, dynamic>.from(rawUser)
                : <String, dynamic>{};
        final device =
            rawDevice is Map
                ? Map<String, dynamic>.from(rawDevice)
                : <String, dynamic>{};
        final resolvedMacAddress = _stringValue(
          device['mac_address'],
          macAddress,
        );
        final token =
            (data is Map ? data['token'] : null) ?? result['token'];
        if (token is String && token.isNotEmpty) {
          await _tokenStorage.saveToken(token);
        }

        final prefs = await SharedPreferences.getInstance();

        await _database.saveUserLogin(
          username: username,
          macAddress: resolvedMacAddress,
          userDetails: user,
          userId: int.tryParse(user['id']?.toString() ?? ''),
          clusterCode: clusterCode,
          branchCode: branchCode,
        );

        await prefs.setBool('isAuthenticated', true);
        await prefs.setString('username', username);
        await prefs.setString('macAddress', resolvedMacAddress);
        await prefs.setString(
          'clusterCode',
          _stringValue(user['cl'], clusterCode),
        );
        await prefs.setString(
          'branchCode',
          _stringValue(user['bc'], branchCode),
        );
        await prefs.setString(
          'loginName',
          _stringValue(user['loginName'], username),
        );
        await prefs.setString(
          'discription',
          _stringValue(user['discription'], ''),
        );
        await prefs.setString('sales_rep', _stringValue(user['sales_rep'], ''));

        state = state.copyWith(
          isAuthenticated: true,
          isLoggingIn: false,
          justFailed: false,
        );
      } else {
        state = state.copyWith(
          isAuthenticated: false,
          isLoggingIn: false,
          error: message,
          justFailed: true,
        );
      }
    } catch (e, stackTrace) {
      _logger.e('Login failed', error: e, stackTrace: stackTrace);
      state = state.copyWith(
        isAuthenticated: false,
        isLoggingIn: false,
        error: e.toString(),
        justFailed: true,
      );
      rethrow;
    }
  }

  String _stringValue(dynamic value, String fallback) {
    if (value == null) return fallback;
    final text = value.toString();
    return text.isEmpty ? fallback : text;
  }

  // Future<void> logout() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.clear();
  //   state = state.copyWith(
  //     isAuthenticated: false,
  //     isInitializing: false,
  //     isLoggingIn: false,
  //   );
  // }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? '';

    // Clear database
    if (username.isNotEmpty) {
      try {
        await _database.clearUserLogin(username);
      } catch (e) {
        _logger.e('Error clearing user login from database', error: e);
      }
    }

    // Clear secure token & session keys only (preserve device-level settings
    // such as onboarding_completed, clusterCode, theme_mode, and printer config).
    await _tokenStorage.clearToken();
    const sessionKeys = [
      'isAuthenticated',
      'username',
      'macAddress',
      'branchCode',
      'loginName',
      'discription',
      'sales_rep',
    ];
    for (final key in sessionKeys) {
      await prefs.remove(key);
    }

    state = state.copyWith(
      isAuthenticated: false,
      isInitializing: false,
      isLoggingIn: false,
      justFailed: false,
    );
  }

  Future<void> checkAuthState() async {
    final prefs = await SharedPreferences.getInstance();
    final isAuthFlag = prefs.getBool('isAuthenticated') ?? false;
    final username = prefs.getString('username') ?? '';
    bool isAuth = false;
    if (isAuthFlag && username.isNotEmpty) {
      final userRecord = await _database.getUserLogin(username);
      isAuth = userRecord != null;
    }
    state = state.copyWith(isAuthenticated: isAuth, isInitializing: false);
  }

  Future<void> _initAuthState() async {
    state = state.copyWith(isInitializing: true);
    await checkAuthState();
  }
}
