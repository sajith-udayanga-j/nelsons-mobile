import 'package:mobile_sales_app/business_logic/models/item.dart';

class SalesCartItem {
  final Item item;
  int quantity;
  int returnQuantity;
  double sellPrice;
  int freeQty;
  String? returnReason;

  SalesCartItem({
    required this.item,
    required this.quantity,
    this.returnQuantity = 0,
    double? sellPrice,
    this.freeQty = 0,
    this.returnReason,
  }) : sellPrice = sellPrice ?? item.maxPrice;

  double get totalAmount => sellPrice * quantity;
  double get returnAmount => sellPrice * returnQuantity;
  double get netAmount => totalAmount - returnAmount;
  int get totalWithFree => quantity + freeQty;

  // Add copyWith method for immutable updates
  SalesCartItem copyWith({
    Item? item,
    int? quantity,
    int? returnQuantity,
    double? sellPrice,
    int? freeQty,
    String? returnReason,
  }) {
    return SalesCartItem(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
      returnQuantity: returnQuantity ?? this.returnQuantity,
      sellPrice: sellPrice ?? this.sellPrice,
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
      'freeQty': freeQty,
      'returnReason': returnReason,
    };
  }
}