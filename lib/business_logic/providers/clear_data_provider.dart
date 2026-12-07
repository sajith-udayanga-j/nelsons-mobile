import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/repository/clear_data_repository.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';

class ClearDataState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;

  ClearDataState({this.isLoading = false, this.error, this.isSuccess = false});

  ClearDataState copyWith({bool? isLoading, String? error, bool? isSuccess}) {
    return ClearDataState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

class ClearDataNotifier extends StateNotifier<ClearDataState> {
  final ClearDataRepository repository;
  ClearDataNotifier(this.repository) : super(ClearDataState());

  Future<bool> clearAll(String password) async {
    if (password != "smtk") {
      state = state.copyWith(error: "Incorrect password", isLoading: false);
      return false;
    }
    state = state.copyWith(isLoading: true, error: null, isSuccess: false);
    try {
      await repository.clearAllData();
      state = state.copyWith(isLoading: false, isSuccess: true);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: "Failed to clear data");
      return false;
    }
  }

  void reset() {
    state = ClearDataState();
  }
}

final clearDataRepositoryProvider = Provider<ClearDataRepository>((ref) {
  final db = ref.read(appDatabaseProvider);
  return ClearDataRepository(db);
});

final clearDataProvider = StateNotifierProvider<ClearDataNotifier, ClearDataState>((ref) {
  final repo = ref.read(clearDataRepositoryProvider);
  return ClearDataNotifier(repo);
});