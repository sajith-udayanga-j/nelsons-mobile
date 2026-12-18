import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/business_logic/models/cart_item.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/business_logic/models/sale_order_request.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/repository/sales_repository.dart';

class _TestSalesRepository implements SalesRepository {
  @override
  Future<List<SalesCartItem>> addItemToCart(
    List<SalesCartItem> currentCart,
    Item item,
  ) async {
    final existingIndex = currentCart.indexWhere(
      (c) => c.item.indexNo == item.indexNo,
    );
    final updated = List<SalesCartItem>.from(currentCart);
    if (existingIndex >= 0) {
      final existing = updated[existingIndex];
      updated[existingIndex] = existing.copyWith(
        quantity: existing.quantity + 1,
      );
    } else {
      updated.add(
        SalesCartItem(
          item: item,
          quantity: 1,
          sellPrice: item.maxPrice,
        ),
      );
    }
    return updated;
  }

  @override
  Future<List<SalesCartItem>> updateCartItemQuantity(
    List<SalesCartItem> currentCart,
    int itemIndexNo,
    int newQuantity,
  ) async {
    if (newQuantity <= 0) {
      return currentCart
          .where((c) => c.item.indexNo != itemIndexNo)
          .toList();
    }
    return currentCart
        .map(
          (c) => c.item.indexNo == itemIndexNo
              ? c.copyWith(quantity: newQuantity)
              : c,
        )
        .toList();
  }

  @override
  List<SalesCartItem> removeItemFromCart(
    List<SalesCartItem> currentCart,
    int itemIndexNo,
  ) {
    return currentCart
        .where((c) => c.item.indexNo != itemIndexNo)
        .toList();
  }

  @override
  Future<void> saveCartData(
    List<SalesCartItem> cartItems,
    double overallDiscount,
    String discountType,
    String? customerId,
  ) async {}

