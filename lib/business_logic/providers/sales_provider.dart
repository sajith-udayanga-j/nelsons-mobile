import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/cart_item.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/utils/currency_rounding.dart';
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
  final int sessionVersion;

  const SalesState({
    this.cartItems = const [],
    this.overallDiscount = 0.0,
    this.discountType = 'None',
    this.isLoading = false,
    this.error,
    this.successMessage,
    this.sessionVersion = 0,
  });

  SalesState copyWith({
    List<SalesCartItem>? cartItems,
    double? overallDiscount,
    String? discountType,
    bool? isLoading,
    String? error,
    String? successMessage,
    int? sessionVersion,
  }) {
    return SalesState(
      cartItems: cartItems ?? this.cartItems,
      overallDiscount: overallDiscount ?? this.overallDiscount,
      discountType: discountType ?? this.discountType,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      successMessage: successMessage,
      sessionVersion: sessionVersion ?? this.sessionVersion,
    );
  }

  // Computed properties
  double get grossAmount =>
      round2(cartItems.fold(0.0, (sum, item) => sum + item.grossAmount));
  double get totalItemDiscount =>
      round2(cartItems.fold(0.0, (sum, item) => sum + item.totalDiscount));
  double get totalAmount =>
      round2(cartItems.fold(0.0, (sum, item) => sum + item.netAmount));
  double get totalReturnAmount =>
      round2(cartItems.fold(0.0, (sum, item) => sum + item.returnAmount));
  double get finalAmount =>
      round2((totalAmount - overallDiscount).clamp(0, double.infinity));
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

  /// Validate whether [price] is within [item]'s permitted min..max range.
  /// Returns `null` when valid, or a user-facing error message when invalid.
  static String? validateItemPrice(Item item, double price) {
    if (price <= 0) {
      return 'Price must be greater than 0';
    }
    final minP = (item.minPrice * 100).round() / 100;
    final maxP = (item.maxPrice * 100).round() / 100;
    final rounded = (price * 100).round() / 100;

    if (minP > 0 && rounded < minP) {
      return 'Price cannot be below Rs.${minP.toStringAsFixed(2)}';
    }
    if (maxP > 0 && rounded > maxP) {
      return 'Price cannot exceed Rs.${maxP.toStringAsFixed(2)}';
    }
    return null;
  }

  /// Validate whether an item-wise discount keeps the effective unit price
  /// within `[item.minPrice, item.maxPrice]`.
  /// Returns `null` when valid, or a user-facing error message when invalid.
  static String? validateItemDiscount(
    Item item,
    double sellPrice, {
    required double value,
    required bool isPercentage,
  }) {
    if (value < 0) {
      return 'Discount cannot be negative';
    }
    if (isPercentage && value > 100) {
      return 'Discount percentage cannot exceed 100%';
    }
    if (value == 0) return null;

    final discAmt = isPercentage
        ? round2((sellPrice * value) / 100)
        : round2(value);
    final effectivePrice = round2(sellPrice - discAmt);
    final minP = round2(item.minPrice);
    final maxP = round2(item.maxPrice);

    if (effectivePrice < 0) {
      return 'Discount cannot exceed unit price (Rs.${sellPrice.toStringAsFixed(2)})';
    }
    if (minP > 0 && effectivePrice < minP) {
      final maxAllowed = round2((sellPrice - minP).clamp(0.0, double.infinity));
      return 'Discounted price (Rs.${effectivePrice.toStringAsFixed(2)}) cannot be below Min Price (Rs.${minP.toStringAsFixed(2)}). Max discount: Rs.${maxAllowed.toStringAsFixed(2)}';
    }
    if (maxP > 0 && effectivePrice > maxP) {
      return 'Discounted price cannot exceed Max Price (Rs.${maxP.toStringAsFixed(2)})';
    }
    return null;
  }

  /// Update item-wise discount for an item already in the cart.
  /// Returns `null` on success, or a validation error message on failure.
  Future<String?> updateItemDiscount(
    int indexNo, {
    required double value,
    required bool isPercentage,
  }) async {
    final index = state.cartItems.indexWhere((c) => c.item.indexNo == indexNo);
    if (index == -1) return 'Item not found in cart';

    final cartItem = state.cartItems[index];
    final validationError = validateItemDiscount(
      cartItem.item,
      cartItem.sellPrice,
      value: value,
      isPercentage: isPercentage,
    );
    if (validationError != null) {
      return validationError;
    }

    final discAmt = value == 0
        ? 0.0
        : (isPercentage
            ? round2((cartItem.sellPrice * value) / 100)
            : round2(value));
    final discPct = value == 0
        ? 0.0
        : (isPercentage
            ? round2(value)
            : (cartItem.sellPrice > 0
                ? round2((discAmt / cartItem.sellPrice) * 100)
                : 0.0));

    final updatedCart = List<SalesCartItem>.from(state.cartItems);
    updatedCart[index] = cartItem.copyWith(
      discountAmount: discAmt,
      discountPercent: discPct,
    );

    state = state.copyWith(cartItems: updatedCart, error: null);
    await _saveCartData();
    return null;
  }

  /// Update unit selling price for an item already in the cart.
  /// Returns `null` on success, or a validation error message on failure.
  Future<String?> updateItemPrice(int indexNo, double newPrice) async {
    final index = state.cartItems.indexWhere((c) => c.item.indexNo == indexNo);
    if (index == -1) return 'Item not found in cart';

    final cartItem = state.cartItems[index];
    final validationError = validateItemPrice(cartItem.item, newPrice);
    if (validationError != null) {
      return validationError;
    }

    final rounded = (newPrice * 100).round() / 100;
    // Keep effective unit price >= minPrice if an item discount is active.
    var nextDiscountAmt = cartItem.discountAmount;
    var nextDiscountPct = cartItem.discountPercent;
    if (nextDiscountAmt > 0 && cartItem.item.minPrice > 0) {
      final maxAllowed = round2(
        (rounded - cartItem.item.minPrice).clamp(0.0, double.infinity),
      );
      if (nextDiscountAmt > maxAllowed) {
        nextDiscountAmt = maxAllowed;
        nextDiscountPct =
            rounded > 0 ? round2((nextDiscountAmt / rounded) * 100) : 0.0;
      }
    }

    final updatedCart = List<SalesCartItem>.from(state.cartItems);
    updatedCart[index] = cartItem.copyWith(
      sellPrice: rounded,
      discountAmount: nextDiscountAmt,
      discountPercent: nextDiscountPct,
    );

    state = state.copyWith(cartItems: updatedCart, error: null);
    await _saveCartData();
    return null;
  }

  Future<void> updateItemQuantity(int indexNo, int newQuantity) async {
    if (newQuantity <= 0) {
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

  /// Live POS auto-sync helper: adds, updates, or removes an item silently.
  Future<void> setItemQuantityLive(
    Item item,
    int newQuantity, {
    double? customPrice,
  }) async {
    final inCart = state.cartItems.any((c) => c.item.indexNo == item.indexNo);
    if (newQuantity <= 0) {
      if (inCart) {
        removeItemFromCart(item.indexNo);
      }
      return;
    }

    if (!inCart) {
      final updatedCart = await _repository.addItemToCart(
        state.cartItems,
        item,
      );
      var syncedCart = await _repository.updateCartItemQuantity(
        updatedCart,
        item.indexNo,
        newQuantity,
      );
      if (customPrice != null && validateItemPrice(item, customPrice) == null) {
        final rounded = (customPrice * 100).round() / 100;
        syncedCart = syncedCart
            .map(
              (c) => c.item.indexNo == item.indexNo
                  ? c.copyWith(sellPrice: rounded)
                  : c,
            )
            .toList();
      }
      state = state.copyWith(cartItems: syncedCart, error: null);
      await _saveCartData();
    } else {
      await updateItemQuantity(item.indexNo, newQuantity);
    }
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

    final clampedDiscount = round2(
      newDiscount.clamp(0, state.totalAmount).toDouble(),
    );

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
      sessionVersion: state.sessionVersion + 1,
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
