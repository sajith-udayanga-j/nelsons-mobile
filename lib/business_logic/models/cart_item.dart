import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/core/utils/currency_rounding.dart';

class SalesCartItem {
  final Item item;
  int quantity;
  int returnQuantity;
  double sellPrice;
  double discountAmount;
  double discountPercent;
  int freeQty;
  String? returnReason;

  SalesCartItem({
    required this.item,
    required this.quantity,
    this.returnQuantity = 0,
    double? sellPrice,
    this.discountAmount = 0.0,
    this.discountPercent = 0.0,
    this.freeQty = 0,
    this.returnReason,
  }) : sellPrice = sellPrice ?? item.maxPrice;

  double get effectiveUnitPrice =>
      round2((sellPrice - discountAmount).clamp(0.0, double.infinity));
  double get totalDiscount => round2(discountAmount * quantity);
  double get grossAmount => round2(sellPrice * quantity);
  double get totalAmount => round2(effectiveUnitPrice * quantity);
  double get returnAmount => round2(effectiveUnitPrice * returnQuantity);
  double get netAmount => round2(totalAmount - returnAmount);
  int get totalWithFree => quantity + freeQty;

  // Add copyWith method for immutable updates
  SalesCartItem copyWith({
    Item? item,
    int? quantity,
    int? returnQuantity,
    double? sellPrice,
    double? discountAmount,
    double? discountPercent,
    int? freeQty,
    String? returnReason,
  }) {
    return SalesCartItem(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
      returnQuantity: returnQuantity ?? this.returnQuantity,
      sellPrice: sellPrice ?? this.sellPrice,
      discountAmount: discountAmount ?? this.discountAmount,
      discountPercent: discountPercent ?? this.discountPercent,
      freeQty: freeQty ?? this.freeQty,
      returnReason: returnReason ?? this.returnReason,
    );
  }

  // Convenience method to check if item has returns
  bool get hasReturns => returnQuantity > 0;

  // Method to get return reason display text
  String get returnReasonDisplay => returnReason ?? 'No return reason';

  // Method to convert to JSON (if needed)
  Map<String, dynamic> toJson() {
    return {
      'itemCode': item.code,
      'quantity': quantity,
      'returnQuantity': returnQuantity,
      'sellPrice': sellPrice,
      'discountAmount': discountAmount,
      'discountPercent': discountPercent,
      'freeQty': freeQty,
      'returnReason': returnReason,
    };
  }
}