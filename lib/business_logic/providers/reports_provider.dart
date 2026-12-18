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

final salesSummaryFilteredProvider =
    FutureProvider.family<SalesSummaryData, SalesSummaryFilter>((
      ref,
      filter,
    ) async {
      final repository = ref.read(reportsRepositoryProvider);
      return await repository.getSalesSummaryFiltered(
        startDate: filter.startDate,
        endDate: filter.endDate,
        customerCode: filter.customerCode,
      );
    });

final reportStoresProvider =
    FutureProvider<List<({String code, String name})>>((ref) async {
      final repository = ref.read(reportsRepositoryProvider);
      return await repository.getAvailableStores();
    });

final stockInHandProvider = FutureProvider<List<StockInHandData>>((ref) async {
  final repo = ref.watch(reportsRepositoryProvider);
  return repo.getStockInHand();
});

final stockInHandByStoreProvider =
    FutureProvider.family<List<StockInHandData>, String?>((
      ref,
      storeCode,
    ) async {
      final repo = ref.watch(reportsRepositoryProvider);
      return repo.getStockInHand(storeCode: storeCode);
    });

class SalesSummaryFilter {
  final DateTime startDate;
  final DateTime endDate;
  final String? customerCode;

  const SalesSummaryFilter({
    required this.startDate,
    required this.endDate,
    this.customerCode,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SalesSummaryFilter &&
          runtimeType == other.runtimeType &&
          startDate.year == other.startDate.year &&
          startDate.month == other.startDate.month &&
          startDate.day == other.startDate.day &&
          endDate.year == other.endDate.year &&
          endDate.month == other.endDate.month &&
          endDate.day == other.endDate.day &&
          customerCode == other.customerCode;

  @override
  int get hashCode =>
      Object.hash(
        startDate.year,
        startDate.month,
        startDate.day,
        endDate.year,
        endDate.month,
        endDate.day,
        customerCode,
      );
}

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