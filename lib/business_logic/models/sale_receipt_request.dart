class SaleReceiptRequest {
  final String cluster;
  final String branch;
  final int nno;
  final String invoiceNumber;
  final String customerCode;
  final int customerId;
  final String customerName;
  final String date;
  final double amount;
  final double balance;
  final double paidAmount;
  final double cashAmount;
  final double chequeAmount;
  final String officerCode;
  final int officerId;
  final String officerName;
  final String salesmanCode;
  final int salesmanId;
  final String salesmanName;

  const SaleReceiptRequest({
    required this.cluster,
    required this.branch,
    required this.nno,
    required this.invoiceNumber,
    required this.customerCode,
    required this.customerId,
    required this.customerName,
    required this.date,
    required this.amount,
    required this.balance,
    required this.paidAmount,
    required this.cashAmount,
    required this.chequeAmount,
    required this.officerCode,
    required this.officerId,
    required this.officerName,
    required this.salesmanCode,
    required this.salesmanId,
    required this.salesmanName,
  });

  Map<String, dynamic> toJson() => {
        'cl': cluster,
        'bc': branch,
        'nno': nno,
        'inv_nno': invoiceNumber,
        'is_credit_sale': true,
        'customer_code': customerCode,
        'customer_id': customerId,
        'customer_name': customerName,
        'ddate': date,
        'amount': amount.toStringAsFixed(2),
        'balance': balance.toStringAsFixed(2),
        'paid_amount': paidAmount.toStringAsFixed(2),
        'payment_amount': paidAmount.toStringAsFixed(2),
        'cash_amount': cashAmount.toStringAsFixed(2),
        'cheque_amount': chequeAmount.toStringAsFixed(2),
        'bank_transfer_amount': 0,
        'gift_voucher_amount': 0,
        'credit_note_amount': '0.00',
        'officer_code': officerCode,
        'officer_id': officerId,
        'officer_name': officerName,
        'salesman_code': salesmanCode,
        'salesman_id': salesmanId,
        'salesman_name': salesmanName,
        'note': '',
        'reject_reason': '',
        'payments': {
          'payable_amount': paidAmount.toStringAsFixed(2),
          'paid_amount': paidAmount.toStringAsFixed(2),
          'cash_amount': cashAmount.toStringAsFixed(2),
          'cheque_amount': chequeAmount.toStringAsFixed(2),
          'bank_amount': 0,
        },
        'details': [
          {
            'cl': cluster,
            'bc': branch,
            'inv_nno': invoiceNumber,
            'date': date,
            'amount': amount.toStringAsFixed(2),
            'balance': balance.toStringAsFixed(2),
            'paid_amount': paidAmount.toStringAsFixed(2),
          },
        ],
      };
}
