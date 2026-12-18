class InsufficientStockItem {
  final int? itemId;
  final String code;
  final String description;
  final double availableStock;
  final double reservedStock;
  final double balanceStock;
  final double requestedQty;
  final String message;

  const InsufficientStockItem({
    this.itemId,
    required this.code,
    required this.description,
    required this.availableStock,
    required this.reservedStock,
    required this.balanceStock,
    required this.requestedQty,
    required this.message,
  });

  factory InsufficientStockItem.fromJson(Map<String, dynamic> json) {
    return InsufficientStockItem(
      itemId:
          json['item_id'] is int
              ? json['item_id'] as int
              : int.tryParse(json['item_id']?.toString() ?? ''),
      code: json['code']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      availableStock: _toDouble(json['available_stock']),
      reservedStock: _toDouble(json['reserved_stock']),
      balanceStock: _toDouble(json['balance_stock']),
      requestedQty: _toDouble(json['requested_qty']),
      message: json['message']?.toString() ?? 'Insufficient stock',
    );
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0.0;
  }
}

class StockCheckResult {
  final bool available;
  final String message;
  final List<InsufficientStockItem> insufficientItems;

  const StockCheckResult({
    required this.available,
    required this.message,
    this.insufficientItems = const [],
  });

  factory StockCheckResult.fromJson(Map<String, dynamic> json) {
    final rawInsufficient = json['insufficient_items'];
    final items =
        rawInsufficient is List
            ? rawInsufficient
                .whereType<Map>()
                .map(
                  (e) => InsufficientStockItem.fromJson(
                    Map<String, dynamic>.from(e),
                  ),
                )
                .toList()
            : <InsufficientStockItem>[];

    final status = json['status'];
    final isAvailable =
        json['available'] == true &&
        (status is! int || status < 400) &&
        items.isEmpty;

    return StockCheckResult(
      available: isAvailable,
      message:
          json['message']?.toString() ??
          (isAvailable ? 'Stock is available' : 'Insufficient stock'),
      insufficientItems: items,
    );
  }
}
