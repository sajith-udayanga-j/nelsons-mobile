import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/repository/receipt_template_repository.dart';
import 'package:mobile_sales_app/business_logic/models/payment.dart';
import 'package:mobile_sales_app/core/services/receipt_template_service.dart';

class ReceiptTemplateState {
  final String? generatedReceipt;
  final bool isLoading;
  final String? error;

  ReceiptTemplateState({
    this.generatedReceipt,
    this.isLoading = false,
    this.error,
  });

  ReceiptTemplateState copyWith({
    String? generatedReceipt,
    bool? isLoading,
    String? error,
  }) {
    return ReceiptTemplateState(
      generatedReceipt: generatedReceipt ?? this.generatedReceipt,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class ReceiptTemplateNotifier extends StateNotifier<ReceiptTemplateState> {
  final ReceiptTemplateRepository _repository;

  ReceiptTemplateNotifier(this._repository) : super(ReceiptTemplateState());

  /// Generate sales receipt template
  Future<void> generateSalesReceipt({
    required String salesNo,
    required String invoiceNo,
    required String customerCode,
    required PaymentData payment,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final receipt = await _repository.generateSalesReceipt(
        salesNo: salesNo,
        invoiceNo: invoiceNo,
        customerCode: customerCode,
        payment: payment,
      );

      state = state.copyWith(generatedReceipt: receipt, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  /// Generate collection receipt template
  Future<void> generateCollectionReceipt({
    required int receiptNo,
    required String customerId,
    required PaymentData payment,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final receipt = await _repository.generateCollectionReceipt(
        receiptNo: receiptNo,
        customerId: customerId,
        payment: payment,
      );

      state = state.copyWith(generatedReceipt: receipt, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  void clearReceipt() {
    state = ReceiptTemplateState();
  }

  /// Simulate printing receipt to Bluetooth printer
  Future<bool> simulatePrintReceipt() async {
    if (state.generatedReceipt == null) {
      state = state.copyWith(error: 'No receipt generated to print');
      return false;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      if (kDebugMode) {
        debugPrint(
          'Simulating receipt print (${state.generatedReceipt!.length} chars)',
        );
      }

      // Simulate Bluetooth printing delay
      await Future.delayed(const Duration(seconds: 2));

      if (kDebugMode) {
        debugPrint('Print simulation completed');
      }
      return true;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Print simulation error: $e');
      }
      state = state.copyWith(
        error: 'Print failed: ${e.toString()}',
        isLoading: false,
      );
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  /// Print receipt summary in debug builds only.
  void printReceiptToTerminal() {
    if (!kDebugMode) return;
    final receipt = state.generatedReceipt;
    if (receipt == null) {
      debugPrint('No receipt generated to print');
      return;
    }
    debugPrint(
      'Receipt summary: ${receipt.length} chars, '
      '${receipt.split('\n').length} lines',
    );
  }
}

// Providers
final receiptTemplateServiceProvider = Provider<ReceiptTemplateService>((ref) {
  return ReceiptTemplateService();
});

final receiptTemplateRepositoryProvider = Provider<ReceiptTemplateRepository>((
  ref,
) {
  final database = ref.read(appDatabaseProvider);
  final service = ref.read(receiptTemplateServiceProvider);
  return ReceiptTemplateRepository(database, service);
});

final receiptTemplateProvider =
    StateNotifierProvider<ReceiptTemplateNotifier, ReceiptTemplateState>((ref) {
      final repository = ref.read(receiptTemplateRepositoryProvider);
      return ReceiptTemplateNotifier(repository);
    });
