import 'package:drift/drift.dart';
import 'package:mobile_sales_app/business_logic/models/payment.dart'
    as payment_models;
import 'package:mobile_sales_app/business_logic/models/printer_config.dart';
import 'package:mobile_sales_app/business_logic/models/receipt_template_models.dart'
    as receipt_models;
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/services/receipt_template_service.dart';
import 'package:mobile_sales_app/core/utils/amount_to_words.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReceiptTemplateRepository {
  final AppDatabase _database;
  final ReceiptTemplateService _templateService;

  ReceiptTemplateRepository(this._database, this._templateService);

  Future<({
    TSLSumData salesSummary,
    CustomerData customer,
    List<receipt_models.ReceiptLineItem> items,
    String itemNames,
    receipt_models.CompanyInfo companyInfo,
    ({String operatorName, String? branchName}) operatorInfo,
  })> _loadSalesBase({
    required String salesNo,
    required String customerCode,
    required SavedPrinterConfig printerConfig,
  }) async {
    final salesSummary =
        await (_database.select(_database.tSLSum)
              ..where((t) => t.slNo.equals(salesNo))
              ..limit(1))
            .getSingleOrNull();

    if (salesSummary == null) {
      throw Exception('Sales data not found for sales number: $salesNo');
    }

    final customer =
        await (_database.select(_database.customer)
              ..where((c) => c.code.equals(customerCode))
              ..limit(1))
            .getSingleOrNull();

    if (customer == null) {
      throw Exception('Customer data not found for code: $customerCode');
    }

    final salesDetails =
        await (_database.select(_database.tSLSalesDetail)
              ..where((d) => d.slNo.equals(salesNo)))
            .get();

    final items =
        salesDetails.map((detail) {
          final isRet = detail.isReturn;
          final qty =
              isRet
                  ? (detail.returnQty?.toDouble() ?? detail.qty ?? 0.0)
                  : (detail.qty ?? 0.0);
          final unitPrice = detail.salesPrice ?? detail.maxPrice ?? 0.0;
          final lineTotal = qty * unitPrice;
          return receipt_models.ReceiptLineItem(
            code: detail.itemCode,
            description:
                (detail.description != null &&
                        detail.description!.trim().isNotEmpty)
                    ? detail.description!.trim()
                    : detail.itemCode,
            qty: qty,
            unitPrice: unitPrice,
            lineTotal: lineTotal,
            freeQty: detail.freeQty ?? 0.0,
            isReturn: isRet,
          );
        }).toList();

    final itemNames = items
        .map((item) => '${item.description} (${item.qty.toStringAsFixed(0)})')
        .join('\n');

    final companyInfo = await _loadCompanyInfo(printerConfig);
    final operatorInfo = await _loadOperatorInfo(
      fallbackOperator: salesSummary.operator,
    );

    return (
      salesSummary: salesSummary,
      customer: customer,
      items: items,
      itemNames: itemNames,
      companyInfo: companyInfo,
      operatorInfo: operatorInfo,
    );
  }

  Future<({receipt_models.ReceiptData data, String preview})>
  generateSalesReceipt({
    required String salesNo,
    required String invoiceNo,
    required String customerCode,
    required payment_models.PaymentData payment,
    SavedPrinterConfig printerConfig = const SavedPrinterConfig(),
  }) async {
    final base = await _loadSalesBase(
      salesNo: salesNo,
      customerCode: customerCode,
      printerConfig: printerConfig,
    );

    final templateCheques =
        payment.cheques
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

    final paidAmount = payment.cashAmount + payment.totalChequeAmount;
    final balanceDue =
        (base.salesSummary.netAmount - paidAmount).clamp(0.0, double.infinity);

    final receiptData = receipt_models.ReceiptData(
      receiptType: 'SALES',
      referenceNo: invoiceNo,
      date: base.salesSummary.slDate,
      time: DateTime.now().toString().split(' ')[1].substring(0, 8),
      agreementNo: salesNo,
      customerName: base.customer.name,
      customerAddress: base.customer.address ?? '',
      customerPhone: base.customer.telephone,
      itemName: base.itemNames,
      items: base.items,
      grossAmount: base.salesSummary.totAmount,
      discountAmount: base.salesSummary.discountAmount ?? 0.0,
      returnTotal: base.salesSummary.returnTotal ?? 0.0,
      totalOutstanding: base.salesSummary.netAmount,
      paidAmount: paidAmount,
      amountInWords: convertAmountToWords(
        paidAmount > 0 ? paidAmount : base.salesSummary.netAmount,
      ),
      balance: balanceDue,
      operator: base.operatorInfo.operatorName,
      branchName: base.operatorInfo.branchName,
      paymentBreakdown: receipt_models.PaymentBreakdown(
        cashAmount: payment.cashAmount,
        chequeAmount: payment.totalChequeAmount,
        creditAmount: payment.creditAmount,
        cheques: templateCheques,
        paymentType: _determinePaymentType(payment),
      ),
      companyInfo: base.companyInfo,
    );

    final preview = _templateService.generateReceipt(
      receiptData,
      receiptWidth: printerConfig.paperSize.charsPerLine,
    );

    return (data: receiptData, preview: preview);
  }

  /// Generate a Sales Order slip (without Cash/Cheque payment breakdown).
  Future<({receipt_models.ReceiptData data, String preview})>
  generateSalesOrderReceipt({
    required String salesNo,
    required String customerCode,
    SavedPrinterConfig printerConfig = const SavedPrinterConfig(),
  }) async {
    final base = await _loadSalesBase(
      salesNo: salesNo,
      customerCode: customerCode,
      printerConfig: printerConfig,
    );

    final receiptData = receipt_models.ReceiptData(
      receiptType: 'ORDER',
      referenceNo: salesNo,
      date: base.salesSummary.slDate,
      time: DateTime.now().toString().split(' ')[1].substring(0, 8),
      agreementNo: '',
      customerName: base.customer.name,
      customerAddress: base.customer.address ?? '',
      customerPhone: base.customer.telephone,
      itemName: base.itemNames,
      items: base.items,
      grossAmount: base.salesSummary.totAmount,
      discountAmount: base.salesSummary.discountAmount ?? 0.0,
      returnTotal: base.salesSummary.returnTotal ?? 0.0,
      totalOutstanding: base.salesSummary.netAmount,
      paidAmount: 0.0,
      amountInWords: convertAmountToWords(base.salesSummary.netAmount),
      balance: base.salesSummary.netAmount,
      operator: base.operatorInfo.operatorName,
      branchName: base.operatorInfo.branchName,
      paymentBreakdown: const receipt_models.PaymentBreakdown(
        cashAmount: 0.0,
        chequeAmount: 0.0,
        creditAmount: 0.0,
        cheques: [],
        paymentType: receipt_models.PaymentType.credit,
      ),
      companyInfo: base.companyInfo,
    );

    final preview = _templateService.generateReceipt(
      receiptData,
      receiptWidth: printerConfig.paperSize.charsPerLine,
    );

    return (data: receiptData, preview: preview);
  }

  Future<({receipt_models.ReceiptData data, String preview})>
  generateCollectionReceipt({
    required int receiptNo,
    required String customerId,
    required payment_models.PaymentData payment,
    SavedPrinterConfig printerConfig = const SavedPrinterConfig(),
    bool isDuplicate = false,
  }) async {
    final receiptRecord =
        await (_database.select(_database.receipt)
              ..where((t) => t.receiptNo.equals(receiptNo))
              ..limit(1))
            .getSingleOrNull();

    if (receiptRecord == null) {
      throw Exception('Receipt data not found for receipt number: $receiptNo');
    }

    final customer =
        await (_database.select(_database.customer)
              ..where((c) => c.code.equals(customerId))
              ..limit(1))
            .getSingleOrNull();

    final templateCheques =
        payment.cheques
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

    final companyInfo = await _loadCompanyInfo(printerConfig);
    final operatorInfo = await _loadOperatorInfo();

    final outstanding = receiptRecord.amount ?? 0.0;
    final balanceDue = (outstanding - payment.total).clamp(0.0, double.infinity);

    final receiptData = receipt_models.ReceiptData(
      receiptType: 'COLLECTION',
      referenceNo: receiptNo.toString(),
      date:
          receiptRecord.date ?? DateTime.now().toIso8601String().split('T')[0],
      time:
          receiptRecord.time ??
          DateTime.now().toString().split(' ')[1].substring(0, 8),
      agreementNo: receiptRecord.agreementNo ?? '',
      customerName: customer?.name ?? customerId,
      customerAddress: customer?.address ?? '',
      customerPhone: customer?.telephone,
      itemName: 'Collection Payment',
      totalOutstanding: outstanding,
      paidAmount: payment.total,
      amountInWords: convertAmountToWords(payment.total),
      balance: balanceDue,
      operator: operatorInfo.operatorName,
      branchName: operatorInfo.branchName,
      paymentBreakdown: receipt_models.PaymentBreakdown(
        cashAmount: payment.cashAmount,
        chequeAmount: payment.totalChequeAmount,
        creditAmount: payment.creditAmount,
        cheques: templateCheques,
        paymentType: _determineCollectionPaymentType(payment),
      ),
      companyInfo: companyInfo,
      isDuplicate: isDuplicate,
    );

    final preview = _templateService.generateReceipt(
      receiptData,
      receiptWidth: printerConfig.paperSize.charsPerLine,
    );

    return (data: receiptData, preview: preview);
  }

  /// Rebuilds a historical collection receipt from local Drift DB for reprinting.
  Future<({receipt_models.ReceiptData data, String preview})>
  loadCollectionReceiptForReprint({
    required int receiptNo,
    String? fallbackCustomerName,
    String? fallbackCustomerAddress,
    String? fallbackCustomerPhone,
    SavedPrinterConfig printerConfig = const SavedPrinterConfig(),
  }) async {
    final receiptRecord =
        await (_database.select(_database.receipt)
              ..where((t) => t.receiptNo.equals(receiptNo))
              ..limit(1))
            .getSingleOrNull();

    if (receiptRecord == null) {
      throw Exception('Receipt #$receiptNo was not found in local records.');
    }

    final customerId = receiptRecord.customerId ?? '';
    final customer =
        customerId.isNotEmpty
            ? await (_database.select(_database.customer)
                  ..where((c) => c.code.equals(customerId))
                  ..limit(1))
                .getSingleOrNull()
            : null;

    // Load cheques linked to this receipt (stored with slNo = receiptNo.toString())
    final chequeRows =
        await (_database.select(_database.chequeDetails)
              ..where((c) => c.slNo.equals(receiptNo.toString())))
            .get();

    final cheques =
        chequeRows
            .map(
              (c) => receipt_models.ChequeInfo(
                chequeNo: c.chqNo,
                amount: c.amount,
                bank: c.bank,
                branch: c.branch,
                accountNo: c.accNo,
                chequeDate: c.chqDate,
              ),
            )
            .toList();

    final cashAmount = receiptRecord.cashAmount ?? 0.0;
    final chequeAmount = receiptRecord.chequeAmount ?? 0.0;
    final paidAmount = receiptRecord.paidAmount ?? (cashAmount + chequeAmount);
    final outstanding = receiptRecord.amount ?? paidAmount;
    final balanceDue = (outstanding - paidAmount).clamp(0.0, double.infinity);

    final paymentType =
        (cashAmount > 0 && chequeAmount > 0)
            ? receipt_models.PaymentType.mixed
            : (chequeAmount > 0
                ? receipt_models.PaymentType.cheque
                : receipt_models.PaymentType.cash);

    final companyInfo = await _loadCompanyInfo(printerConfig);
    final operatorInfo = await _loadOperatorInfo();

    final receiptData = receipt_models.ReceiptData(
      receiptType: 'COLLECTION',
      referenceNo: receiptNo.toString(),
      date: receiptRecord.date ?? '',
      time: receiptRecord.time ?? '',
      agreementNo: receiptRecord.agreementNo ?? '',
      customerName: customer?.name ?? fallbackCustomerName ?? customerId,
      customerAddress: customer?.address ?? fallbackCustomerAddress ?? '',
      customerPhone: customer?.telephone ?? fallbackCustomerPhone,
      itemName: 'Collection Payment',
      totalOutstanding: outstanding,
      paidAmount: paidAmount,
      amountInWords: convertAmountToWords(paidAmount),
      balance: balanceDue,
      operator: operatorInfo.operatorName,
      branchName: operatorInfo.branchName,
      paymentBreakdown: receipt_models.PaymentBreakdown(
        cashAmount: cashAmount,
        chequeAmount: chequeAmount,
        creditAmount: 0.0,
        cheques: cheques,
        paymentType: paymentType,
      ),
      companyInfo: companyInfo,
      isDuplicate: true,
    );

    final preview = _templateService.generateReceipt(
      receiptData,
      receiptWidth: printerConfig.paperSize.charsPerLine,
    );

    return (data: receiptData, preview: preview);
  }

  /// Fetches saved Sales Orders from local Drift DB, newest first.
  Future<List<SalesOrderHistoryItem>> getSalesOrderHistory({
    String query = '',
  }) async {
    final orders =
        await (_database.select(_database.tSLSum)
              ..where((t) => t.invNo.equals(''))
              ..orderBy([(t) => OrderingTerm.desc(t.indexNo)]))
            .get();

    final customers = await _database.select(_database.customer).get();
    final customerMap = {for (final c in customers) c.code: c};

    final q = query.trim().toLowerCase();
    final results = <SalesOrderHistoryItem>[];
    for (final order in orders) {
      final customer = customerMap[order.customerCode];
      final customerName = customer?.name ?? order.customerCode;
      if (q.isNotEmpty &&
          !order.slNo.toLowerCase().contains(q) &&
          !customerName.toLowerCase().contains(q) &&
          !order.customerCode.toLowerCase().contains(q)) {
        continue;
      }
      results.add(
        SalesOrderHistoryItem(
          salesNo: order.slNo,
          customerCode: order.customerCode,
          customerName: customerName,
          date: order.slDate,
          netAmount: order.netAmount,
          isUploaded: order.isUpload,
        ),
      );
    }
    return results;
  }

  /// Fetches saved Collection Receipts from local Drift DB, newest first.
  Future<List<CollectionReceiptHistoryItem>> getCollectionReceiptHistory({
    String query = '',
  }) async {
    final receipts =
        await (_database.select(_database.receipt)
              ..orderBy([(t) => OrderingTerm.desc(t.receiptNo)]))
            .get();

    final customers = await _database.select(_database.customer).get();
    final customerMap = {for (final c in customers) c.code: c};

    final q = query.trim().toLowerCase();
    final results = <CollectionReceiptHistoryItem>[];
    for (final r in receipts) {
      final customerId = r.customerId ?? '';
      final customer = customerMap[customerId];
      final customerName = customer?.name ?? customerId;
      final receiptNoStr = r.receiptNo.toString();

      if (q.isNotEmpty &&
          !receiptNoStr.toLowerCase().contains(q) &&
          !customerName.toLowerCase().contains(q) &&
          !(r.agreementNo ?? '').toLowerCase().contains(q)) {
        continue;
      }

      results.add(
        CollectionReceiptHistoryItem(
          receiptNo: r.receiptNo,
          customerId: customerId,
          customerName: customerName,
          agreementNo: r.agreementNo ?? '',
          date: r.date ?? '',
          time: r.time ?? '',
          payType: r.payType ?? 'CASH',
          paidAmount: r.paidAmount ?? 0.0,
          isUploaded: r.isUpload,
        ),
      );
    }
    return results;
  }

  Future<receipt_models.CompanyInfo> _loadCompanyInfo(
    SavedPrinterConfig printerConfig,
  ) async {
    String companyName = 'NELSONS';
    try {
      final companies = await _database.companyDao.getAllCompanies();
      if (companies.isNotEmpty && companies.first.name.trim().isNotEmpty) {
        companyName = companies.first.name.trim();
      }
    } catch (_) {
      // Fallback to NELSONS
    }

    return receipt_models.CompanyInfo(
      name: companyName,
      address: printerConfig.companyAddress.trim(),
      telephone: printerConfig.companyPhone.trim(),
    );
  }

  Future<({String operatorName, String? branchName})> _loadOperatorInfo({
    String? fallbackOperator,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final username = prefs.getString('username') ?? '';
      if (username.isNotEmpty) {
        final login = await _database.getCurrentUserLogin(username);
        if (login != null) {
          return (
            operatorName: login.username,
            branchName: login.branch,
          );
        }
        return (operatorName: username, branchName: null);
      }
    } catch (_) {
      // Ignore and use fallback
    }
    return (
      operatorName:
          (fallbackOperator != null && fallbackOperator.trim().isNotEmpty)
              ? fallbackOperator.trim()
              : 'OPERATOR',
      branchName: null,
    );
  }

  receipt_models.PaymentType _determinePaymentType(
    payment_models.PaymentData payment,
  ) {
    final hasCash = payment.cashAmount > 0;
    final hasCheques = payment.cheques.isNotEmpty;
    final hasCredit = payment.creditAmount > 0;

    if (hasCredit) return receipt_models.PaymentType.credit;
    if (hasCash && hasCheques) return receipt_models.PaymentType.mixed;
    if (hasCheques) return receipt_models.PaymentType.cheque;
    return receipt_models.PaymentType.cash;
  }

  receipt_models.PaymentType _determineCollectionPaymentType(
    payment_models.PaymentData payment,
  ) {
    final hasCash = payment.cashAmount > 0;
    final hasCheques = payment.cheques.isNotEmpty;

    if (hasCash && hasCheques) return receipt_models.PaymentType.mixed;
    if (hasCheques) return receipt_models.PaymentType.cheque;
    return receipt_models.PaymentType.cash;
  }

  /// Converts a rupee amount into clean English words (supports up to billions).
  static String convertAmountToWords(double amount) =>
      AmountToWords.convert(amount);
}

class SalesOrderHistoryItem {
  final String salesNo;
  final String customerCode;
  final String customerName;
  final String date;
  final double netAmount;
  final bool isUploaded;

  const SalesOrderHistoryItem({
    required this.salesNo,
    required this.customerCode,
    required this.customerName,
    required this.date,
    required this.netAmount,
    required this.isUploaded,
  });
}

class CollectionReceiptHistoryItem {
  final int receiptNo;
  final String customerId;
  final String customerName;
  final String agreementNo;
  final String date;
  final String time;
  final String payType;
  final double paidAmount;
  final bool isUploaded;

  const CollectionReceiptHistoryItem({
    required this.receiptNo,
    required this.customerId,
    required this.customerName,
    required this.agreementNo,
    required this.date,
    required this.time,
    required this.payType,
    required this.paidAmount,
    required this.isUploaded,
  });
}
