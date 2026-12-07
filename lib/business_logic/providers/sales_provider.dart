import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/cart_item.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/repository/sales_repository.dart';

final salesRepositoryProvider = Provider<SalesRepository>((ref) {
  final db = ref.read(appDatabaseProvider); // Pass the database instance
  return SalesRepository(db);
});

final salesProvider = StateNotifierProvider<SalesNotifier, SalesState>((ref) {
  final repository = ref.read(salesRepositoryProvider);
  return SalesNotifier(repository);
});

class SalesState {
  final List<SalesCartItem> cartItems;
  final double overallDiscount;
  final String discountType;
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const SalesState({
    this.cartItems = const [],
    this.overallDiscount = 0.0,
    this.discountType = 'None',
    this.isLoading = false,
    this.error,
    this.successMessage,
  });

  SalesState copyWith({
    List<SalesCartItem>? cartItems,
    double? overallDiscount,
    String? discountType,
    bool? isLoading,
    String? error,
    String? successMessage,
  }) {
    return SalesState(
      cartItems: cartItems ?? this.cartItems,
      overallDiscount: overallDiscount ?? this.overallDiscount,
      discountType: discountType ?? this.discountType,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      successMessage: successMessage,
    );
  }

  // Computed properties
  double get grossAmount =>
      cartItems.fold(0.0, (sum, item) => sum + item.totalAmount);
  double get totalAmount =>
      cartItems.fold(0.0, (sum, item) => sum + item.netAmount);
  double get totalReturnAmount =>
      cartItems.fold(0.0, (sum, item) => sum + item.returnAmount);
  double get finalAmount =>
      (totalAmount - overallDiscount).clamp(0, double.infinity);
  int get totalQuantity =>
      cartItems.fold<int>(0, (sum, item) => sum + item.quantity);
  int get totalFreeQuantity =>
      cartItems.fold<int>(0, (sum, item) => sum + item.freeQty);
  int get itemCount => cartItems.length;
  bool get hasItems => cartItems.isNotEmpty;

  // NEW: Check if invoice would be negative
  bool get wouldBeNegative => finalAmount < 0;

  // NEW: Check if there are any returns without sales
  bool get hasReturnOnlyItems =>
      cartItems.any((item) => item.quantity == 0 && item.returnQuantity > 0);
}

class SalesNotifier extends StateNotifier<SalesState> {
  final SalesRepository _repository;
  String? _currentCustomerId;

  SalesNotifier(this._repository) : super(const SalesState());

  /// Initialize cart data for a customer (auto-restore if exists)
  Future<void> initializeForCustomer(String customerId) async {
    _currentCustomerId = customerId;
    await _loadSavedCartData();
  }

  /// Load saved cart data from storage
  Future<void> _loadSavedCartData() async {
    if (_currentCustomerId == null) return;
    
    try {
      final savedData = await _repository.loadCartData();
      if (savedData == null) return;
      
      // Only restore if it's for the same customer
      if (savedData['customerId'] != _currentCustomerId) {
        await _repository.clearCartData();
        return;
      }
      
      // Convert saved data back to cart items
      final cartItemsData = savedData['cartItems'] as List<dynamic>;
      final cartItems = await _repository.convertToCartItems(cartItemsData);
      
      // Restore state
      state = state.copyWith(
        cartItems: cartItems,
        overallDiscount: savedData['overallDiscount']?.toDouble() ?? 0.0,
        discountType: savedData['discountType'] ?? 'None',
        successMessage: cartItems.isNotEmpty 
            ? 'Cart restored with ${cartItems.length} item${cartItems.length == 1 ? '' : 's'}'
            : null,
      );
    } catch (e) {
      // Surface load error without destroying persisted cart data on transient failures.
      state = state.copyWith(error: 'Failed to restore saved cart: $e');
    }
  }

