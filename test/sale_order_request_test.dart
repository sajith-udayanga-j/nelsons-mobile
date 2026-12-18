import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/business_logic/models/sale_order_request.dart';

void main() {
  test('SaleOrderRequest.toJson always includes is_mobile_sale = true by default', () {
    const request = SaleOrderRequest(
      id: 'SO-001',
      cluster: 'C1',
      branch: 'B1',
      nno: 1,
      isCreditSale: true,
      storeCode: 'ST01',
      storeId: 1,
      storeName: 'Main Store',
      customerCode: 'CUST01',
      customerId: 10,
      customerName: 'Test Customer',
      date: '2026-12-14',
      expectedDate: '2026-12-14',
      salesmanCode: 'REP01',
      salesmanId: 5,
      salesmanName: 'Test Rep',
      grossAmount: 1000,
      discountAmount: 0,
      netAmount: 1000,
      totalCostPrice: 800,
      details: const [
        SaleOrderDetailRequest(
          itemId: 76,
          code: '014001001001',
          itemName: 'Flask 1.9L',
          batchNo: 0,
          qty: 5,
          foc: 1,
          salePrice: 3490.0,
        ),
      ],
    );

    final json = request.toJson();
    expect(json['is_mobile_sale'], isTrue);
    expect(json['is_credit_sale'], isTrue);
    final details = json['details'] as List<dynamic>;
    expect(details.length, 1);
    final first = details.first as Map<String, dynamic>;
    expect(first['item_id'], 76);
    expect(first['qty'], 5);
    expect(first['foc'], 1);
    expect(first['sale_price'], 3490.0);
  });
}
