class ReceiptModel {
  final String id;
  final String customerName;
  final double amount;
  final bool isPaid;

  ReceiptModel({
    required this.id,
    required this.customerName,
    required this.amount,
    required this.isPaid,
  });

  // Add fromJson constructor if needed for API responses
  factory ReceiptModel.fromJson(Map<String, dynamic> json) {
    return ReceiptModel(
      id: json['id']?.toString() ?? '',
      customerName: json['customer_name']?.toString() ?? '',
      amount: double.tryParse(json['amount']?.toString() ?? '0') ?? 0.0,
      isPaid: json['is_paid'] == true || json['is_paid']?.toString().toLowerCase() == 'true',
    );
  }

  // Add toJson method if needed
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customer_name': customerName,
      'amount': amount,
      'is_paid': isPaid,
    };
  }
}
