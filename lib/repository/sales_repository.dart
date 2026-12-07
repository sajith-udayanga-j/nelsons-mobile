import 'dart:convert';
import 'package:mobile_sales_app/business_logic/models/cart_item.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:logger/logger.dart';

class SalesRepository {
  final AppDatabase db;

  SalesRepository(this.db);

  /// Add item to cart or increase quantity if exists
  Future<List<SalesCartItem>> addItemToCart(
    List<SalesCartItem> currentCart,
    Item item,
  ) async {
    final existingIndex = currentCart.indexWhere(
      (cartItem) => cartItem.item.indexNo == item.indexNo,
    );

    final updatedCart = List<SalesCartItem>.from(currentCart);
    int newQuantity = 1;
    if (existingIndex >= 0) {
      newQuantity = updatedCart[existingIndex].quantity + 1;
    }
    final freeQty = await getFreeQtyForItem(item.code, newQuantity);

    if (existingIndex >= 0) {
      updatedCart[existingIndex] = SalesCartItem(
        item: updatedCart[existingIndex].item,
        quantity: newQuantity,
        returnQuantity: updatedCart[existingIndex].returnQuantity,
        sellPrice: updatedCart[existingIndex].sellPrice,
        freeQty: freeQty,
      );
    } else {
      updatedCart.add(
        SalesCartItem(
          item: item,
          quantity: 1,
          returnQuantity: 0,
          sellPrice: item.maxPrice,
          freeQty: freeQty,
        ),
      );
    }

    return updatedCart;
  }

  /// Remove item from cart
  List<SalesCartItem> removeItemFromCart(
    List<SalesCartItem> currentCart,
    int indexNo,
  ) {
    return currentCart
        .where((cartItem) => cartItem.item.indexNo != indexNo)
        .toList();
  }

  /// Update cart item quantity
  // List<SalesCartItem> updateCartItemQuantity(
  //   List<SalesCartItem> currentCart,
  //   int indexNo,
  //   int newQuantity,
  // ) {
  //   return currentCart.map((cartItem) {
  //     if (cartItem.item.indexNo == indexNo) {
  //       return SalesCartItem(
  //         item: cartItem.item,
  //         quantity: newQuantity > 0 ? newQuantity : 0,
  //         returnQuantity: cartItem.returnQuantity,
  //         sellPrice: cartItem.sellPrice,
  //       );
  //     }
  //     return cartItem;
  //   }).toList();
  // }

  /// Update cart item quantity
  Future<List<SalesCartItem>> updateCartItemQuantity(
    List<SalesCartItem> currentCart,
    int indexNo,
    int newQuantity,
  ) async {
    return Future.wait(
      currentCart.map((cartItem) async {
        if (cartItem.item.indexNo == indexNo) {
          final freeQty = await getFreeQtyForItem(
            cartItem.item.code,
            newQuantity,
          );
          return SalesCartItem(
            item: cartItem.item,
            quantity: newQuantity > 0 ? newQuantity : 0,
            returnQuantity: cartItem.returnQuantity,
            sellPrice: cartItem.sellPrice,
            freeQty: freeQty,
          );
        }
        return cartItem;
      }),
    ).then((list) => list);
  }

  /// Update cart item return quantity (no validation needed)
  List<SalesCartItem> updateCartItemReturnQuantity(
    List<SalesCartItem> currentCart,
    int indexNo,
    int newReturnQuantity,
  ) {
    return currentCart.map((cartItem) {
      if (cartItem.item.indexNo == indexNo) {
        return SalesCartItem(
          item: cartItem.item,
          quantity: cartItem.quantity,
          returnQuantity:
              newReturnQuantity >= 0
                  ? newReturnQuantity
                  : 0, // Only ensure non-negative
          sellPrice: cartItem.sellPrice,
          freeQty: cartItem.freeQty, // Preserve freeQty
        );
      }
      return cartItem;
    }).toList();
  }

  /// Calculate total amount from cart items
  double calculateTotalAmount(List<SalesCartItem> cartItems) {
    return cartItems.fold(0.0, (sum, item) => sum + item.netAmount);
  }

  /// Calculate final amount after discount
  double calculateFinalAmount(List<SalesCartItem> cartItems, double discount) {
    final totalAmount = calculateTotalAmount(cartItems);
    return (totalAmount - discount).clamp(0, double.infinity);
  }

  /// Get total quantity in cart
  int getTotalQuantity(List<SalesCartItem> cartItems) {
    return cartItems.fold<int>(0, (sum, item) => sum + item.quantity);
  }

  /// Clear cart
  List<SalesCartItem> clearCart() {
    return [];
  }

  /// Get free items based on sales quantity
  Future<int> getFreeQtyForItem(String code, int quantity) async {
    final freeItem =
        await (db.select(db.itemFree)
          ..where((tbl) => tbl.code.equals(code))).getSingleOrNull();
    if (freeItem != null && freeItem.qty > 0 && freeItem.noOfItemsFree > 0) {
      final sets = quantity ~/ freeItem.qty;
      return sets * freeItem.noOfItemsFree;
    }
    return 0;
  }