  @override
  Future<Map<String, dynamic>?> loadCartData() async => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Item _makeItem({
  int indexNo = 1,
  double minPrice = 3000.0,
  double maxPrice = 3500.0,
  int qty = 50,
}) {
  return Item(
    indexNo: indexNo,
    itemId: 76,
    code: '014001001001',
    name: 'Test Item',
    minPrice: minPrice,
    maxPrice: maxPrice,
    batchNo: '0',
    storeCode: '1',
    taxRate: 0,
    cluster: 'c1',
    branch: 'B1',
    qty: qty,
  );
}

void main() {
  group('SalesNotifier item price modification', () {
    test('validateItemPrice enforces minPrice..maxPrice bounds', () {
      final item = _makeItem(minPrice: 3385.0, maxPrice: 3490.0);

      expect(SalesNotifier.validateItemPrice(item, 0), isNotNull);
      expect(SalesNotifier.validateItemPrice(item, -10), isNotNull);
      expect(SalesNotifier.validateItemPrice(item, 3384.99), isNotNull);
      expect(SalesNotifier.validateItemPrice(item, 3490.01), isNotNull);

      expect(SalesNotifier.validateItemPrice(item, 3385.00), isNull);
      expect(SalesNotifier.validateItemPrice(item, 3450.00), isNull);
      expect(SalesNotifier.validateItemPrice(item, 3490.00), isNull);
    });

    test('updateItemPrice updates sellPrice and recalculates totals', () async {
      final notifier = SalesNotifier(_TestSalesRepository());
      final item = _makeItem(minPrice: 100.0, maxPrice: 150.0);

      await notifier.setItemQuantityLive(item, 2);
      expect(notifier.state.cartItems.single.sellPrice, 150.0);
      expect(notifier.state.totalAmount, 300.0);

      final err = await notifier.updateItemPrice(item.indexNo, 125.50);
      expect(err, isNull);
      expect(notifier.state.cartItems.single.sellPrice, 125.50);
      expect(notifier.state.totalAmount, 251.0);
    });

    test('updateItemPrice rejects out-of-range price without mutating cart',
        () async {
      final notifier = SalesNotifier(_TestSalesRepository());
      final item = _makeItem(minPrice: 100.0, maxPrice: 150.0);

      await notifier.setItemQuantityLive(item, 2);

      final lowErr = await notifier.updateItemPrice(item.indexNo, 99.99);
      expect(lowErr, isNotNull);
      expect(notifier.state.cartItems.single.sellPrice, 150.0);

      final highErr = await notifier.updateItemPrice(item.indexNo, 150.01);
      expect(highErr, isNotNull);
      expect(notifier.state.cartItems.single.sellPrice, 150.0);
    });

    test('setItemQuantityLive applies valid customPrice when adding new item',
        () async {
      final notifier = SalesNotifier(_TestSalesRepository());
      final item = _makeItem(minPrice: 100.0, maxPrice: 150.0);

      await notifier.setItemQuantityLive(item, 3, customPrice: 120.0);
      expect(notifier.state.cartItems.single.quantity, 3);
      expect(notifier.state.cartItems.single.sellPrice, 120.0);
      expect(notifier.state.totalAmount, 360.0);
    });
  });

  group('SalesNotifier item-wise discount', () {
    test('validateItemDiscount enforces effective price >= minPrice', () {
      final item = _makeItem(minPrice: 80.0, maxPrice: 100.0);

      // Rs. mode: max discount from 100 is 20
      expect(
        SalesNotifier.validateItemDiscount(item, 100.0,
            value: 20.0, isPercentage: false),
        isNull,
      );
      expect(
        SalesNotifier.validateItemDiscount(item, 100.0,
            value: 20.01, isPercentage: false),
        isNotNull,
      );
      expect(
        SalesNotifier.validateItemDiscount(item, 100.0,
            value: -1.0, isPercentage: false),
        isNotNull,
      );

      // % mode: max discount from 100 is 20%
      expect(
        SalesNotifier.validateItemDiscount(item, 100.0,
            value: 20.0, isPercentage: true),
        isNull,
      );
      expect(
        SalesNotifier.validateItemDiscount(item, 100.0,
            value: 21.0, isPercentage: true),
        isNotNull,
      );
    });

    test('updateItemDiscount updates effective price, totals, and clamps on price drop',
        () async {
      final notifier = SalesNotifier(_TestSalesRepository());
      final item = _makeItem(minPrice: 80.0, maxPrice: 100.0);

      await notifier.setItemQuantityLive(item, 2);

      // Apply 10% discount on 100 -> 10/unit discount, effective 90/unit
      final err = await notifier.updateItemDiscount(
        item.indexNo,
        value: 10.0,
        isPercentage: true,
      );
      expect(err, isNull);
      final cartItem = notifier.state.cartItems.single;
      expect(cartItem.discountAmount, 10.0);
      expect(cartItem.discountPercent, 10.0);
      expect(cartItem.effectiveUnitPrice, 90.0);
      expect(notifier.state.grossAmount, 200.0);
      expect(notifier.state.totalItemDiscount, 20.0);
      expect(notifier.state.totalAmount, 180.0);

      // Lower sellPrice to 85 -> max discount is 5 so effective price stays >= 80
      final priceErr = await notifier.updateItemPrice(item.indexNo, 85.0);
      expect(priceErr, isNull);
      final updated = notifier.state.cartItems.single;
      expect(updated.discountAmount, 5.0);
      expect(updated.effectiveUnitPrice, 80.0);
      expect(notifier.state.totalAmount, 160.0);
    });

    test('SaleOrderDetailRequest.toJson includes discount_amount and discount_percent',
        () {
      const req = SaleOrderDetailRequest(
        itemId: 76,
        code: '014001001001',
        itemName: 'Test Item',
        batchNo: 0,
        qty: 2,
        salePrice: 100.0,
        discountAmount: 10.0,
        discountPercent: 10.0,
      );
      final json = req.toJson();
      expect(json['discount_amount'], 10.0);
      expect(json['discount_percent'], 10.0);
    });
  });
}
