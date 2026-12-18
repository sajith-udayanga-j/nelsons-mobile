class ReceiptLineItem {
  final String code;
  final String description;
  final double qty;
  final double unitPrice;
  final double lineTotal;
  final double freeQty;
  final bool isReturn;

  const ReceiptLineItem({
    required this.code,
    required this.description,
    required this.qty,
    required this.unitPrice,
    required this.lineTotal,
    this.freeQty = 0.0,
    this.isReturn = false,
  });
}

class ReceiptData {
  final String receiptType; // 'SALES' or 'COLLECTION'
  final String referenceNo;
  final String date;
  final String time;
  final String agreementNo;
  final String customerName;
  final String customerAddress;
  final String? customerPhone;
  final String itemName;
  final List<ReceiptLineItem> items;
  final double grossAmount;
  final double discountAmount;
  final double returnTotal;
  final double totalOutstanding;
  final double paidAmount;
  final String amountInWords;
  final double balance;
  final String operator;
  final String? branchName;
  final PaymentBreakdown paymentBreakdown;
  final CompanyInfo companyInfo;
  final bool isDuplicate;

  const ReceiptData({
    required this.receiptType,
    required this.referenceNo,
    required this.date,
    required this.time,
    required this.agreementNo,
    required this.customerName,
    required this.customerAddress,
    this.customerPhone,
    required this.itemName,
    this.items = const [],
    this.grossAmount = 0.0,
    this.discountAmount = 0.0,
    this.returnTotal = 0.0,
    required this.totalOutstanding,
    required this.paidAmount,
    required this.amountInWords,
    required this.balance,
    required this.operator,
    this.branchName,
    required this.paymentBreakdown,
    required this.companyInfo,
    this.isDuplicate = false,
  });

  bool get isSales => receiptType.toUpperCase() == 'SALES';
  bool get isOrder => receiptType.toUpperCase() == 'ORDER';
  bool get hasLineItems => isSales || isOrder;

  ReceiptData copyWith({
    bool? isDuplicate,
    CompanyInfo? companyInfo,
  }) {
    return ReceiptData(
      receiptType: receiptType,
      referenceNo: referenceNo,
      date: date,
      time: time,
      agreementNo: agreementNo,
      customerName: customerName,
      customerAddress: customerAddress,
      customerPhone: customerPhone,
      itemName: itemName,
      items: items,
      grossAmount: grossAmount,
      discountAmount: discountAmount,
      returnTotal: returnTotal,
      totalOutstanding: totalOutstanding,
      paidAmount: paidAmount,
      amountInWords: amountInWords,
      balance: balance,
      operator: operator,
      branchName: branchName,
      paymentBreakdown: paymentBreakdown,
      companyInfo: companyInfo ?? this.companyInfo,
      isDuplicate: isDuplicate ?? this.isDuplicate,
    );
  }
}

class PaymentBreakdown {
  final double cashAmount;
  final double chequeAmount;
  final double creditAmount;
  final List<ChequeInfo> cheques;
  final PaymentType paymentType; // CASH, CHEQUE, MIXED, CREDIT

  const PaymentBreakdown({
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

  const ChequeInfo({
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

  const CompanyInfo({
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
