import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';
import 'package:mobile_sales_app/business_logic/models/payment.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/services/number_generator_service.dart';
import 'package:mobile_sales_app/repository/payment_repository.dart';

final paymentProvider = StateNotifierProvider<PaymentNotifier, PaymentData>((
  ref,
) {
  return PaymentNotifier();
});

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  final db = ref.read(appDatabaseProvider);
  return PaymentRepository(db);
});

final numberGeneratorServiceProvider = Provider<NumberGeneratorService>((ref) {
  final db = ref.read(appDatabaseProvider);
  return NumberGeneratorService(db);
});

class PaymentNotifier extends StateNotifier<PaymentData> {
  PaymentNotifier()
    : super(PaymentData(cashAmount: 0, cheques: [], creditAmount: 0));

  void updateCash(double amount) {
    state = state.copyWith(cashAmount: amount);
  }

  // Add new cheque
  void addCheque(ChequeDetailsData cheque) {
    final updatedCheques = List<ChequeDetailsData>.from(state.cheques);
    updatedCheques.add(cheque);
    state = state.copyWith(cheques: updatedCheques);
  }

  void resetAllStates() {
    state = PaymentData(cashAmount: 0, cheques: [], creditAmount: 0);
  }

  // void updateCheque(
  //   double amount, {
  //   String? chequeNo,
  //   String? bank,
  //   String? bankCode,
  //   String? branchCode,
  //   String? accountNo,
  //   DateTime? chequeDate,
  // }) {
  //   state = state.copyWith(
  //     chequeAmount: amount,
  //     chequeNo: chequeNo ?? state.chequeNo,
  //     bank: bank ?? state.bank,
  //     bankCode: bankCode ?? state.bankCode,
  //     branchCode: branchCode ?? state.branchCode,
  //     accountNo: accountNo ?? state.accountNo,
  //     chequeDate: chequeDate ?? state.chequeDate,
  //   );
  // }

  // Update an existing cheque at a specific index
  void updateCheque(int index, ChequeDetailsData cheque) {
    if (index >= 0 && index < state.cheques.length) {
      final updatedCheques = List<ChequeDetailsData>.from(state.cheques);
      updatedCheques[index] = cheque;
      state = state.copyWith(cheques: updatedCheques);
    }
  }

  // Remove a cheque at a specific index
  void removeCheque(int index) {
    if (index >= 0 && index < state.cheques.length) {
      final updatedCheques = List<ChequeDetailsData>.from(state.cheques);
      updatedCheques.removeAt(index);
      state = state.copyWith(cheques: updatedCheques);
    }
  }

  // Clear all cheques
  void clearCheques() {
    state = state.copyWith(cheques: []);
  }

  void updateCredit(double amount) {
    state = state.copyWith(creditAmount: amount);
  }

  void setInvoiceAndSalesNumbers({
    required String invoiceNo,
    required String salesNo,
  }) {
    state = state.copyWith(invoiceNo: invoiceNo, salesNo: salesNo);
  }

  void reset() {
    state = PaymentData(cashAmount: 0, cheques: [], creditAmount: 0);
  }
}