  /// Save cart data to storage
  Future<void> _saveCartData() async {
    if (_currentCustomerId == null || state.cartItems.isEmpty) return;
    
    await _repository.saveCartData(
      state.cartItems,
      state.overallDiscount,
      state.discountType,
      _currentCustomerId!,
    );
  }

  Future<void> addItemToCart(Item item) async {
    final updatedCart = await _repository.addItemToCart(state.cartItems, item);
    state = state.copyWith(
      cartItems: updatedCart,
      successMessage: '${item.name} added to cart',
      error: null,
    );
    
    // Auto-save cart data
    await _saveCartData();
  }

  /// Remove item from cart
  void removeItemFromCart(int indexNo) {
    final updatedCart = _repository.removeItemFromCart(
      state.cartItems,
      indexNo,
    );
    state = state.copyWith(
      cartItems: updatedCart,
      error: null,
      // Reset discount if cart becomes empty
      overallDiscount: updatedCart.isEmpty ? 0.0 : state.overallDiscount,
    );
    
    // Auto-save cart data
    _saveCartData();
  }

  Future<void> updateItemQuantity(int indexNo, int newQuantity) async {
    if (newQuantity < 0) {
      // Changed from <= 0 to < 0 to allow zero quantity
      removeItemFromCart(indexNo);
      return;
    }
    final updatedCart = await _repository.updateCartItemQuantity(
      state.cartItems,
      indexNo,
      newQuantity,
    );
    state = state.copyWith(cartItems: updatedCart, error: null);
    
    // Auto-save cart data
    await _saveCartData();
  }

  /// Update item return quantity with reason
  // void updateItemReturnQuantity(int itemIndexNo, int returnQty, {String? returnReason}) {
  //   final cartItems = List<SalesCartItem>.from(state.cartItems);
  //   final index = cartItems.indexWhere((item) => item.item.indexNo == itemIndexNo);

  //   if (index != -1) {
  //     cartItems[index] = cartItems[index].copyWith(
  //       returnQuantity: returnQty,
  //       returnReason: returnReason,
  //     );

  //     state = state.copyWith(
  //       cartItems: cartItems,
  //       error: null,
  //     );
  //   }
  // }

  // NEW: Enhanced return quantity update with validation
  bool updateItemReturnQuantity(
    int itemIndexNo,
    int returnQty, {
    String? returnReason,
  }) {
    final cartItems = List<SalesCartItem>.from(state.cartItems);
    final index = cartItems.indexWhere(
      (item) => item.item.indexNo == itemIndexNo,
    );

    if (index == -1) {
      state = state.copyWith(error: 'Item not found in cart');
      return false;
    }

    final currentItem = cartItems[index];

    // NEW: Validate return quantity doesn't exceed sale quantity
    if (returnQty > currentItem.quantity) {
      state = state.copyWith(
        error:
            'Return quantity (${returnQty}) cannot exceed sale quantity (${currentItem.quantity})',
      );
      return false;
    }

    if (returnQty < 0) {
      state = state.copyWith(error: 'Return quantity cannot be negative');
      return false;
    }

    cartItems[index] = cartItems[index].copyWith(
      returnQuantity: returnQty,
      returnReason: returnReason,
    );

    state = state.copyWith(cartItems: cartItems, error: null);
    
    // Auto-save cart data
    _saveCartData();
    return true;
  }

  // NEW: Get maximum returnable quantity for an item
  int getMaxReturnableQty(int itemIndexNo) {
    final cartItem = state.cartItems
        .where((item) => item.item.indexNo == itemIndexNo)
        .firstOrNull;
    
    if (cartItem == null) return 0;
    return cartItem.quantity - cartItem.returnQuantity;
  }

  // NEW: Check if return can be added
  bool canAddReturn(int itemIndexNo, int additionalReturnQty) {
    final cartItem = state.cartItems
        .where((item) => item.item.indexNo == itemIndexNo)
        .firstOrNull;
    
    if (cartItem == null) return false;
    
    final totalReturnQty = cartItem.returnQuantity + additionalReturnQty;
    return totalReturnQty <= cartItem.quantity;
  }

