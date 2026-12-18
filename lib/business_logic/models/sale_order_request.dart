class SaleOrderDetailRequest {
  final int itemId;
  final String code;
  final String itemName;
  final int batchNo;
  final num qty;
  final num foc;
  final double? salePrice;
  final double discountAmount;
  final double discountPercent;

  const SaleOrderDetailRequest({
    required this.itemId,
    required this.code,
    required this.itemName,
    required this.batchNo,
    required this.qty,
    this.foc = 0,
    this.salePrice,
    this.discountAmount = 0.0,
    this.discountPercent = 0.0,
  });

  Map<String, dynamic> toJson() => {
        'item_id': itemId,
        'code': code,
        'item_name': itemName,
        'batch_no': batchNo,
        'qty': qty,
        'foc': foc,
        if (salePrice != null) 'sale_price': salePrice,
        'discount_amount': discountAmount,
        'discount_percent': discountPercent,
      };
}

class SaleOrderRequest {
  final String id;
  final String cluster;
  final String branch;
  final int nno;
  final bool isCreditSale;
  final bool isMobileSale;
  final String storeCode;
  final int storeId;
  final String? storeName;
  final String customerCode;
  final int customerId;
  final String customerName;
  final String date;
  final String expectedDate;
  final String salesmanCode;
  final int salesmanId;
  final String salesmanName;
  final double grossAmount;
  final double discountAmount;
  final double netAmount;
  final double totalCostPrice;
  final List<SaleOrderDetailRequest> details;

  const SaleOrderRequest({
    required this.id,
    required this.cluster,
    required this.branch,
    required this.nno,
    required this.isCreditSale,
    this.isMobileSale = true,
    required this.storeCode,
    required this.storeId,
    required this.storeName,
    required this.customerCode,
    required this.customerId,
    required this.customerName,
    required this.date,
    required this.expectedDate,
    required this.salesmanCode,
    required this.salesmanId,
    required this.salesmanName,
    required this.grossAmount,
    required this.discountAmount,
    required this.netAmount,
    required this.totalCostPrice,
    required this.details,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'cl': cluster,
        'bc': branch,
        'nno': nno,
        'is_credit_sale': isCreditSale,
        'is_mobile_sale': isMobileSale,
        'store_code': storeCode,
        'store_id': storeId,
        'store_name': storeName,
        'customer_code': customerCode,
        'customer_id': customerId,
        'customer_name': customerName,
        'ddate': date,
        'expected_date': expectedDate,
        'salesman_code': salesmanCode,
        'salesman_id': salesmanId,
        'salesman_name': salesmanName,
        'gross_amount': grossAmount.toStringAsFixed(2),
        'discount_amount': discountAmount.toStringAsFixed(2),
        'net_amount': netAmount.toStringAsFixed(2),
        'table_net_amount': netAmount.toStringAsFixed(2),
        'total_bill_discount': 0,
        'credit_amount': 0,
        'other_charge': 0,
        'total_cost_price': totalCostPrice.toStringAsFixed(2),
        'note': '',
        'reject_reason': '',
        'details': details.map((detail) => detail.toJson()).toList(),
      };
}
