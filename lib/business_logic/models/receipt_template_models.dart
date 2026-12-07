class ReceiptData {
  final String receiptType; // 'SALES' or 'COLLECTION'
  final String referenceNo;
  final String date;
  final String time;
  final String agreementNo;
  final String customerName;
  final String customerAddress;
  final String itemName;
  final double totalOutstanding;
  final double paidAmount;
  final String amountInWords;
  final double balance;
  final String operator;
  final PaymentBreakdown paymentBreakdown;
  final CompanyInfo companyInfo;

  ReceiptData({
    required this.receiptType,
    required this.referenceNo,
    required this.date,
    required this.time,
    required this.agreementNo,
    required this.customerName,
    required this.customerAddress,
    required this.itemName,
    required this.totalOutstanding,
    required this.paidAmount,
    required this.amountInWords,
    required this.balance,
    required this.operator,
    required this.paymentBreakdown,
    required this.companyInfo,
  });
}

class PaymentBreakdown {
  final double cashAmount;
  final double chequeAmount;
  final double creditAmount;
  final List<ChequeInfo> cheques;
  final PaymentType paymentType; // CASH, CHEQUE, MIXED, CREDIT

  PaymentBreakdown({
    required this.cashAmount,
    required this.chequeAmount,
    required this.creditAmount,
    required this.cheques,
    required this.paymentType,
  });

  bool get isMixed => cashAmount > 0 && chequeAmount > 0;
  bool get hasCash => cashAmount > 0;
  bool get hasCheques => cheques.isNotEmpty;
  bool get hasCredit => creditAmount > 0;
  int get chequeCount => cheques.length;
}

class ChequeInfo {
  final String chequeNo;
  final double amount;
  final String? bank;
  final String? branch;
  final String? accountNo;
  final String chequeDate;

  ChequeInfo({
    required this.chequeNo,
    required this.amount,
    this.bank,
    this.branch,
    this.accountNo,
    required this.chequeDate,
  });
}

class CompanyInfo {
  final String name;
  final String address;
  final String telephone;

  CompanyInfo({
    required this.name,
    required this.address,
    required this.telephone,
  });
}

enum PaymentType {
  cash,
  cheque,
  mixed,
  credit,
}