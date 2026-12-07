import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/bank_data.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';

final bankProvider = StateNotifierProvider<BankNotifier, BankState>((ref) {
  final db = ref.read(appDatabaseProvider);
  return BankNotifier(db);
});

class BankState {
  final List<Bankdata> banks;
  final bool isLoading;
  final String? error;

  const BankState({this.banks = const [], this.isLoading = false, this.error});

  BankState copyWith({List<Bankdata>? banks, bool? isLoading, String? error}) {
    return BankState(
      banks: banks ?? this.banks,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class BankNotifier extends StateNotifier<BankState> {
  final AppDatabase db;

  BankNotifier(this.db) : super(const BankState()) {
    loadBanks();
  }

  Future<void> loadBanks() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final bankDetails = await db.select(db.bankDetails).get();

      // Convert BankDetail objects to Bankdata objects
      final banks = bankDetails
          .map(
            (bankDetail) => Bankdata(
              code: bankDetail.code,
              name: bankDetail.name,
              branchCode: bankDetail.branchCode ?? '', 
              branchName: bankDetail.branchName ?? '', 
            ),
          )
          .toList();

      state = state.copyWith(banks: banks, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Bankdata? getBankByCode(String code) {
    try {
      return state.banks.firstWhere((bank) => bank.code == code);
    } catch (e) {
      return null;
    }
  }

  List<Bankdata> getBranchesByBankCode(String bankCode) {
    return state.banks.where((bank) => bank.code == bankCode).toList();
  }
}
