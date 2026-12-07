class ItemFreeModel {
  final String code;
  final String description;
  final double qty;
  final int noOfItemsFree;

  ItemFreeModel({
    required this.code,
    required this.description,
    required this.qty,
    required this.noOfItemsFree,
  });

  factory ItemFreeModel.fromJson(Map<String, dynamic> json) {
    return ItemFreeModel(
      code: json['code'] ?? '',
      description: json['description'] ?? '',
      qty: double.tryParse(json['qty']?.toString() ?? '') ?? 0.0,
      noOfItemsFree: int.tryParse(json['no_of_items_free']?.toString() ?? '') ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'code': code,
    'description': description,
    'qty': qty,
    'no_of_items_free': noOfItemsFree,
  };
}