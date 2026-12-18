import 'package:drift/drift.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/services/day_end_status_service.dart';
import 'package:mobile_sales_app/core/services/number_generator_service.dart';
import 'package:mobile_sales_app/core/utils/currency_rounding.dart';
import 'package:mobile_sales_app/business_logic/models/sale_receipt_request.dart';
import 'package:mobile_sales_app/data/remote/sales_receipt_remote_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReceiptRepository {
  final AppDatabase _database;
  final NumberGeneratorService _numberGenerator;
  final SalesReceiptRemoteDataSource _remote;
  final Logger _logger = Logger();

  ReceiptRepository(this._database, {SalesReceiptRemoteDataSource? remote})
    : _numberGenerator = NumberGeneratorService(_database),
      _remote = remote ?? ApiSalesReceiptRemoteDataSource();

  Future<Map<String, dynamic>> saveReceipt({
    required String customerId,
    required String customerName,
    required String mobRef,
    required double cashAmount,
    required List<ChequeDetailsData> cheques,
    required double outstandingAmount,
    required double paidAmount, // Actual paid amount (flexible)
    required double latitude,
    required double longitude,
  }) async {
    // Use database transaction to ensure atomicity
    final result = await _database.transaction(() async {
      try {
        // Generate receipt number and nno using NumberGeneratorService
        final receiptNo = await _numberGenerator.generateReceiptNumber();
        final nno = await _numberGenerator.generateReceiptNno();
        final sessionCode = await DayEndStatusService.getCurrentSessionCode();
        final now = DateTime.now();

        // Determine payment type - CASH, CHEQUE, or MIXED
        String payType;
        if (cheques.isNotEmpty && cashAmount > 0) {
          // Mixed payment (cash + cheques) - NOW SUPPORTED
          payType = 'MIXED';
        } else if (cheques.isNotEmpty && cashAmount == 0) {
          // Pure cheque payment (multiple cheques allowed)
          payType = 'CHEQUE';
        } else if (cashAmount > 0 && cheques.isEmpty) {
          // Pure cash payment
          payType = 'CASH';
        } else {
          throw Exception('No payment method selected');
        }

        // Validate payment amount (must be > 0, but can be partial)
        if (paidAmount <= 0) {
          throw Exception('Payment amount must be greater than 0');
        }

        // Calculate remaining amount (can be negative for overpayment)
        final remainingAmount = outstandingAmount - paidAmount;

        _logger.d(
          'Inserting receipt: receiptNo=$receiptNo, nno=$nno, payType=$payType, cashAmount=$cashAmount, chequeCount=${cheques.length}',
        );

        // Save main receipt record - Updated to store cash and cheque amounts separately
        await _database
            .into(_database.receipt)
            .insert(
              ReceiptCompanion(
                receiptNo: Value(int.parse(receiptNo)),
                date: Value(
                  now.toIso8601String().split('T')[0],
                ), // YYYY-MM-DD format
                nno: Value(
                  nno,
                ), // Incremental number from NumberGeneratorService
                time: Value(
                  '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}',
                ),
                sesCode: Value(sessionCode),
                agreementNo: Value(mobRef),
                customerId: Value(customerId),
                amount: Value(round2(outstandingAmount)), // Original outstanding amount
                paidAmount: Value(round2(paidAmount)), // Actual paid amount (flexible)
                payType: Value(payType), // CASH, CHEQUE, or MIXED
                chequeAmount: Value(
                  round2(
                    cheques.fold<double>(
                      0.0,
                      (sum, cheque) => sum + (cheque.amount),
                    ),
                  ),
                ), // Total cheque amount cheques.fold<double>(0.0, (sum, cheque) => sum + (cheque.amount ?? 0.0))

                cashAmount: Value(round2(cashAmount)), // Cash amount
                latitude: Value(
                  latitude.toString(),
                ), // TODO: Add GPS coordinates if needed
                longitude: Value(
                  longitude.toString(),
                ), // TODO: Add GPS coordinates if needed
                status: Value('1'),
                isUpload: const Value(false),
              ),
            );

        // Save cheque details to separate ChequeDetails table if cheques exist
        if (cheques.isNotEmpty) {
          for (final cheque in cheques) {
            await _database
                .into(_database.chequeDetails)
                .insert(
                  ChequeDetailsCompanion(
                    slNo: Value(
                      receiptNo,
                    ), // Link to receipt using receipt number
                    customerCode: Value(customerId),
                    bank: Value(cheque.bank ?? ''),
                    branch: Value(cheque.branch ?? ''),
                    accNo: Value(cheque.accountNo ?? ''),
                    chqNo: Value(cheque.chequeNo),
                    chqDate: Value(
                      cheque.chequeDate?.toIso8601String().split('T')[0] ?? '',
                    ),
                    amount: Value(round2(cheque.amount)),
                    type: Value(cheque.type ?? ''),
                    isUpload: Value(false),
                  ),
                );
          }
        }

        _logger.i(
          'Receipt saved successfully: $receiptNo, Nno: $nno, PayType: $payType, PaidAmount: $paidAmount, CashAmount: $cashAmount, ChequeCount: ${cheques.length}',
        );

        return {
          'receiptNo': receiptNo,
          'nno': nno.toString(),
          'customerName': customerName,
          'payType': payType,
          'cashAmount': cashAmount,
          'chequeAmount': cheques.fold(
            0.0,
            (sum, cheque) => sum + (cheque.amount),
          ),
          'chequeCount': cheques.length,
          'remainingAmount': remainingAmount,
          'isOverpayment': remainingAmount < 0,
          'isPartialPayment': remainingAmount > 0,
          'isMixedPayment': payType == 'MIXED',
        };
      } catch (e) {
        _logger.e('Error saving receipt: $e');
        rethrow;
      }
    });
    try {
      await uploadReceipt(int.parse(result['receiptNo'].toString()));
      result['isUpload'] = true;
    } catch (e) {
      _logger.e('Receipt upload failed; keeping it pending: $e');
      result['isUpload'] = false;
    }
    return result;
  }

  Future<void> uploadReceipt(int receiptNo) async {
    final receipt =
        await (_database.select(_database.receipt)
          ..where((row) => row.receiptNo.equals(receiptNo))).getSingleOrNull();
    if (receipt == null) throw Exception('Receipt $receiptNo was not found');

    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? '';
    final user = await _database.getCurrentUserLogin(username);
    if (user == null || user.userId == null) {
      throw Exception('Logged-in user details were not found');
    }

    final customer = await _database.getCustomerByCode(
      receipt.customerId ?? '',
    );
    final paidAmount = receipt.paidAmount ?? 0;
    final amount = receipt.amount ?? 0;
    final request = SaleReceiptRequest(
      cluster: user.cluster ?? '',
      branch: user.branch ?? '',
      nno: receipt.nno ?? 0,
      invoiceNumber: receipt.agreementNo ?? '',
      customerCode: receipt.customerId ?? '',
      customerId: int.tryParse(receipt.customerId ?? '') ?? 0,
      customerName: customer?.name ?? '',
      date: receipt.date ?? '',
      amount: amount,
      balance: amount - paidAmount,
      paidAmount: paidAmount,
      cashAmount: receipt.cashAmount ?? 0,
      chequeAmount: receipt.chequeAmount ?? 0,
      officerCode: user.code,
      officerId: user.userId!,
      officerName: user.username,
      salesmanCode: user.code,
      salesmanId: user.userId!,
      salesmanName: user.username,
    );
    await _remote.saveReceipt(request);
    await (_database.update(_database.receipt)..where(
      (row) => row.receiptNo.equals(receiptNo),
    )).write(const ReceiptCompanion(isUpload: Value(true)));
  }

  Future<void> uploadPendingReceipts({
    void Function(String status)? onProgress,
  }) async {
    final pending = await (_database.select(_database.receipt)
      ..where((row) => row.isUpload.equals(false))).get();

    for (final receipt in pending) {
      try {
        onProgress?.call('Uploading receipt ${receipt.receiptNo}...');
        await uploadReceipt(receipt.receiptNo);
        onProgress?.call('Uploaded receipt ${receipt.receiptNo}');
      } catch (error) {
        _logger.e('Receipt ${receipt.receiptNo} upload failed: $error');
        onProgress?.call('Receipt ${receipt.receiptNo} failed: $error');
      }
    }
  }

  Future<int> getPendingReceiptsCount() async {
    final pending = await (_database.select(_database.receipt)
      ..where((row) => row.isUpload.equals(false))).get();
    return pending.length;
  }

  /// Get total paid amount for a specific customer agreement (mobRef)
  Future<Map<String, dynamic>> getPaymentSummary(String mobRef) async {
    try {
      // Get all receipts for this mobRef
      final receipts =
          await (_database.select(_database.receipt)
            ..where((tbl) => tbl.agreementNo.equals(mobRef))).get();

      if (receipts.isEmpty) {
        return {
          'totalPaid': 0.0,
          'paymentCount': 0,
          'lastPaymentDate': null,
          'payments': <Map<String, dynamic>>[],
        };
      }

      double totalPaid = 0.0;
      List<Map<String, dynamic>> payments = [];

      for (final receipt in receipts) {
        totalPaid += receipt.paidAmount ?? 0.0;

        // Get cheque details for this receipt if it's a cheque or mixed payment
        List<ChequeDetailsData> cheques = [];
        if (receipt.payType == 'CHEQUE' || receipt.payType == 'MIXED') {
          final chequeResults =
              await (_database.select(_database.chequeDetails)..where(
                (tbl) => tbl.slNo.equals(receipt.receiptNo.toString()),
              )).get();

          cheques =
              chequeResults
                  .map(
                    (cheque) => ChequeDetailsData(
                      chequeNo: cheque.chqNo,
                      amount: cheque.amount,
                      bank: cheque.bank,
                      branch: cheque.branch,
                      accountNo: cheque.accNo,
                      chequeDate: DateTime.tryParse(cheque.chqDate),
                      customerCode: cheque.customerCode,
                    ),
                  )
                  .toList();
        }

        payments.add({
          'receiptNo': receipt.receiptNo,
          'date': receipt.date,
          'time': receipt.time,
          'paidAmount': receipt.paidAmount ?? 0.0,
          'payType': receipt.payType,
          'cashAmount': receipt.cashAmount ?? 0.0,
          'chequeAmount': receipt.chequeAmount ?? 0.0,
          'cheques': cheques,
          'status': receipt.status,
        });
      }

      // Sort payments by receipt number (latest first)
      payments.sort(
        (a, b) => (b['receiptNo'] as int).compareTo(a['receiptNo'] as int),
      );

      return {
        'totalPaid': totalPaid,
        'paymentCount': payments.length,
        'lastPaymentDate': payments.isNotEmpty ? payments.first['date'] : null,
        'payments': payments,
      };
    } catch (e) {
      _logger.e('Error getting payment summary: $e');
      return {
        'totalPaid': 0.0,
        'paymentCount': 0,
        'lastPaymentDate': null,
        'payments': <Map<String, dynamic>>[],
      };
    }
  }

  /// Get payment history for a customer (for payment screen)
  Future<List<Map<String, dynamic>>> getPaymentHistory(String mobRef) async {
    try {
      final paymentSummary = await getPaymentSummary(mobRef);
      return List<Map<String, dynamic>>.from(paymentSummary['payments']);
    } catch (e) {
      _logger.e('Error getting payment history: $e');
      return [];
    }
  }

  /// Get receipt with cheque details
  Future<Map<String, dynamic>?> getReceiptWithDetails(String receiptNo) async {
    // Get main receipt
    final receipt =
        await (_database.select(_database.receipt)..where(
          (tbl) => tbl.receiptNo.equals(int.parse(receiptNo)),
        )).getSingleOrNull();

    if (receipt == null) return null;

    // Get cheque details if it's a cheque or mixed payment
    List<ChequeDetailsData> cheques = [];
    if (receipt.payType == 'CHEQUE' || receipt.payType == 'MIXED') {
      final chequeResults =
          await (_database.select(_database.chequeDetails)
            ..where((tbl) => tbl.slNo.equals(receiptNo))).get();

      // Convert to ChequeDetailsData
      cheques =
          chequeResults
              .map(
                (cheque) => ChequeDetailsData(
                  chequeNo: cheque.chqNo,
                  amount: cheque.amount,
                  bank: cheque.bank,
                  branch: cheque.branch,
                  accountNo: cheque.accNo,
                  chequeDate: DateTime.tryParse(cheque.chqDate),
                  customerCode: cheque.customerCode,
                ),
              )
              .toList();
    }

    return {'receipt': receipt, 'cheques': cheques};
  }

  /// Get all receipts with pagination
  Future<List<ReceiptData>> getReceipts({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
  }) async {
    var query = _database.select(_database.receipt);

    if (searchQuery != null && searchQuery.isNotEmpty) {
      final searchTerm = '%${searchQuery.toLowerCase()}%';
      query =
          query..where(
            (tbl) =>
                tbl.customerId.lower().like(searchTerm) |
                tbl.agreementNo.lower().like(searchTerm) |
                tbl.receiptNo.cast<String>().like(searchTerm),
          );
    }

    query =
        query
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.receiptNo)])
          ..limit(limit, offset: offset);

    return await query.get();
  }
}
