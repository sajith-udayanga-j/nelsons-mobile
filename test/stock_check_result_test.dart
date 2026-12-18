import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/business_logic/models/stock_check_result.dart';

void main() {
  group('StockCheckResult.fromJson', () {
    test('parses 200 available response', () {
      final result = StockCheckResult.fromJson({
        'status': 200,
        'available': true,
        'message': 'All items are in stock',
      });

      expect(result.available, isTrue);
      expect(result.insufficientItems, isEmpty);
      expect(result.message, 'All items are in stock');
    });

    test('parses 422 insufficient stock response with insufficient_items', () {
      final result = StockCheckResult.fromJson({
        'status': 422,
        'available': false,
        'message': 'Insufficient stock for ITM01 - Fabric Roll (Available balance: 4, Requested: 8)',
        'insufficient_items': [
          {
            'item_id': 101,
            'code': 'ITM01',
            'description': 'Fabric Roll',
            'available_stock': 6,
            'reserved_stock': 2,
            'balance_stock': 4,
            'requested_qty': 8,
            'is_available': false,
            'message': 'Insufficient stock',
          },
        ],
      });

      expect(result.available, isFalse);
      expect(result.insufficientItems, hasLength(1));
      final item = result.insufficientItems.first;
      expect(item.itemId, 101);
      expect(item.code, 'ITM01');
      expect(item.description, 'Fabric Roll');
      expect(item.balanceStock, 4.0);
      expect(item.requestedQty, 8.0);
    });
  });
}
