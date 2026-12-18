import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/payment.dart';
import 'package:mobile_sales_app/business_logic/models/receipt_template_models.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/printer_provider.dart';
import 'package:mobile_sales_app/core/services/receipt_template_service.dart';
import 'package:mobile_sales_app/repository/receipt_template_repository.dart';

class ReceiptTemplateState {
  final ReceiptData? receiptData;
  final String? generatedReceipt;
  final bool isLoading;
  final bool hasPrintedCustomerCopy;
  final String? error;

  const ReceiptTemplateState({
    this.receiptData,
    this.generatedReceipt,
    this.isLoading = false,
    this.hasPrintedCustomerCopy = false,
    this.error,
  });

  ReceiptTemplateState copyWith({
    ReceiptData? receiptData,
    String? generatedReceipt,
    bool? isLoading,
    bool? hasPrintedCustomerCopy,
    String? error,
    bool clearError = false,
  }) {
    return ReceiptTemplateState(
      receiptData: receiptData ?? this.receiptData,
      generatedReceipt: generatedReceipt ?? this.generatedReceipt,
      isLoading: isLoading ?? this.isLoading,
      hasPrintedCustomerCopy:
          hasPrintedCustomerCopy ?? this.hasPrintedCustomerCopy,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class ReceiptTemplateNotifier extends StateNotifier<ReceiptTemplateState> {
  final ReceiptTemplateRepository _repository;
  final Ref _ref;

  ReceiptTemplateNotifier(this._repository, this._ref)
    : super(const ReceiptTemplateState());

  /// Generate sales receipt data + monospace preview
  Future<void> generateSalesReceipt({
    required String salesNo,
    required String invoiceNo,
    required String customerCode,
    required PaymentData payment,
  }) async {
    state = state.copyWith(
      isLoading: true,
      hasPrintedCustomerCopy: false,
      clearError: true,
    );

    try {
      final printerConfig = _ref.read(printerProvider).config;
      final result = await _repository.generateSalesReceipt(
        salesNo: salesNo,
        invoiceNo: invoiceNo,
        customerCode: customerCode,
        payment: payment,
        printerConfig: printerConfig,
      );

      state = state.copyWith(
        receiptData: result.data,
        generatedReceipt: result.preview,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  /// Generate sales order slip data + monospace preview
  Future<bool> generateSalesOrderReceipt({
    required String salesNo,
    required String customerCode,
  }) async {
    state = state.copyWith(
      isLoading: true,
      hasPrintedCustomerCopy: false,
      clearError: true,
    );

    try {
      final printerConfig = _ref.read(printerProvider).config;
      final result = await _repository.generateSalesOrderReceipt(
        salesNo: salesNo,
        customerCode: customerCode,
        printerConfig: printerConfig,
      );

      state = state.copyWith(
        receiptData: result.data,
        generatedReceipt: result.preview,
        isLoading: false,
      );
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
      return false;
    }
  }

  /// Generate collection receipt data + monospace preview
  Future<void> generateCollectionReceipt({
    required int receiptNo,
    required String customerId,
    required PaymentData payment,
  }) async {
    state = state.copyWith(
      isLoading: true,
      hasPrintedCustomerCopy: false,
      clearError: true,
    );

    try {
      final printerConfig = _ref.read(printerProvider).config;
      final result = await _repository.generateCollectionReceipt(
        receiptNo: receiptNo,
        customerId: customerId,
        payment: payment,
        printerConfig: printerConfig,
      );

      state = state.copyWith(
        receiptData: result.data,
        generatedReceipt: result.preview,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  /// Load a saved historical collection receipt for reprinting (marked Duplicate).
  Future<bool> loadCollectionReceiptForReprint({
    required int receiptNo,
    String? fallbackCustomerName,
    String? fallbackCustomerAddress,
    String? fallbackCustomerPhone,
  }) async {
    state = state.copyWith(
      isLoading: true,
      hasPrintedCustomerCopy: false,
      clearError: true,
    );

    try {
      final printerConfig = _ref.read(printerProvider).config;
      final result = await _repository.loadCollectionReceiptForReprint(
        receiptNo: receiptNo,
        fallbackCustomerName: fallbackCustomerName,
        fallbackCustomerAddress: fallbackCustomerAddress,
        fallbackCustomerPhone: fallbackCustomerPhone,
        printerConfig: printerConfig,
      );

      state = state.copyWith(
        receiptData: result.data,
        generatedReceipt: result.preview,
        isLoading: false,
      );
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
      return false;
    }
  }

  void clearReceipt() {
    state = const ReceiptTemplateState();
  }

  /// Sends the generated receipt to the saved Bluetooth thermal printer via ESC/POS.
  Future<bool> printCurrentReceipt({bool isDuplicate = false}) async {
    final data = state.receiptData;
    if (data == null) {
      state = state.copyWith(error: 'No receipt generated to print.');
      return false;
    }

    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final success = await _ref
          .read(printerProvider.notifier)
          .printReceipt(data, isDuplicate: isDuplicate);

      if (success) {
        state = state.copyWith(
          isLoading: false,
          hasPrintedCustomerCopy:
              state.hasPrintedCustomerCopy || !isDuplicate,
        );
        return true;
      }

      final printerError =
          _ref.read(printerProvider).error ?? 'Failed to print receipt.';
      state = state.copyWith(isLoading: false, error: printerError);
      return false;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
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
      return ReceiptTemplateNotifier(repository, ref);
    });
