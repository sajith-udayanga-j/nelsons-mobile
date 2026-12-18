import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';
import 'package:mobile_sales_app/business_logic/models/payment.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/services/number_generator_service.dart';
import 'package:mobile_sales_app/core/utils/currency_rounding.dart';
import 'package:mobile_sales_app/core/utils/date_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PaymentRepository {
  final AppDatabase db;
  final NumberGeneratorService numberGenerator;

  PaymentRepository(this.db) : numberGenerator = NumberGeneratorService(db);

  Future<Map<String, String>> saveInvoiceAndPayment({
    required PaymentData payment,
    required SalesState salesState,
    required String customerCode,
    required double latitude,
    required double longitude,
  }) async {
    // Generate invoice and sales numbers
    final numbers = await numberGenerator.generateSalesAndInvoiceNumbers();
    final invoiceNo = numbers['invoiceNo']!;
    final salesNo = numbers['salesNo']!;

    // Format date as yyyy-mm-dd
    final now = DateTime.now();
    // final formattedDate = DateTime(now.year, now.month, now.day);
    final formattedDate = DateFormat('yyyy-MM-dd').format(now); // "2025-10-07"

    // Get user details from SharedPreferences and database
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? '';

    // Get user login details from database
    final userLogin = await db.getCurrentUserLogin(username);
    if (userLogin == null) {
      throw Exception('User login data not found');
    }

    // Get store code from m_store table
    final storeQuery = await db.select(db.store).get();
    final storeCode = storeQuery.isNotEmpty ? storeQuery.first.code : '';

    // Get discount type from salesState instead of determining it here
    final discountType = salesState.discountType;

    // Save to TSLSumTemp first (removed individual cheque fields)
    await db
        .into(db.tSLSumTemp)
        .insert(
          TSLSumTempCompanion(
            slNo: Value(salesNo),
            slDate: Value(formattedDate),
            invNo: Value(invoiceNo),
            totAmount: Value(round2(salesState.totalAmount)),
            netAmount: Value(round2(salesState.finalAmount)),
            cashAmount: Value(round2(payment.cashAmount)),
            chqAmount: Value(round2(payment.totalChequeAmount)), // Total of all cheques
            creditAmount: Value(round2(payment.creditAmount)),
            discountAmount: Value(round2(salesState.overallDiscount)),
            discountType: Value(discountType),
            customerCode: Value(customerCode),
            isUpload: Value(false),
            returnTotal: Value(round2(salesState.totalReturnAmount)),
            operator: Value(userLogin.code),
            storeCode: Value(storeCode),
            status: Value('Active'),
            cl: Value(userLogin.cluster ?? ''),
            bc: Value(userLogin.branch ?? ''),
            latitude: Value(latitude.toString()),
            longitude: Value(longitude.toString()),
            refNo: Value(''),
          ),
        );

    

    // Save cheque details to ChequeDetails table
    for (final cheque in payment.cheques) {
      Logger().i('Cheque Date: ${cheque.chequeDate}');
      final formattedDate = DateUtils.formatYMD(cheque.chequeDate ?? DateTime.now());
      await db
          .into(db.chequeDetails)
          .insert(
            ChequeDetailsCompanion(
              slNo: Value(salesNo),
              customerCode: Value(customerCode),
              bank: Value(cheque.bank ?? ''),
              branch: Value(cheque.branch ?? ''),
              accNo: Value(cheque.accountNo ?? ''),
              chqNo: Value(cheque.chequeNo),
              chqDate: Value(formattedDate),
              amount: Value(round2(cheque.amount)),
            ),
          );
    }

    // Save to TSLSalesDetailTemp
    for (final cartItem in salesState.cartItems) {
      Logger().i('Saving cart item to temp: ${cartItem.item.code}, Qty: ${cartItem.quantity}');
      Logger().i('Cart item JSON: ${cartItem.toJson()}');
      await db
          .into(db.tSLSalesDetailTemp)
          .insert(
            TSLSalesDetailTempCompanion(
              slNo: Value(salesNo),
              itemCode: Value(cartItem.item.code),
              storeCode: Value(storeCode), // Use the same store code
              description: Value(cartItem.item.name),
              batchNo: Value(cartItem.item.batchNo),
              salesPrice: Value(cartItem.item.maxPrice),
              maxPrice: Value(cartItem.item.maxPrice),
              qty: Value(cartItem.quantity.toDouble()),
              status: Value('Active'),
              isUpload: Value(false),
              isReturn: Value(cartItem.returnQuantity > 0),
              isFree: Value(cartItem.freeQty > 0),
              freeQty: Value(cartItem.freeQty.toDouble()),
              returnQty: Value(cartItem.returnQuantity),
              freeItem: Value(''), // Set default free item
              returnReason: Value(cartItem.returnReason ?? ''),
            ),
          );
    }

    return {'invoiceNo': invoiceNo, 'salesNo': salesNo};
  }

  /// Move data from temp tables to main tables after payment confirmation
  Future<void> confirmPayment({
    required String salesNo,
    required String invoiceNo,
  }) async {
    await db.transaction(() async {
      // Move from TSLSumTemp to TSLSum
      final tempSummary =
          await (db.select(db.tSLSumTemp)
            ..where((tbl) => tbl.slNo.equals(salesNo))).getSingle();

      await db
          .into(db.tSLSum)
          .insert(
            TSLSumCompanion(
              slNo: Value(tempSummary.slNo),
              slDate: Value(tempSummary.slDate),
              invNo: Value(tempSummary.invNo),
              totAmount: Value(tempSummary.totAmount),
              netAmount: Value(tempSummary.netAmount),
              returnTotal: Value(tempSummary.returnTotal),
              cashAmount: Value(tempSummary.cashAmount),
              chqAmount: Value(
                tempSummary.chqAmount,
              ), // This is now total of all cheques
              creditAmount: Value(tempSummary.creditAmount),
              discountAmount: Value(tempSummary.discountAmount),
              discountType: Value(tempSummary.discountType),
              customerCode: Value(tempSummary.customerCode),
              status: Value(tempSummary.status),
              isUpload: Value(tempSummary.isUpload),
              operator: Value(tempSummary.operator),
              cl: Value(tempSummary.cl),
              bc: Value(tempSummary.bc),
              storeCode: Value(tempSummary.storeCode),
              latitude: Value(tempSummary.latitude),
              longitude: Value(tempSummary.longitude),
              refNo: Value(tempSummary.refNo),
            ),
          );

      // Cheque details are already in the main table, no need to move them

      // Move from TSLSalesDetailTemp to TSLSalesDetail
      final tempDetails =
          await (db.select(db.tSLSalesDetailTemp)
            ..where((tbl) => tbl.slNo.equals(salesNo))).get();

      for (final detail in tempDetails) {
        await db
            .into(db.tSLSalesDetail)
            .insert(
              TSLSalesDetailCompanion(
                slNo: Value(detail.slNo),
                itemCode: Value(detail.itemCode),
                storeCode: Value(detail.storeCode),
                description: Value(detail.description),
                batchNo: Value(detail.batchNo),
                salesPrice: Value(detail.salesPrice),
                maxPrice: Value(detail.maxPrice),
                qty: Value(detail.qty),
                status: Value(detail.status),
                isUpload: Value(detail.isUpload),
                isReturn: Value(detail.isReturn),
                isFree: Value(detail.isFree),
                freeQty: Value(detail.freeQty),
                freeItem: Value(detail.freeItem),
                returnQty: Value(detail.returnQty),
                returnReason: Value(detail.returnReason),
              ),
            );

        // Enhanced item movement logic using display names
        double qin = 0;
        double qout = detail.qty ?? 0;

        if (detail.returnQty != null && detail.returnQty! > 0) {
          final returnReason = detail.returnReason ?? '';

          // Use display names instead of enum values
          if (returnReason == 'Damaged/Expired') {
            // For damaged/expired returns, do not add to stock
            qin = 0;
          } else {
            // For market returns and other types, add to stock
            qin = detail.returnQty!.toDouble();
          }
        }

        // Record item movement
        await db
            .into(db.itemMovement)
            .insert(
              ItemMovementCompanion(
                code: Value(detail.itemCode),
                batch: Value(detail.batchNo ?? ''),
                qin: Value(qin),
                qout: Value(qout),
                status: Value('Active'),
              ),
            );
      }

      // Clean up temp tables
      await (db.delete(db.tSLSumTemp)
        ..where((tbl) => tbl.slNo.equals(salesNo))).go();
      await (db.delete(db.tSLSalesDetailTemp)
        ..where((tbl) => tbl.slNo.equals(salesNo))).go();
    });
  }

  // Helper method to get cheques for a specific invoice
  Future<List<ChequeDetailsData>> getChequesForInvoice(String slNo) async {
    final result =
        await (db.select(db.chequeDetails)
          ..where((tbl) => tbl.slNo.equals(slNo))).get();

    return result
        .map(
          (row) => ChequeDetailsData(
            chequeNo: row.chqNo, // Drift uses chqNo, your model uses chequeNo
            amount: row.amount,
            bank: row.bank,
            branch: row.branch,
            accountNo: row.accNo,
            chequeDate: DateUtils.parseYMD(row.chqDate),
            customerCode: row.customerCode,
          ),
        )
        .toList();
  }
}
