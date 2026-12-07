import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/user.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/repository/mobile_activation_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserDataNotifier extends StateNotifier<AsyncValue<UserData?>> {
  final AppDatabase _database;
  final MobileActivationRepository _mobileActivationRepository = MobileActivationRepository();

  UserDataNotifier(this._database) : super(const AsyncValue.loading()) {
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final username = prefs.getString('username') ?? '';

      if (username.isEmpty) {
        state = const AsyncValue.data(null);
        return;
      }

      final userLogin = await _database.getCurrentUserLogin(username);

      if (userLogin == null) {
        state = const AsyncValue.data(null);
        return;
      }

      // Get MAC address using the same logic as mobile activation
      final macAddress = await _mobileActivationRepository.generateUniqueDeviceId();

      final userData = UserData(
        userName: userLogin.username,
        code: userLogin.code,
        cluster: userLogin.cluster ?? 'Unknown Cluster',
        branch: userLogin.branch ?? 'Unknown Branch',
        macAddress: macAddress, // Use MAC address instead of deviceId
      );

      state = AsyncValue.data(userData);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    await _loadUserData();
  }

  void clear() {
    state = const AsyncValue.data(null);
  }
}

final userDataProvider = StateNotifierProvider<UserDataNotifier, AsyncValue<UserData?>>((ref) {
  final database = ref.watch(appDatabaseProvider);
  return UserDataNotifier(database);
});

// For profile screen compatibility
final userProfileDataProvider = Provider<UserProfileData?>((ref) {
  final userDataAsync = ref.watch(userDataProvider);
  
  return userDataAsync.when(
    data: (userData) => userData != null 
        ? UserProfileData(
            macAddress: userData.macAddress ?? 'Not Available',
            username: userData.userName,
          )
        : null,
    loading: () => null,
    error: (_, _) => null,
  );
});

// Profile screen data class
class UserProfileData {
  final String macAddress;
  final String username;

  UserProfileData({
    required this.macAddress,
    required this.username,
  });
}
