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

  /// Get current stock in hand using item movement logic, optionally filtered by store.
  Future<List<StockInHandData>> getStockInHand({String? storeCode}) async {
    try {
      // Get all items with available quantity (uses item movement logic)
      final itemsWithQty = await _database.getItemsWithAvailableQty(
        limit: 10000, // Get all items
        offset: 0,
      );

      final stockData = <StockInHandData>[];

      for (final itemData in itemsWithQty) {
        final item = itemData.item;
        if (storeCode != null &&
            storeCode.isNotEmpty &&
            item.storeCode != storeCode) {
          continue;
        }
        final availableQty = itemData.availableQty;

        // Calculate stock value using available quantity
        final stockValue = availableQty * (item.maxPrice ?? item.minPrice ?? 0);

        stockData.add(
          StockInHandData(
            productName: item.name,
            productCode: item.code,
            currentStock: availableQty,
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

  /// Returns available stores from m_store and distinct item store codes.
  Future<List<({String code, String name})>> getAvailableStores() async {
    final storeMap = <String, String>{};
    final stores = await _database.select(_database.store).get();
    for (final s in stores) {
      if (s.code.isNotEmpty) {
        storeMap[s.code] =
            (s.description != null && s.description!.trim().isNotEmpty)
                ? s.description!.trim()
                : s.code;
      }
    }

    final items = await _database.select(_database.itemTable).get();
    for (final item in items) {
      final code = item.storeCode?.trim() ?? '';
      if (code.isNotEmpty && !storeMap.containsKey(code)) {
        storeMap[code] = code;
      }
    }

    final list =
        storeMap.entries
            .map((e) => (code: e.key, name: e.value))
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));
    return list;
  }

  /// Get aggregated sales summary across a date range, optionally filtered by customer.
  Future<SalesSummaryData> getSalesSummaryFiltered({
    required DateTime startDate,
    required DateTime endDate,
    String? customerCode,
  }) async {
    final startStr = _fmtDate(startDate);
    final endStr = _fmtDate(endDate);

    // Fetch all sales within date range (inclusive YYYY-MM-DD comparison)
    final allSalesInRange =
        await (_database.select(_database.tSLSum)..where(
          (tbl) =>
              tbl.slDate.isBiggerOrEqualValue(startStr) &
              tbl.slDate.isSmallerOrEqualValue(endStr),
        )).get();

    // Load customer names map once
    final customers = await _database.select(_database.customer).get();
    final customerNames = <String, String>{
      for (final c in customers) c.code: c.name,
    };

    // Build available customer filter options from all sales in the range
    final availableCustomerMap = <String, String>{};
    for (final s in allSalesInRange) {
      availableCustomerMap.putIfAbsent(
        s.customerCode,
        () => customerNames[s.customerCode] ?? s.customerCode,
      );
    }
    final availableCustomers =
        availableCustomerMap.entries
            .map((e) => CustomerFilterOption(code: e.key, name: e.value))
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));

    // Apply optional customer filter
    final filteredSales =
        (customerCode == null || customerCode.isEmpty)
            ? allSalesInRange
            : allSalesInRange
                .where((s) => s.customerCode == customerCode)
                .toList();

    final slNos = filteredSales.map((s) => s.slNo).toSet();
    final slNoToCustomer = <String, String>{
      for (final s in filteredSales) s.slNo: s.customerCode,
    };

    double totalSales = 0;
    double totalCash = 0;
    double totalCredit = 0;
    double totalCheque = 0;

    final custTotals = <String, ({
      int count,
      double total,
      double cash,
      double credit,
      double cheque,
    })>{};

    for (final s in filteredSales) {
      final cash = s.cashAmount ?? 0;
      final credit = s.creditAmount ?? 0;
      final cheque = s.chqAmount ?? 0;

      totalSales += s.netAmount;
      totalCash += cash;
      totalCredit += credit;
      totalCheque += cheque;

      final prev = custTotals[s.customerCode];
      custTotals[s.customerCode] = (
        count: (prev?.count ?? 0) + 1,
        total: (prev?.total ?? 0) + s.netAmount,
        cash: (prev?.cash ?? 0) + cash,
        credit: (prev?.credit ?? 0) + credit,
        cheque: (prev?.cheque ?? 0) + cheque,
      );
    }

    // Aggregate item-level details globally and per customer
    final productMap = <String, ProductSalesItem>{};
    final custProductMap = <String, Map<String, ProductSalesItem>>{};

    if (slNos.isNotEmpty) {
      final details =
          await (_database.select(_database.tSLSalesDetail)
            ..where((tbl) => tbl.slNo.isIn(slNos))).get();

      for (final d in details) {
        final qty = (d.qty ?? 0).toInt();
        final freeQty = (d.freeQty ?? 0).toInt();
        final amount = (d.qty ?? 0) * (d.salesPrice ?? 0);
        final desc = d.description ?? d.itemCode;

        final existing = productMap[d.itemCode];
        productMap[d.itemCode] = ProductSalesItem(
          productName: existing?.productName ?? desc,
          productCode: d.itemCode,
          quantitySold: (existing?.quantitySold ?? 0) + qty,
          freeQty: (existing?.freeQty ?? 0) + freeQty,
          totalAmount: (existing?.totalAmount ?? 0) + amount,
        );

        final cCode = slNoToCustomer[d.slNo];
        if (cCode != null) {
          final cMap = custProductMap.putIfAbsent(cCode, () => {});
          final cExisting = cMap[d.itemCode];
          cMap[d.itemCode] = ProductSalesItem(
            productName: cExisting?.productName ?? desc,
            productCode: d.itemCode,
            quantitySold: (cExisting?.quantitySold ?? 0) + qty,
            freeQty: (cExisting?.freeQty ?? 0) + freeQty,
            totalAmount: (cExisting?.totalAmount ?? 0) + amount,
          );
        }
      }
    }

    final topProducts =
        productMap.values.toList()
          ..sort((a, b) => b.totalAmount.compareTo(a.totalAmount));

    final customerSummaries =
        custTotals.entries.map((entry) {
            final cItems =
                (custProductMap[entry.key]?.values.toList() ?? [])
                  ..sort((a, b) => b.totalAmount.compareTo(a.totalAmount));
            return CustomerSalesSummary(
              customerCode: entry.key,
              customerName: customerNames[entry.key] ?? entry.key,
              invoiceCount: entry.value.count,
              totalSales: entry.value.total,
              totalCash: entry.value.cash,
              totalCredit: entry.value.credit,
              totalCheque: entry.value.cheque,
              items: cItems,
            );
          }).toList()
          ..sort((a, b) => b.totalSales.compareTo(a.totalSales));

    final label = startStr == endStr ? startStr : '$startStr to $endStr';

    return SalesSummaryData(
      date: label,
      totalSales: totalSales,
      totalCash: totalCash,
      totalCredit: totalCredit,
      totalCheque: totalCheque,
      invoiceCount: filteredSales.length,
      topProducts: topProducts,
      customerSummaries: customerSummaries,
      availableCustomers: availableCustomers,
    );
  }

  String _fmtDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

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
