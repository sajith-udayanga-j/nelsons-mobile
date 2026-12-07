import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';

enum PaymentType {cash, cheque}

class PaymentData {
  final double cashAmount;
  final List<ChequeDetailsData> cheques;
  final double creditAmount;
  final String? invoiceNo;
  final String? salesNo;

  PaymentData({
    required this.cashAmount,
    this.cheques = const [],
    this.creditAmount = 0.0,
    this.invoiceNo,
    this.salesNo,
  });

  double get totalChequeAmount => cheques.fold(0.0, (sum, cheque) => sum + cheque.amount);

  double get total => cashAmount + totalChequeAmount + creditAmount;

  PaymentData copyWith({
    double? cashAmount,
    List<ChequeDetailsData>? cheques,
    double? creditAmount,
    String? invoiceNo,
    String? salesNo,
  }) {
    return PaymentData(
      cashAmount: cashAmount ?? this.cashAmount,
      cheques: cheques ?? this.cheques,
      creditAmount: creditAmount ?? this.creditAmount,
      invoiceNo: invoiceNo ?? this.invoiceNo,
      salesNo: salesNo ?? this.salesNo,
    );
  }
}