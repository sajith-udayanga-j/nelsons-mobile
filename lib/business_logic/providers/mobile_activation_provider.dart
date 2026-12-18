import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/repository/mobile_activation_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MobileActivationState {
  final String macAddress;
  final String phoneModel;
  final String name;
  final String mobileNumber;
  final bool isLoading;
  final String? error;

  MobileActivationState({
    this.macAddress = '',
    this.phoneModel = '',
    this.name = '',
    this.mobileNumber = '',
    this.isLoading = false,
    this.error,
  });

  MobileActivationState copyWith({
    String? macAddress,
    String? phoneModel,
    String? name,
    String? mobileNumber,
    bool? isLoading,
    String? error,
  }) {
    return MobileActivationState(
      macAddress: macAddress ?? this.macAddress,
      phoneModel: phoneModel ?? this.phoneModel,
      name: name ?? this.name,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class MobileActivationNotifier extends StateNotifier<MobileActivationState> {
  final MobileActivationRepository _repository = MobileActivationRepository();
  final Ref _ref;

  MobileActivationNotifier(this._ref) : super(MobileActivationState());

  Future<void> loadDeviceInfo() async {
    state = state.copyWith(isLoading: true);
    try {
      final macAddress = await _repository.generateUniqueDeviceId();
      final phoneModel = await _repository.getPhoneModel();
      state = state.copyWith(
        macAddress: macAddress,
        phoneModel: phoneModel,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<Map<String, dynamic>?> activateMobile({
    required String name,
    required String mobileNumber,
  }) async {
    state = state.copyWith(
      isLoading: true,
      error: null,
      name: name,
      mobileNumber: mobileNumber,
    );

    try {
      final prefs = await SharedPreferences.getInstance();
      final clusterCode =
          _ref.read(masterDataProvider).selectedCluster?.code ??
          prefs.getString('clusterCode') ??
          '';

      if (clusterCode.isEmpty) {
        throw Exception(
          'No cluster selected. Please restart the app and select a cluster.',
        );
      }

      final macAddress = await _repository.generateUniqueDeviceId();
      final phoneModel = await _repository.getPhoneModel();

      final apiResponse = await _repository.activateDevice(
        phoneModel: phoneModel,
        macAddress: macAddress,
        name: name,
        mobileNumber: mobileNumber,
        clusterCode: clusterCode,
      );

      state = state.copyWith(
        isLoading: false,
        macAddress: macAddress,
        phoneModel: phoneModel,
        error: null,
      );

      return apiResponse; // Return full API response to UI
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return null;
    }
  }
}

final mobileActivationProvider =
    StateNotifierProvider<MobileActivationNotifier, MobileActivationState>(
      (ref) => MobileActivationNotifier(ref),
    );
