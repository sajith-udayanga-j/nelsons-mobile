import 'package:mobile_sales_app/core/database/app_database.dart';

/// Aggregated current-session metrics for the Nelson Dashboard.
class DashboardSummary {
  // Sale Orders (from t_sl_sum)
  final double totalOrderAmount;
  final double uploadedAmount;
  final double pendingAmount;
  final double discountTotal;
  final int orderCount;
  final int uploadedOrders;
  final int pendingOrders;

  // Master data counts
  final int downloadedCustomers;
  final int downloadedItems;

  // Collections (from arrears_list & receipt)
  final double totalArrearsTarget;
  final double totalCollected;
  final double cashCollected;
  final double chequeCollected;
  final int receiptCount;
  final int totalAccounts;
  final int accountsCollected;

  const DashboardSummary({
    required this.totalOrderAmount,
    required this.uploadedAmount,
    required this.pendingAmount,
    required this.discountTotal,
    required this.orderCount,
    required this.uploadedOrders,
    required this.pendingOrders,
    required this.downloadedCustomers,
    required this.downloadedItems,
    required this.totalArrearsTarget,
    required this.totalCollected,
    required this.cashCollected,
    required this.chequeCollected,
    required this.receiptCount,
    required this.totalAccounts,
    required this.accountsCollected,
  });

  double get remainingArrears {
    final remaining = totalArrearsTarget - totalCollected;
    return remaining < 0 ? 0.0 : remaining;
  }

  double get collectionProgressPercent {
    if (totalArrearsTarget <= 0) {
      return totalCollected > 0 ? 100.0 : 0.0;
    }
    return ((totalCollected / totalArrearsTarget) * 100).clamp(0.0, 100.0);
  }
}

class DashboardRepository {
  final AppDatabase _database;

  DashboardRepository(this._database);

  Future<DashboardSummary> getDashboardSummary() async {
    final results = await Future.wait([
      _database.select(_database.tSLSum).get(),
      _database.getCustomerCount(),
      _database.getItemsCount(),
      _database.select(_database.arrearsList).get(),
      _database.select(_database.receipt).get(),
    ]);

    final orderRows = results[0] as List<TSLSumData>;
    final customerCount = results[1] as int;
    final itemCount = results[2] as int;
    final arrearsRows = results[3] as List<ArrearsListData>;
    final receiptRows = results[4] as List<ReceiptData>;

    double totalOrderAmount = 0;
    double uploadedAmount = 0;
    double pendingAmount = 0;
    double discountTotal = 0;
    int uploadedOrders = 0;
    int pendingOrders = 0;

    for (final order in orderRows) {
      totalOrderAmount += order.netAmount;
      discountTotal += order.discountAmount ?? 0;
      if (order.isUpload) {
        uploadedOrders++;
        uploadedAmount += order.netAmount;
      } else {
        pendingOrders++;
        pendingAmount += order.netAmount;
      }
    }

    double totalArrearsTarget = 0;
    for (final arrears in arrearsRows) {
      totalArrearsTarget += double.tryParse(arrears.balance ?? '0') ?? 0.0;
    }

    double totalCollected = 0;
    double cashCollected = 0;
    double chequeCollected = 0;
    final collectedRefs = <String>{};

    for (final r in receiptRows) {
      totalCollected += r.paidAmount ?? 0;
      cashCollected += r.cashAmount ?? 0;
      chequeCollected += r.chequeAmount ?? 0;
      final ref = r.agreementNo;
      if (ref != null && ref.isNotEmpty) {
        collectedRefs.add(ref);
      }
    }

    return DashboardSummary(
      totalOrderAmount: totalOrderAmount,
      uploadedAmount: uploadedAmount,
      pendingAmount: pendingAmount,
      discountTotal: discountTotal,
      orderCount: orderRows.length,
      uploadedOrders: uploadedOrders,
      pendingOrders: pendingOrders,
      downloadedCustomers: customerCount,
      downloadedItems: itemCount,
      totalArrearsTarget: totalArrearsTarget,
      totalCollected: totalCollected,
      cashCollected: cashCollected,
      chequeCollected: chequeCollected,
      receiptCount: receiptRows.length,
      totalAccounts: arrearsRows.length,
      accountsCollected: collectedRefs.length,
    );
  }
}
