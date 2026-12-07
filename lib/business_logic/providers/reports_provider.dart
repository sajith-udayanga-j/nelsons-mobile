import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/report_models.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/repository/reports_repository.dart';

final reportsRepositoryProvider = Provider<ReportsRepository>((ref) {
  final db = ref.read(appDatabaseProvider);
  return ReportsRepository(db);
});

// Sales Summary Providers
final salesSummaryProvider = FutureProvider.family<SalesSummaryData, DateTime?>((ref, date) async {
  final repository = ref.read(reportsRepositoryProvider);
  return await repository.getSalesSummary(date: date);
});

final salesSummaryRangeProvider = FutureProvider.family<List<SalesSummaryData>, DateRange>((ref, dateRange) async {
  final repository = ref.read(reportsRepositoryProvider);
  return await repository.getSalesSummaryRange(
    startDate: dateRange.startDate,
    endDate: dateRange.endDate,
  );
});

// Collection Summary Providers
final collectionSummaryProvider = FutureProvider.family<CollectionSummaryData, DateTime?>((ref, date) async {
  final repository = ref.read(reportsRepositoryProvider);
  return await repository.getCollectionSummary(date: date);
});

final collectionSummaryRangeProvider = FutureProvider.family<List<CollectionSummaryData>, DateRange>((ref, dateRange) async {
  final repository = ref.read(reportsRepositoryProvider);
  return await repository.getCollectionSummaryRange(
    startDate: dateRange.startDate,
    endDate: dateRange.endDate,
  );
});

// Stock In Hand Provider
// final stockInHandProvider = FutureProvider<List<StockInHandData>>((ref) async {
//   final repository = ref.read(reportsRepositoryProvider);
//   return await repository.getStockInHand();
// });

final stockInHandProvider = FutureProvider<List<StockInHandData>>((ref) async {
  final repo = ref.watch(reportsRepositoryProvider);
  return repo.getStockInHand();
});

// Helper class for date ranges
class DateRange {
  final DateTime startDate;
  final DateTime endDate;

  DateRange({
    required this.startDate,
    required this.endDate,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DateRange &&
          runtimeType == other.runtimeType &&
          startDate == other.startDate &&
          endDate == other.endDate;

  @override
  int get hashCode => startDate.hashCode ^ endDate.hashCode;
}