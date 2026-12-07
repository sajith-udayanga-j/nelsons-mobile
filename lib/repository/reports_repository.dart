import 'package:drift/drift.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/report_models.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';

class ReportsRepository {
  final AppDatabase _database;
  final Logger _logger = Logger();

  ReportsRepository(this._database);

  /// Get sales summary for a specific date
  Future<SalesSummaryData> getSalesSummary({DateTime? date}) async {
    try {
      final targetDate = date ?? DateTime.now();
      final dateString =
          '${targetDate.year}-${targetDate.month.toString().padLeft(2, '0')}-${targetDate.day.toString().padLeft(2, '0')}';

      final salesSummary =
          await (_database.select(_database.tSLSum)
            ..where((tbl) => tbl.slDate.equals(dateString))).get();

      double totalSales = 0;
      double totalCash = 0;
      double totalCredit = 0;
      double totalCheque = 0;
      int invoiceCount = salesSummary.length;

      // Calculate totals from t_sl_sum
      for (final sale in salesSummary) {
        totalSales += sale.netAmount;
        totalCash += sale.cashAmount ?? 0;
        totalCredit += sale.creditAmount ?? 0;
        totalCheque += sale.chqAmount ?? 0;
      }

      // Get top products from t_sl_det (sales details)
      final topProducts = await _getTopProductsForDate(dateString, targetDate);

      return SalesSummaryData(
        date: dateString,
        totalSales: totalSales,
        totalCash: totalCash,
        totalCredit: totalCredit,
        totalCheque: totalCheque,
        invoiceCount: invoiceCount,
        topProducts: topProducts,
      );
    } catch (e) {
      _logger.e('Error getting sales summary: $e');
      rethrow;
    }
  }

  /// Get collection summary for a specific date
  Future<CollectionSummaryData> getCollectionSummary({DateTime? date}) async {
    try {
      final targetDate = date ?? DateTime.now();
      final dateString =
          '${targetDate.year}-${targetDate.month.toString().padLeft(2, '0')}-${targetDate.day.toString().padLeft(2, '0')}';

      // Get receipt data from receipt table for the date
      final receipts =
          await (_database.select(_database.receipt)
            ..where((tbl) => tbl.date.equals(dateString))).get();

      double totalCollected = 0;
      double cashCollected = 0;
      double chequeCollected = 0;
      int receiptCount = receipts.length;

      // Calculate totals from receipt table
      for (final receipt in receipts) {
        totalCollected += receipt.paidAmount ?? 0;
        cashCollected += receipt.cashAmount ?? 0;
        chequeCollected += receipt.chequeAmount ?? 0;
      }

      // Get top customer payments from receipt table
      final topPayments = await _getTopCustomerPaymentsForDate(dateString);

      return CollectionSummaryData(
        date: dateString,
        totalCollected: totalCollected,
        cashCollected: cashCollected,
        chequeCollected: chequeCollected,
        receiptCount: receiptCount,
        topPayments: topPayments,
      );
    } catch (e) {
      _logger.e('Error getting collection summary: $e');
      rethrow;
    }
  }

  /// Get current stock in hand using item movement logic
  Future<List<StockInHandData>> getStockInHand() async {
    try {
      // Get all items with available quantity (uses item movement logic)
      final itemsWithQty = await _database.getItemsWithAvailableQty(
        limit: 10000, // Get all items
        offset: 0,
      );

      final stockData = <StockInHandData>[];

      for (final itemData in itemsWithQty) {
        final item = itemData.item;
        final availableQty =
            itemData.availableQty; // <-- This is the calculated available stock

        // Calculate stock value using available quantity
        final stockValue = availableQty * (item.maxPrice ?? item.minPrice ?? 0);

        stockData.add(
          StockInHandData(
            productName: item.name,
            productCode: item.code,
            currentStock: availableQty, // <-- Use availableQty, not item.qty
            unitPrice: item.maxPrice ?? item.minPrice ?? 0,
            stockValue: stockValue.toDouble(),
            category: item.model ?? 'General',
          ),
        );
      }

      // Sort by stock value descending
      stockData.sort((a, b) => b.stockValue.compareTo(a.stockValue));

      return stockData;
    } catch (e) {
      _logger.e('Error getting stock in hand: $e');
      rethrow;
    }
  }

