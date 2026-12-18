class Item {
  final int indexNo;
  final int? itemId;
  final String code;
  final String name;
  final String? model;
  final double minPrice;
  final double maxPrice;
  final String batchNo;
  final String storeCode;
  final double taxRate;
  final String cluster;
  final String branch;
  final int qty;
  final int availableQty;
  final int? mainCategoryId;
  final String? mainCategoryCode;

  Item({
    required this.indexNo,
    this.itemId,
    required this.code,
    required this.name,
    this.model,
    required this.minPrice,
    required this.maxPrice,
    required this.batchNo,
    required this.storeCode,
    required this.taxRate,
    required this.cluster,
    required this.branch,
    required this.qty,
    int? availableQty,
    this.mainCategoryId,
    this.mainCategoryCode,
  }) : availableQty = availableQty ?? qty;

  factory Item.fromJson(Map<String, dynamic> json) {
    final parsedItemId =
        json['item_id'] != null ? _parseInt(json['item_id']) : null;
    return Item(
      indexNo: _parseInt(json['index_no'] ?? json['item_id']),
      itemId: parsedItemId,
      code: json['code']?.toString() ?? '',
      mainCategoryId: json['main_category_id'] != null
          ? _parseInt(json['main_category_id'])
          : null,
      mainCategoryCode: json['main_category_code']?.toString(),
      name: json['name']?.toString() ?? '',
      model: json['model']?.toString(),
      minPrice: _parseDouble(json['min_price']),
      maxPrice: _parseDouble(json['max_price']),
      batchNo: json['batch_no']?.toString() ?? '',
      storeCode: json['store_code']?.toString() ?? '',
      taxRate: _parseDouble(json['tax_rate']),
      cluster: json['cl']?.toString() ?? '',
      branch: json['bc']?.toString() ?? '',
      qty: _parseInt(json['qty']),
      availableQty: _parseInt(json['available_qty']),
    );
  }

  // Helper method to safely parse double from string or null
  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }

  // The local item table stores quantities as integers; API quantities may
  // arrive as decimal strings such as "2451.000".
  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.round();
    if (value is String) {
      return double.tryParse(value)?.round() ?? 0;
    }
    return 0;
  }

  Map<String, dynamic> toJson() {
    return {
      'index_no': indexNo,
      'code': code,
      'name': name,
      'model': model,
      'min_price': minPrice,
      'max_price': maxPrice,
      'batch_no': batchNo,
      'store_code': storeCode,
      'tax_rate': taxRate,
      'cl': cluster,
      'bc': branch,
      'qty': qty,
      'available_qty': availableQty,
    };
  }

  // copyWith method for updating available quantity
  Item copyWith({
    int? indexNo,
    String? code,
    String? name,
    String? model,
    double? minPrice,
    double? maxPrice,
    String? batchNo,
    String? storeCode,
    double? taxRate,
    String? cluster,
    String? branch,
    int? qty,
    int? availableQty,
  }) {
    return Item(
      indexNo: indexNo ?? this.indexNo,
      code: code ?? this.code,
      name: name ?? this.name,
      model: model ?? this.model,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      batchNo: batchNo ?? this.batchNo,
      storeCode: storeCode ?? this.storeCode,
      taxRate: taxRate ?? this.taxRate,
      cluster: cluster ?? this.cluster,
      branch: branch ?? this.branch,
      qty: qty ?? this.qty,
      availableQty: availableQty ?? this.availableQty,
    );
  }
}
