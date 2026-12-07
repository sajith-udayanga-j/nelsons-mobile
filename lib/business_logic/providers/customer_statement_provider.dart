import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:drift/drift.dart';

// ---------------------------------------------------------
// Models
// ---------------------------------------------------------
class CustomerBalanceSummary {
  final String customerId;
  final String customerName;
  final double totalOutstanding;

  CustomerBalanceSummary({
    required this.customerId,
    required this.customerName,
    required this.totalOutstanding,
  });
}

class AgeingData {
  final double current;
  final double thirtyDays;
  final double sixtyDays;
  final double ninetyDays;
  final double overOneTwentyDays;

  AgeingData({
    required this.current,
    required this.thirtyDays,
    required this.sixtyDays,
    required this.ninetyDays,
    required this.overOneTwentyDays,
  });

  double get total => current + thirtyDays + sixtyDays + ninetyDays + overOneTwentyDays;
}

class CustomerStatementData {
  final String customerId;
  final String customerName;
  final double totalOutstanding;
  final AgeingData ageing;
  final List<TSLSumData> recentInvoices;
  final List<ReceiptData> recentPayments;
  final List<ArrearsListData> outstandingInvoices;

  CustomerStatementData({
    required this.customerId,
    required this.customerName,
    required this.totalOutstanding,
    required this.ageing,
    required this.recentInvoices,
    required this.recentPayments,
    required this.outstandingInvoices,
  });
}

// ---------------------------------------------------------
// Providers
// ---------------------------------------------------------

/// Global Report: Fetch all customer balances
final customerBalancesProvider = FutureProvider<List<CustomerBalanceSummary>>((ref) async {
  final db = ref.read(appDatabaseProvider);
  
  // Get all outstanding arrears
  final arrears = await db.select(db.arrearsList).get();
  
  final Map<String, CustomerBalanceSummary> summaryMap = {};
  
  for (var arrear in arrears) {
    if (arrear.customerId == null || arrear.customerId!.isEmpty) continue;
    
    final customerId = arrear.customerId!;
    final customerName = arrear.customerName ?? 'Unknown';
    final balance = double.tryParse(arrear.balance ?? '0') ?? 0.0;
    
    if (summaryMap.containsKey(customerId)) {
      final existing = summaryMap[customerId]!;
      summaryMap[customerId] = CustomerBalanceSummary(
        customerId: customerId,
        customerName: customerName,
        totalOutstanding: existing.totalOutstanding + balance,
      );
    } else {
      summaryMap[customerId] = CustomerBalanceSummary(
        customerId: customerId,
        customerName: customerName,
        totalOutstanding: balance,
      );
    }
  }
  
  final result = summaryMap.values.toList();
  // Sort by highest outstanding first
  result.sort((a, b) => b.totalOutstanding.compareTo(a.totalOutstanding));
  return result;
});

/// Individual Statement Data
final customerStatementProvider = FutureProvider.family<CustomerStatementData, String>((ref, customerId) async {
  final db = ref.read(appDatabaseProvider);
  
  // 1. Get Outstanding Invoices (Arrears)
  final arrearsQuery = db.select(db.arrearsList)..where((tbl) => tbl.customerId.equals(customerId));
  final outstandingInvoices = await arrearsQuery.get();
  
  double totalOutstanding = 0;
  for (var inv in outstandingInvoices) {
    totalOutstanding += double.tryParse(inv.balance ?? '0') ?? 0.0;
  }
  
  // We need customer name. Try to get from arrears or customer table.
  String customerName = outstandingInvoices.isNotEmpty 
      ? (outstandingInvoices.first.customerName ?? 'Unknown Customer')
      : 'Unknown Customer';
      
  if (customerName == 'Unknown Customer') {
    final custQuery = db.select(db.customer)..where((tbl) => tbl.code.equals(customerId));
    final cust = await custQuery.getSingleOrNull();
    if (cust != null) {
      customerName = cust.name;
    }
  }
  
  // 2. Get Recent Invoices (Last 5)
  final invoicesQuery = db.select(db.tSLSum)
    ..where((tbl) => tbl.customerCode.equals(customerId))
    ..orderBy([(t) => OrderingTerm.desc(t.slDate)])
    ..limit(5);
  final recentInvoices = await invoicesQuery.get();
  
  // 3. Get Recent Payments (Last 5 receipts)
  final receiptsQuery = db.select(db.receipt)
    ..where((tbl) => tbl.customerId.equals(customerId))
    ..orderBy([(t) => OrderingTerm.desc(t.date)])
    ..limit(5);
  final recentPayments = await receiptsQuery.get();
  
  // 4. Calculate Ageing
  // To calculate accurate ageing, we need invoice dates. 
  // ArrearsList doesn't have dates directly, so we map nno (Invoice No) to TSLSum.
  
  // Fetch all invoices for this customer to cross-reference dates
  final allInvoicesQuery = db.select(db.tSLSum)..where((tbl) => tbl.customerCode.equals(customerId));
  final allInvoices = await allInvoicesQuery.get();
  final Map<String, DateTime> invoiceDateMap = {};
  for (var inv in allInvoices) {
    // Parse slDate (format might be 'yyyy-MM-dd')
    try {
      invoiceDateMap[inv.slNo] = DateTime.parse(inv.slDate);
    } catch (e) {
      // Fallback
    }
  }
  
  double current = 0;
  double thirty = 0;
  double sixty = 0;
  double ninety = 0;
  double overOneTwenty = 0;
  
  final now = DateTime.now();
  
  for (var arrear in outstandingInvoices) {
    final balance = double.tryParse(arrear.balance ?? '0') ?? 0.0;
    if (balance <= 0) continue;
    
    // Default to current if date not found
    int daysOld = 0; 
    
    if (arrear.nno != null && invoiceDateMap.containsKey(arrear.nno)) {
      final invDate = invoiceDateMap[arrear.nno]!;
      daysOld = now.difference(invDate).inDays;
    }
    
    if (daysOld <= 30) {
      current += balance;
    } else if (daysOld <= 60) {
      thirty += balance;
    } else if (daysOld <= 90) {
      sixty += balance;
    } else if (daysOld <= 120) {
      ninety += balance;
    } else {
      overOneTwenty += balance;
    }
  }
  
  final ageing = AgeingData(
    current: current,
    thirtyDays: thirty,
    sixtyDays: sixty,
    ninetyDays: ninety,
    overOneTwentyDays: overOneTwenty,
  );
  
  return CustomerStatementData(
    customerId: customerId,
    customerName: customerName,
    totalOutstanding: totalOutstanding,
    ageing: ageing,
    recentInvoices: recentInvoices,
    recentPayments: recentPayments,
    outstandingInvoices: outstandingInvoices,
  );
});
