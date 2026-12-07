class ChequeDetailsData {
  final String chequeNo;
  final double amount;
  final String? bank;
  final String? branch;
  final String? accountNo;
  final DateTime? chequeDate;
  final String? customerCode; // optional, for saving
  final String? type;

  ChequeDetailsData({
    required this.chequeNo,
    required this.amount,
    this.bank,
    this.branch,
    this.accountNo,
    this.chequeDate,
    this.customerCode,
    this.type,
  });

  ChequeDetailsData copyWith({
    String? chequeNo,
    double? amount,
    String? bank,
    String? branch,
    String? accountNo,
    DateTime? chequeDate,
    String? customerCode,
    String? type,
  }) {
    return ChequeDetailsData(
      chequeNo: chequeNo ?? this.chequeNo,
      amount: amount ?? this.amount,
      bank: bank ?? this.bank,
      branch: branch ?? this.branch,
      accountNo: accountNo ?? this.accountNo,
      chequeDate: chequeDate ?? this.chequeDate,
      customerCode: customerCode ?? this.customerCode,
      type: type ?? this.type,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chequeNo': chequeNo,
      'amount': amount,
      'bank': bank,
      'branch': branch,
      'accountNo': accountNo,
      'chequeDate': chequeDate?.toIso8601String(),
      'customerCode': customerCode,
      'type': type,
    };
  }

  factory ChequeDetailsData.fromJson(Map<String, dynamic> json) {
    return ChequeDetailsData(
      chequeNo: json['chequeNo'] as String,
      amount: (json['amount'] as num).toDouble(),
      bank: json['bank'] as String?,
      branch: json['branch'] as String?,
      accountNo: json['accountNo'] as String?,
      chequeDate: json['chequeDate'] != null ? DateTime.parse(json['chequeDate']) : null,
      customerCode: json['customerCode'] as String?,
      type: json['type'] as String?,
    );
  }
}