  /// Get sales summary for date range
  Future<List<SalesSummaryData>> getSalesSummaryRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final summaries = <SalesSummaryData>[];

      for (
        DateTime date = startDate;
        date.isBefore(endDate.add(const Duration(days: 1)));
        date = date.add(const Duration(days: 1))
      ) {
        final summary = await getSalesSummary(date: date);
        if (summary.totalSales > 0) {
          summaries.add(summary);
        }
      }

      return summaries;
    } catch (e) {
      _logger.e('Error getting sales summary range: $e');
      rethrow;
    }
  }

  /// Get collection summary for date range
  Future<List<CollectionSummaryData>> getCollectionSummaryRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final summaries = <CollectionSummaryData>[];

      for (
        DateTime date = startDate;
        date.isBefore(endDate.add(const Duration(days: 1)));
        date = date.add(const Duration(days: 1))
      ) {
        final summary = await getCollectionSummary(date: date);
        if (summary.totalCollected > 0) {
          summaries.add(summary);
        }
      }

      return summaries;
    } catch (e) {
      _logger.e('Error getting collection summary range: $e');
      rethrow;
    }
  }

  // Helper methods
  Future<List<ProductSalesItem>> _getTopProductsForDate(
    String dateString,
    DateTime targetDate,
  ) async {
    try {

      final query = _database.select(_database.tSLSalesDetail).join([
        innerJoin(
          _database.tSLSum,
          _database.tSLSum.slNo.equalsExp(_database.tSLSalesDetail.slNo),
        ),
      ])..where(_database.tSLSum.slDate.equals(dateString));

      final results = await query.get();

      // Group by item code and aggregate
      final Map<String, ProductSalesItem> productMap = {};

      for (final row in results) {
        final detail = row.readTable(_database.tSLSalesDetail);
        final itemCode = detail.itemCode;

        if (productMap.containsKey(itemCode)) {
          final existing = productMap[itemCode]!;
          productMap[itemCode] = ProductSalesItem(
            productName: existing.productName,
            productCode: existing.productCode,
            quantitySold: existing.quantitySold + (detail.qty ?? 0).toInt(),
            totalAmount:
                existing.totalAmount +
                ((detail.qty ?? 0) * (detail.salesPrice ?? 0)),
          );
        } else {
          productMap[itemCode] = ProductSalesItem(
            productName: detail.description ?? 'Unknown',
            productCode: itemCode,
            quantitySold: (detail.qty ?? 0).toInt(),
            totalAmount: (detail.qty ?? 0) * (detail.salesPrice ?? 0),
          );
        }
      }

      // Get top 10 by total amount
      final topProducts =
          productMap.values.toList()
            ..sort((a, b) => b.totalAmount.compareTo(a.totalAmount));

      return topProducts.take(10).toList();
    } catch (e) {
      _logger.e('Error getting top products: $e');
      return [];
    }
  }

  Future<List<CustomerPaymentItem>> _getTopCustomerPaymentsForDate(
    String date,
  ) async {
    try {
      // Get receipts from receipt table for the date, ordered by paid amount
      final receipts =
          await (_database.select(_database.receipt)
                ..where((tbl) => tbl.date.equals(date))
                ..orderBy([(tbl) => OrderingTerm.desc(tbl.paidAmount)])
                ..limit(10))
              .get();

      final topPayments = <CustomerPaymentItem>[];

      for (final receipt in receipts) {
        // Try to get customer name from arrears list
        String customerName = receipt.customerId ?? 'Unknown';

        if (receipt.customerId != null && receipt.customerId!.isNotEmpty) {
          final arrearsList =
              await (_database.select(_database.arrearsList)..where(
                (tbl) => tbl.customerId.equals(receipt.customerId!),
              )).get();

          if (arrearsList.isNotEmpty) {
            customerName =
                arrearsList.first.customerName ?? receipt.customerId!;
          }
        }

        topPayments.add(
          CustomerPaymentItem(
            customerName: customerName,
            customerId: receipt.customerId ?? '',
            amountPaid: receipt.paidAmount ?? 0,
            paymentType: receipt.payType ?? 'CASH',
          ),
        );
      }

      return topPayments;
    } catch (e) {
      _logger.e('Error getting top customer payments: $e');
      return [];
    }
  }
}