  /// Save cart data to SharedPreferences for persistence
  Future<void> saveCartData(List<SalesCartItem> cartItems, double overallDiscount, String discountType, String customerId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final Logger logger = Logger();
      
      // Create a map structure to save cart data
      final cartData = {
        'customerId': customerId,
        'overallDiscount': overallDiscount,
        'discountType': discountType,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'cartItems': cartItems.map((item) => {
          'itemIndexNo': item.item.indexNo,
          'itemCode': item.item.code,
          'itemName': item.item.name,
          'itemModel': item.item.model,
          'itemMinPrice': item.item.minPrice,
          'itemMaxPrice': item.item.maxPrice,
          'itemBatchNo': item.item.batchNo,
          'itemStoreCode': item.item.storeCode,
          'itemTaxRate': item.item.taxRate,
          'itemCluster': item.item.cluster,
          'itemBranch': item.item.branch,
          'itemQty': item.item.qty,
          'itemAvailableQty': item.item.availableQty,
          'quantity': item.quantity,
          'returnQuantity': item.returnQuantity,
          'sellPrice': item.sellPrice,
          'freeQty': item.freeQty,
          'returnReason': item.returnReason,
        }).toList(),
      };

      // Save to SharedPreferences as JSON string
      final jsonString = jsonEncode(cartData);
      await prefs.setString('saved_cart_data', jsonString);
      
      logger.d('Cart data saved successfully for customer: $customerId');
    } catch (e) {
      final Logger logger = Logger();
      logger.e('Error saving cart data: $e');
    }
  }

  /// Load cart data from SharedPreferences
  Future<Map<String, dynamic>?> loadCartData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final Logger logger = Logger();
      
      final jsonString = prefs.getString('saved_cart_data');
      if (jsonString == null) return null;
      
      final cartData = jsonDecode(jsonString) as Map<String, dynamic>;
      
      // Check if cart data is not too old (e.g., max 24 hours)
      final timestamp = cartData['timestamp'] as int;
      final now = DateTime.now().millisecondsSinceEpoch;
      final hoursDiff = (now - timestamp) / (1000 * 60 * 60);
      
      if (hoursDiff > 24) {
        // Cart data is too old, clear it
        await clearCartData();
        logger.d('Cart data expired and cleared');
        return null;
      }
      
      logger.d('Cart data loaded successfully for customer: ${cartData['customerId']}');
      return cartData;
    } catch (e) {
      final Logger logger = Logger();
      logger.e('Error loading cart data: $e');
      return null;
    }
  }

  /// Convert loaded cart data back to SalesCartItem list
  Future<List<SalesCartItem>> convertToCartItems(List<dynamic> cartItemsData) async {
    final cartItems = <SalesCartItem>[];
    
    for (final itemData in cartItemsData) {
      final item = Item(
        indexNo: itemData['itemIndexNo'],
        code: itemData['itemCode'],
        name: itemData['itemName'],
        model: itemData['itemModel'],
        minPrice: itemData['itemMinPrice'],
        maxPrice: itemData['itemMaxPrice'],
        batchNo: itemData['itemBatchNo'],
        storeCode: itemData['itemStoreCode'],
        taxRate: itemData['itemTaxRate'],
        cluster: itemData['itemCluster'],
        branch: itemData['itemBranch'],
        qty: itemData['itemQty'],
        availableQty: itemData['itemAvailableQty'],
      );

      // Recalculate free quantity in case rules changed
      final freeQty = await getFreeQtyForItem(item.code, itemData['quantity']);

      final cartItem = SalesCartItem(
        item: item,
        quantity: itemData['quantity'],
        returnQuantity: itemData['returnQuantity'],
        sellPrice: itemData['sellPrice'],
        freeQty: freeQty,
        returnReason: itemData['returnReason'],
      );
      
      cartItems.add(cartItem);
    }
    
    return cartItems;
  }

  /// Clear saved cart data
  Future<void> clearCartData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('saved_cart_data');
      final Logger logger = Logger();
      logger.d('Cart data cleared');
    } catch (e) {
      final Logger logger = Logger();
      logger.e('Error clearing cart data: $e');
    }
  }

  /// Check if a specific customer has saved cart data (incomplete invoice)
  Future<bool> hasIncompleteInvoice(String customerId) async {
    try {
      final savedData = await loadCartData();
      if (savedData == null) return false;
      
      // Check if it's for this customer and has items
      return savedData['customerId'] == customerId && 
             (savedData['cartItems'] as List<dynamic>).isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Get incomplete invoice summary for a customer
  Future<Map<String, dynamic>?> getIncompleteInvoiceSummary(String customerId) async {
    try {
      final savedData = await loadCartData();
      if (savedData == null || savedData['customerId'] != customerId) return null;
      
      final cartItems = savedData['cartItems'] as List<dynamic>;
      if (cartItems.isEmpty) return null;
      
      // Calculate summary information
      final itemCount = cartItems.length;
      final totalQuantity = cartItems.fold<int>(
        0, 
        (sum, item) => sum + (item['quantity'] as int),
      );
      
      double totalAmount = 0.0;
      for (final item in cartItems) {
        final quantity = item['quantity'] as int;
        final price = item['sellPrice'] as double;
        totalAmount += quantity * price;
      }
      
      final discount = savedData['overallDiscount'] as double? ?? 0.0;
      final finalAmount = totalAmount - discount;
      
      final timestamp = savedData['timestamp'] as int;
      final savedTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
      
      return {
        'itemCount': itemCount,
        'totalQuantity': totalQuantity,
        'totalAmount': totalAmount,
        'finalAmount': finalAmount,
        'discount': discount,
        'savedTime': savedTime,
      };
    } catch (e) {
      return null;
    }
  }
}
