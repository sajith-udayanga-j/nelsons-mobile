import 'package:drift/drift.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/database/tables/customer.dart';
import 'package:mobile_sales_app/core/database/tables/receipt.dart';
import 'package:mobile_sales_app/core/database/tables/sl_sum.dart';

part 'dashboard_dao.g.dart';

@DriftAccessor(tables: [TSLSum, Receipt, Customer])
class DashboardDao extends DatabaseAccessor<AppDatabase>
    with _$DashboardDaoMixin {
  DashboardDao(super.db);

  Future<DashboardMetrics> getDashboardMetrics() async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day)
        .subtract(const Duration(days: 6));
    final startIsoPrefix =
        '${start.year.toString().padLeft(4, '0')}-'
        '${start.month.toString().padLeft(2, '0')}-'
        '${start.day.toString().padLeft(2, '0')}';

    // Filter in SQL by ISO date prefix so we don't load the full history into memory.
    final salesRows =
        await (select(tSLSum)
              ..where((tbl) => tbl.slDate.isBiggerOrEqualValue(startIsoPrefix)))
            .get();
    final receiptRows =
        await (select(receipt)
              ..where(
                (tbl) => tbl.date.isBiggerOrEqualValue(startIsoPrefix),
              ))
            .get();

    final dailySales = List<double>.filled(7, 0);
    final dailyCollections = List<double>.filled(7, 0);
    var totalSales = 0.0;
    var totalCollections = 0.0;
    var orderCount = 0;

    for (final row in salesRows) {
      final date = DateTime.tryParse(row.slDate);
      if (date == null || date.isBefore(start)) continue;
      final day = DateTime(date.year, date.month, date.day);
      final index = day.difference(start).inDays;
      if (index < 0 || index > 6) continue;
      dailySales[index] += row.netAmount;
      totalSales += row.netAmount;
      orderCount++;
    }

    for (final row in receiptRows) {
      final date = row.date == null ? null : DateTime.tryParse(row.date!);
      if (date == null || date.isBefore(start)) continue;
      final day = DateTime(date.year, date.month, date.day);
      final index = day.difference(start).inDays;
      if (index < 0 || index > 6) continue;
      final amount = row.paidAmount ?? row.amount ?? 0;
      dailyCollections[index] += amount;
      totalCollections += amount;
    }

    final customerCount =
        await (selectOnly(customer)..addColumns([customer.code.count()]))
            .map((row) => row.read(customer.code.count()) ?? 0)
            .getSingle();

    return DashboardMetrics(
      dailySales: dailySales,
      dailyCollections: dailyCollections,
      totalSales: totalSales,
      totalCollections: totalCollections,
      orderCount: orderCount,
      customerCount: customerCount,
    );
  }
}
