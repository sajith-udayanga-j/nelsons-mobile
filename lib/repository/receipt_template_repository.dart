import 'package:mobile_sales_app/business_logic/models/payment.dart' as payment_models;
import 'package:mobile_sales_app/business_logic/models/receipt_template_models.dart' as receipt_models;
import 'package:mobile_sales_app/core/services/receipt_template_service.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';

class ReceiptTemplateRepository {
  final AppDatabase _database;
  final ReceiptTemplateService _templateService;

  ReceiptTemplateRepository(this._database, this._templateService);

  Future<String> generateSalesReceipt({
    required String salesNo,
    required String invoiceNo,
    required String customerCode,
    required payment_models.PaymentData payment,
  }) async {
    // Get sales data from database using correct Drift syntax
    final salesSummary = await (_database
        .select(_database.tSLSum)
        ..where((t) => t.slNo.equals(salesNo))
        ..limit(1))
        .getSingleOrNull();

    if (salesSummary == null) {
      throw Exception('Sales data not found for sales number: $salesNo');
    }

    // Get customer data - use 'code' column
    final customer = await (_database
        .select(_database.customer)
        ..where((c) => c.code.equals(customerCode))
        ..limit(1))
        .getSingleOrNull();

    if (customer == null) {
      throw Exception('Customer data not found for code: $customerCode');
    }

    // Get sales details
    final salesDetails = await (_database
        .select(_database.tSLSalesDetail)
        ..where((d) => d.slNo.equals(salesNo)))
        .get();

    // Generate item names from sales details
    String itemNames = salesDetails
        .map((detail) => '${detail.description} (${detail.qty})')
        .join('\n');

    // Convert cheques to template format
    final templateCheques = payment.cheques
        .map(
          (c) => receipt_models.ChequeInfo(
            chequeNo: c.chequeNo,
            amount: c.amount,
            bank: c.bank,
            branch: c.branch,
            accountNo: c.accountNo,
            chequeDate: c.chequeDate?.toIso8601String().split('T')[0] ?? '',
          ),
        )
        .toList();

    // Create receipt data
    final receiptData = receipt_models.ReceiptData(
      receiptType: 'SALES',
      referenceNo: invoiceNo,
      date: salesSummary.slDate,
      time: DateTime.now().toString().split(' ')[1].substring(0, 8),
      agreementNo: salesNo,
      customerName: customer.name,
      customerAddress: customer.address ?? '',
      itemName: itemNames,
      totalOutstanding: salesSummary.netAmount,
      paidAmount: payment.total,
      amountInWords: _convertToWords(payment.total),
      balance: salesSummary.netAmount - payment.total,
      operator: 'OPERATOR', // Get from user session
      paymentBreakdown: receipt_models.PaymentBreakdown(
        cashAmount: payment.cashAmount,
        chequeAmount: payment.totalChequeAmount,
        creditAmount: payment.creditAmount,
        cheques: templateCheques,
        paymentType: _determinePaymentType(payment),
      ),
      companyInfo: receipt_models.CompanyInfo(
        name: 'SUNMAL TEXTILES (PVT) LTD',
        address: 'No. 1260, Galle Road, Mount Lavinia',
        telephone: '011-2739282',
      ),
    );

    return _templateService.generateReceipt(receiptData);
  }

