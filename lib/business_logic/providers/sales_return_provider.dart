import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/repository/sales_return_repository.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final salesReturnRepositoryProvider = Provider<SalesReturnRepository>((ref) {
  final db = ref.read(appDatabaseProvider);
  return SalesReturnRepository(db);
});

class SalesReturnState {
  final String? customerCode;
  final String? customerName;
  final List<ReturnCartItem> items;
  final List<ReturnReasonTableData> returnReasons;
  final bool isLoading;
  final bool isLoadingReasons;
  final String? error;

  SalesReturnState({
    this.customerCode,
    this.customerName,
    this.items = const [],
    this.returnReasons = const [],
    this.isLoading = false,
    this.isLoadingReasons = false,
    this.error,
  });

  double get totalAmount => items.fold(0, (sum, item) => sum + (item.quantity * item.returnPrice));

  SalesReturnState copyWith({
    String? customerCode,
    String? customerName,
    List<ReturnCartItem>? items,
    List<ReturnReasonTableData>? returnReasons,
    bool? isLoading,
    bool? isLoadingReasons,
    String? error,
  }) {
    return SalesReturnState(
      customerCode: customerCode ?? this.customerCode,
      customerName: customerName ?? this.customerName,
      items: items ?? this.items,
      returnReasons: returnReasons ?? this.returnReasons,
      isLoading: isLoading ?? this.isLoading,
      isLoadingReasons: isLoadingReasons ?? this.isLoadingReasons,
      error: error ?? this.error,
    );
  }
}

class SalesReturnNotifier extends StateNotifier<SalesReturnState> {
  final SalesReturnRepository repository;

  SalesReturnNotifier(this.repository) : super(SalesReturnState());

  Future<void> loadReturnReasons({String? clusterCode}) async {
    try {
      // 1. Load locally first for immediate display
      final localReasons = await repository.getLocalReturnReasons();
      state = state.copyWith(returnReasons: localReasons);

      // 2. Resolve cluster code
      String resolvedCluster = clusterCode ?? '';
      if (resolvedCluster.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        resolvedCluster = prefs.getString('clusterCode') ?? '';
      }

      // 3. Fetch from API and sync to local DB if clusterCode is available
      if (resolvedCluster.isNotEmpty) {
        state = state.copyWith(isLoadingReasons: true);
        final syncedReasons = await repository.fetchAndSaveReturnReasons(
          clusterCode: resolvedCluster,
        );
        state = state.copyWith(
          returnReasons: syncedReasons,
          isLoadingReasons: false,
        );
      }
    } catch (e) {
      state = state.copyWith(isLoadingReasons: false);
    }
  }

  void setCustomer(String customerCode, String customerName) {
    state = state.copyWith(customerCode: customerCode, customerName: customerName);
  }

  void addItem(Item item, int quantity, {int? reasonId, String? reason}) {
    final existingIndex = state.items.indexWhere((i) => i.item.code == item.code);
    final updatedItems = List<ReturnCartItem>.from(state.items);

    final defaultReason = state.returnReasons.isNotEmpty ? state.returnReasons.first : null;
    final finalReasonId = reasonId ?? defaultReason?.id;
    final finalReasonDesc = reason ?? defaultReason?.description ?? 'Return';

    if (existingIndex >= 0) {
      updatedItems[existingIndex] = updatedItems[existingIndex].copyWith(
        quantity: updatedItems[existingIndex].quantity + quantity,
        reasonId: finalReasonId,
        reason: finalReasonDesc,
      );
    } else {
      updatedItems.add(ReturnCartItem(
        item: item,
        quantity: quantity,
        reasonId: finalReasonId,
        reason: finalReasonDesc,
        returnPrice: item.maxPrice,
      ));
    }

    state = state.copyWith(items: updatedItems);
  }

  void updateQuantity(String itemCode, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(itemCode);
      return;
    }

    final updatedItems = state.items.map((cartItem) {
      if (cartItem.item.code == itemCode) {
        return cartItem.copyWith(quantity: newQuantity);
      }
      return cartItem;
    }).toList();

    state = state.copyWith(items: updatedItems);
  }

  void updateReason(String itemCode, {required int reasonId, required String reason}) {
    final updatedItems = state.items.map((cartItem) {
      if (cartItem.item.code == itemCode) {
        return cartItem.copyWith(reasonId: reasonId, reason: reason);
      }
      return cartItem;
    }).toList();

    state = state.copyWith(items: updatedItems);
  }

  void removeItem(String itemCode) {
    final updatedItems = state.items.where((i) => i.item.code != itemCode).toList();
    state = state.copyWith(items: updatedItems);
  }

  void clearCart() {
    state = state.copyWith(items: []);
  }

  void reset() {
    state = SalesReturnState(returnReasons: state.returnReasons);
  }

  Future<bool> saveReturn(String operatorCode) async {
    if (state.customerCode == null || state.items.isEmpty) return false;

    try {
      state = state.copyWith(isLoading: true, error: null);
      
      await repository.saveReturn(
        customerCode: state.customerCode!,
        items: state.items,
        totalAmount: state.totalAmount,
        operatorCode: operatorCode,
      );

      // Keep loaded reasons after saving return
      state = SalesReturnState(returnReasons: state.returnReasons);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }
}

final salesReturnProvider = StateNotifierProvider<SalesReturnNotifier, SalesReturnState>((ref) {
  final repository = ref.read(salesReturnRepositoryProvider);
  return SalesReturnNotifier(repository);
});