  /// Update overall discount with type
  void updateOverallDiscount(double newDiscount, {String? discountType}) {
    // Only allow discount if cart has items
    if (state.cartItems.isEmpty) {
      state = state.copyWith(overallDiscount: 0.0, discountType: 'None');
      return;
    }

    final clampedDiscount = newDiscount.clamp(0, state.totalAmount) as double;

    // Use provided discount type, or determine it based on discount amount
    String finalDiscountType;
    if (discountType != null) {
      finalDiscountType = discountType; // Use explicitly provided type
    } else {
      finalDiscountType =
          clampedDiscount > 0 ? 'Fixed' : 'None'; // Default fallback
    }

    state = state.copyWith(
      overallDiscount: clampedDiscount,
      discountType: finalDiscountType,
      error: null,
    );
    
    // Auto-save cart data
    _saveCartData();
  }

  /// Check if item is in cart
  bool isItemInCart(int indexNo) {
    return state.cartItems.any((cartItem) => cartItem.item.indexNo == indexNo);
  }

  /// Get cart item by indexNo
  SalesCartItem? getCartItem(int indexNo) {
    try {
      return state.cartItems.firstWhere(
        (cartItem) => cartItem.item.indexNo == indexNo,
      );
    } catch (e) {
      return null;
    }
  }

  /// Clear success message
  void clearSuccessMessage() {
    state = state.copyWith(successMessage: null);
  }

  /// Clear error message
  void clearError() {
    state = state.copyWith(error: null);
  }

  /// Process checkout
  // void processCheckout() {
  //   if (state.cartItems.isEmpty) {
  //     state = state.copyWith(error: 'Cart is empty');
  //     return;
  //   }

  //   state = state.copyWith(isLoading: true, error: null);

  //   try {
  //     // Here you would typically save to database or send to API
  //     // For now, we'll just simulate success
  //     Future.delayed(const Duration(seconds: 1), () {
  //       state = state.copyWith(
  //         isLoading: false,
  //         successMessage: 'Order placed successfully!',
  //       );
  //       clearCart();
  //     });
  //   } catch (e) {
  //     state = state.copyWith(
  //       isLoading: false,
  //       error: 'Failed to process checkout: $e',
  //     );
  //   }
  // }
  void processCheckout() {
    if (state.cartItems.isEmpty) {
      state = state.copyWith(error: 'Cart is empty');
      return;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: Need to implement actual saving to database or sending to API
      // For now, we'll just simulate success
      Future.delayed(const Duration(seconds: 1), () {
        if (!mounted) return;
        state = state.copyWith(
          isLoading: false,
          successMessage: 'Order placed successfully!',
        );
        clearCart();
      });
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to process checkout: $e',
      );
    }
  }

  /// Clear cart and reset all sales data
  void clearCart() {
    state = state.copyWith(
      cartItems: [],
      overallDiscount: 0.0,
      discountType: 'None',
      error: null,
      successMessage: null,
    );
    
    // Clear saved cart data
    _repository.clearCartData();
  }

  /// Force clear all sales data (for navigation back)
  void clearAllSalesData() {
    state = state.copyWith(
      cartItems: [],
      overallDiscount: 0.0,
      discountType: 'None',
      isLoading: false,
      error: null,
      successMessage: null,
    );
    
    // Clear saved cart data
    _repository.clearCartData();
    _currentCustomerId = null;
  }

  /// Check if a customer has an incomplete invoice
  Future<bool> customerHasIncompleteInvoice(String customerId) async {
    return await _repository.hasIncompleteInvoice(customerId);
  }

  /// Get incomplete invoice summary for a customer
  Future<Map<String, dynamic>?> getCustomerIncompleteInvoice(String customerId) async {
    return await _repository.getIncompleteInvoiceSummary(customerId);
  }
}