  Future<String> generateCollectionReceipt({
    required int receiptNo,
    required String customerId,
    required payment_models.PaymentData payment,
  }) async {
    // Get collection data from Receipt table (not tCLSum since it doesn't exist)
    final receiptRecord = await (_database
        .select(_database.receipt)
        ..where((t) => t.receiptNo.equals(receiptNo))
        ..limit(1))
        .getSingleOrNull();

    if (receiptRecord == null) {
      throw Exception('Receipt data not found for receipt number: $receiptNo');
    }

    // Get customer data - use 'code' column
    final customer = await (_database
        .select(_database.customer)
        ..where((c) => c.code.equals(customerId))
        ..limit(1))
        .getSingleOrNull();

    if (customer == null) {
      throw Exception('Customer data not found for ID: $customerId');
    }

    // Convert cheques to template format
    final templateCheques = payment.cheques
        .map(
          (c) => receipt_models.ChequeInfo(
            chequeNo: c.chequeNo,
            amount: c.amount,
            bank: c.bank,
            branch: c.branch,
            accountNo: c.accountNo,
            chequeDate: c.chequeDate?.toIso8601String().split('T')[0] ?? '',
          ),
        )
        .toList();

    // Create receipt data
    final receiptData = receipt_models.ReceiptData(
      receiptType: 'COLLECTION',
      referenceNo: receiptNo.toString(),
      date: receiptRecord.date ?? DateTime.now().toIso8601String().split('T')[0],
      time: DateTime.now().toString().split(' ')[1].substring(0, 8),
      agreementNo: receiptRecord.agreementNo ?? '',
      customerName: customer.name,
      customerAddress: customer.address ?? '',
      itemName: 'Collection Payment',
      totalOutstanding: receiptRecord.amount ?? 0.0,
      paidAmount: payment.total,
      amountInWords: _convertToWords(payment.total),
      balance: (receiptRecord.amount ?? 0.0) - payment.total,
      operator: 'OPERATOR', // Get from user session
      paymentBreakdown: receipt_models.PaymentBreakdown(
        cashAmount: payment.cashAmount,
        chequeAmount: payment.totalChequeAmount,
        creditAmount: payment.creditAmount,
        cheques: templateCheques,
        paymentType: _determineCollectionPaymentType(payment),
      ),
      companyInfo: receipt_models.CompanyInfo(
        name: 'SUNMAL TEXTILES (PVT) LTD',
        address: 'No. 1260, Galle Road, Mount Lavinia',
        telephone: '011-2739282',
      ),
    );

    return _templateService.generateReceipt(receiptData);
  }

  receipt_models.PaymentType _determinePaymentType(payment_models.PaymentData payment) {
    final hasCash = payment.cashAmount > 0;
    final hasCheques = payment.cheques.isNotEmpty;
    final hasCredit = payment.creditAmount > 0;

    if (hasCash && hasCheques) return receipt_models.PaymentType.mixed;
    if (hasCash && !hasCheques && !hasCredit) return receipt_models.PaymentType.cash;
    if (!hasCash && hasCheques && !hasCredit) return receipt_models.PaymentType.cheque;
    if (hasCredit) return receipt_models.PaymentType.credit;

    return receipt_models.PaymentType.cash; // Default
  }

  receipt_models.PaymentType _determineCollectionPaymentType(
      payment_models.PaymentData payment) {
    final hasCash = payment.cashAmount > 0;
    final hasCheques = payment.cheques.isNotEmpty;

    if (hasCash && hasCheques) return receipt_models.PaymentType.mixed;
    if (hasCash && !hasCheques) return receipt_models.PaymentType.cash;
    if (!hasCash && hasCheques) return receipt_models.PaymentType.cheque;

    return receipt_models.PaymentType.cash; // Default
  }

  String _convertToWords(double amount) {
    // Basic number to words conversion - you can expand this as needed
    final rupees = amount.floor();
    final cents = ((amount - rupees) * 100).round();
    
    if (cents > 0) {
      return '${_numberToWords(rupees)} Rupees and ${_numberToWords(cents)} Cents Only';
    } else {
      return '${_numberToWords(rupees)} Rupees Only';
    }
  }

  String _numberToWords(int number) {
    // Basic implementation - you can expand this for larger numbers
    final ones = [
      '', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine',
      'Ten', 'Eleven', 'Twelve', 'Thirteen', 'Fourteen', 'Fifteen', 'Sixteen',
      'Seventeen', 'Eighteen', 'Nineteen'
    ];
    
    final tens = [
      '', '', 'Twenty', 'Thirty', 'Forty', 'Fifty', 'Sixty', 'Seventy', 'Eighty', 'Ninety'
    ];

    if (number == 0) return 'Zero';
    if (number < 20) return ones[number];
    if (number < 100) {
      return '${tens[number ~/ 10]}${number % 10 > 0 ? ' ${ones[number % 10]}' : ''}';
    }
    if (number < 1000) {
      return '${ones[number ~/ 100]} Hundred${number % 100 > 0 ? ' ${_numberToWords(number % 100)}' : ''}';
    }
    
    // For larger numbers, you can expand this logic
    return number.toString(); // Fallback to numeric representation
  }
}
