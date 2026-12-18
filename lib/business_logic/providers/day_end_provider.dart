import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/web.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/services/auto_sync_service.dart';
import 'package:mobile_sales_app/business_logic/providers/sale_order_provider.dart';
import 'package:mobile_sales_app/repository/day_end_repository.dart';
import 'package:mobile_sales_app/core/services/day_end_status_service.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/downloads_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/receipt_provider.dart';

class DayEndState {
  final double systemAmount;
  final double cashInHand;
  final double variance;
  final bool isLoading;
  final bool isUploading;
  final String? error;
  final bool salesCompleted;
  final bool collectionsCompleted;
  final String? uploadStatus;
  final double uploadProgress;
  final DayEndType selectedType;
  final DayEndStatus? todayStatus;
  final bool isInitialized;
  final int pendingSalesCount;
  final int pendingReceiptsCount;

  const DayEndState({
    this.systemAmount = 0.0,
    this.cashInHand = 0.0,
    this.variance = 0.0,
    this.isLoading = false,
    this.isUploading = false,
    this.error,
    this.salesCompleted = false,
    this.collectionsCompleted = false,
    this.uploadStatus,
    this.uploadProgress = 0.0,
    this.selectedType = DayEndType.all,
    this.todayStatus,
    this.isInitialized = false,
    this.pendingSalesCount = 0,
    this.pendingReceiptsCount = 0,
  });

  DayEndState copyWith({
    double? systemAmount,
    double? cashInHand,
    double? variance,
    bool? isLoading,
    bool? isUploading,
    String? error,
    bool? salesCompleted,
    bool? collectionsCompleted,
    String? uploadStatus,
    double? uploadProgress,
    DayEndType? selectedType,
    DayEndStatus? todayStatus,
    bool? isInitialized,
    int? pendingSalesCount,
    int? pendingReceiptsCount,
  }) {
    return DayEndState(
      systemAmount: systemAmount ?? this.systemAmount,
      cashInHand: cashInHand ?? this.cashInHand,
      variance: variance ?? this.variance,
      isLoading: isLoading ?? this.isLoading,
      isUploading: isUploading ?? this.isUploading,
      error: error,
      salesCompleted: salesCompleted ?? this.salesCompleted,
      collectionsCompleted: collectionsCompleted ?? this.collectionsCompleted,
      uploadStatus: uploadStatus,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      selectedType: selectedType ?? this.selectedType,
      todayStatus: todayStatus ?? this.todayStatus,
      isInitialized: isInitialized ?? this.isInitialized,
      pendingSalesCount: pendingSalesCount ?? this.pendingSalesCount,
      pendingReceiptsCount:
          pendingReceiptsCount ?? this.pendingReceiptsCount,
    );
  }

  // Updated getters to check persistent status
  bool get canCompleteSales =>
      !isLoading &&
      !isUploading &&
      !(todayStatus?.salesCompleted ?? false) &&
      isInitialized;

  bool get canCompleteCollections =>
      (systemAmount <= 0 ? cashInHand >= 0 : cashInHand >= systemAmount) &&
      !isLoading &&
      !isUploading &&
      !(todayStatus?.collectionsCompleted ?? false) &&
      isInitialized;

  bool get canCompleteAll =>
      !isLoading &&
      !isUploading &&
      !(todayStatus?.isFullyCompleted ?? false) &&
      isInitialized;

  bool get isFullyCompleted => (todayStatus?.isFullyCompleted ?? false);

  // Check if any day end is completed today
  bool get hasCompletedToday => (todayStatus?.hasAnyCompleted ?? false);
}

enum DayEndType { all, sales, collections }

class NewDayReadiness {
  final int salesCount;
  final int itemCount;
  final int receiptCount;
  final bool hasExtraSalesData;

  const NewDayReadiness({
    required this.salesCount,
    required this.itemCount,
    required this.receiptCount,
    required this.hasExtraSalesData,
  });

  bool get hasSalesOrItems =>
      salesCount > 0 || itemCount > 0 || hasExtraSalesData;

  bool get isReady => !hasSalesOrItems && receiptCount == 0;
}

class DayEndNotifier extends StateNotifier<DayEndState> {
  final DayEndRepository _repository;
  final Ref ref;

  DayEndNotifier(this._repository, this.ref) : super(const DayEndState());

  /// Initialize day end state - load today's status from SharedPreferences
  Future<void> initialize() async {
    try {
      state = state.copyWith(isLoading: true);

      // Load today's day end status from SharedPreferences
      final todayStatus = await DayEndStatusService.getTodayStatus();
      final pendingSales = await _repository.getPendingSalesCount();
      final pendingReceipts = await _repository.getPendingReceiptsCount();

      final initialType =
          !todayStatus.salesCompleted
              ? DayEndType.sales
              : DayEndType.collections;

      state = state.copyWith(
        todayStatus: todayStatus,
        salesCompleted: todayStatus.salesCompleted,
        collectionsCompleted: todayStatus.collectionsCompleted,
        pendingSalesCount: pendingSales,
        pendingReceiptsCount: pendingReceipts,
        selectedType: initialType,
        isLoading: false,
        isInitialized: true,
      );

      await _fetchSystemAmount();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to initialize day end status: $e',
        isInitialized: true,
      );
    }
  }

  void selectDayEndType(DayEndType type) {
    // Don't allow selection if already completed
    final todayStatus = state.todayStatus;
    if (todayStatus != null) {
      if (type == DayEndType.all && todayStatus.isFullyCompleted) return;
      if (type == DayEndType.sales && todayStatus.salesCompleted) return;
      if (type == DayEndType.collections && todayStatus.collectionsCompleted) {
        return;
      }
    }

    state = state.copyWith(selectedType: type, error: null);
  }

  Future<void> updateCashInHand(String cashText) async {
    final cash = double.tryParse(cashText.replaceAll(',', '')) ?? 0.0;
    final variance = cash - state.systemAmount;
    state = state.copyWith(cashInHand: cash, variance: variance, error: null);
  }



  /// Complete both sales and collections day end together
  Future<bool> completeAllDayEnd() async {
    if (!state.canCompleteAll) {
      state = state.copyWith(
        error: 'Day end cannot be completed at this time',
      );
      return false;
    }

    try {
      state = state.copyWith(
        isUploading: true,
        error: null,
        uploadProgress: 0.0,
        uploadStatus: 'Starting day end process...',
      );

      void onProgress(String status) {
        double progress = 0.0;
        if (status.contains('Checking') || status.contains('Preparing')) {
          progress = 0.2;
        } else if (status.contains('Uploading pending sales')) {
          progress = 0.4;
        } else if (status.contains('Uploading pending receipts')) {
          progress = 0.7;
        } else if (status.contains('Clearing')) {
          progress = 0.9;
        } else if (status.contains('successfully')) {
          progress = 1.0;
        }

        state = state.copyWith(uploadStatus: status, uploadProgress: progress);
      }

      final success = await _repository.completeDayEnd(onProgress);

      if (success) {
        // Save to SharedPreferences
        await DayEndStatusService.saveSalesCompleted();
        await DayEndStatusService.saveCollectionsCompleted();

        // Reset download statuses after successful day end
        await _resetAllDownloadStates();

        final updatedStatus = await DayEndStatusService.getTodayStatus();
        final pendingSales = await _repository.getPendingSalesCount();
        final pendingReceipts = await _repository.getPendingReceiptsCount();

        state = state.copyWith(
          isUploading: false,
          salesCompleted: true,
          collectionsCompleted: true,
          todayStatus: updatedStatus,
          pendingSalesCount: pendingSales,
          pendingReceiptsCount: pendingReceipts,
          uploadProgress: 1.0,
          uploadStatus: 'Day end completed successfully!',
        );
        return true;
      } else {
        state = state.copyWith(
          isUploading: false,
          error: 'Day end process failed',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isUploading: false,
        error: 'Day end failed: $e',
        uploadStatus: null,
        uploadProgress: 0.0,
      );
      return false;
    }
  }

  Future<bool> completeSalesDayEnd() async {
    if (!state.canCompleteSales) {
      state = state.copyWith(
        error: 'Sales day end cannot be completed at this time',
      );
      return false;
    }

    try {
      state = state.copyWith(
        isUploading: true,
        error: null,
        uploadProgress: 0.0,
        uploadStatus: 'Starting sales day end...',
      );

      void onProgress(String status) {
        double progress = 0.0;
        if (status.contains('Checking') || status.contains('Preparing')) {
          progress = 0.2;
        } else if (status.contains('Uploading')) {
          progress = 0.6;
        } else if (status.contains('Clearing')) {
          progress = 0.9;
        } else if (status.contains('successfully')) {
          progress = 1.0;
        }

        state = state.copyWith(uploadStatus: status, uploadProgress: progress);
      }

      final success = await _repository.completeSalesDayEnd(onProgress);

      if (success) {
        // Save to SharedPreferences
        await DayEndStatusService.saveSalesCompleted();

        // Reset download statuses after successful day end
        await _resetAllDownloadStates();

        // Reload today's status
        final updatedStatus = await DayEndStatusService.getTodayStatus();
        final pendingSales = await _repository.getPendingSalesCount();

        state = state.copyWith(
          isUploading: false,
          salesCompleted: true,
          todayStatus: updatedStatus,
          pendingSalesCount: pendingSales,
          uploadProgress: 1.0,
          uploadStatus: 'Sales day end completed successfully!',
        );
        return true;
      } else {
        state = state.copyWith(
          isUploading: false,
          error: 'Sales day end process failed',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isUploading: false,
        error: 'Sales day end failed: $e',
        uploadStatus: null,
        uploadProgress: 0.0,
      );
      return false;
    }
  }

  Future<void> _fetchSystemAmount() async {
    try {
      final result =
          await _repository.database
              .customSelect(
                'SELECT SUM(IFNULL(paid_amount, 0)) as total FROM receipt',
              )
              .getSingleOrNull();

      final raw = result?.data['total'];
      final amount =
          raw != null ? (double.tryParse(raw.toString()) ?? 0.0) : 0.0;

      state = state.copyWith(
        systemAmount: amount,
        variance: state.cashInHand - amount,
      );
    } catch (_) {
      // Keep existing systemAmount on transient read errors
    }
  }

  /// Refreshes system amount silently and validates POS Blind Close.
  Future<bool> validateBlindClose() async {
    await _fetchSystemAmount();
    if (state.systemAmount > 0 && state.cashInHand < state.systemAmount) {
      state = state.copyWith(
        error:
            'Entered cash in hand is less than recorded collections. Please recount and try again.',
      );
      return false;
    }
    return true;
  }

  Future<bool> completeCollectionsDayEnd() async {
    if (!await validateBlindClose() || !state.canCompleteCollections) {
      state = state.copyWith(
        error:
            state.error ??
            'Entered cash in hand is less than recorded collections. Please recount and try again.',
      );
      return false;
    }

    try {
      state = state.copyWith(
        isUploading: true,
        error: null,
        uploadProgress: 0.0,
        uploadStatus: 'Starting collections day end...',
      );

      void onProgress(String status) {
        double progress = 0.0;
        if (status.contains('Checking') || status.contains('Preparing')) {
          progress = 0.2;
        } else if (status.contains('Uploading')) {
          progress = 0.6;
        } else if (status.contains('Clearing')) {
          progress = 0.9;
        } else if (status.contains('successfully')) {
          progress = 1.0;
        }

        state = state.copyWith(uploadStatus: status, uploadProgress: progress);
      }

      final success = await _repository.completeCollectionsDayEnd(onProgress);

      if (success) {
        // Save to SharedPreferences
        await DayEndStatusService.saveCollectionsCompleted();

        // Reset download statuses after successful day end
        await _resetAllDownloadStates();

        // Reload today's status
        final updatedStatus = await DayEndStatusService.getTodayStatus();
        final pendingReceipts = await _repository.getPendingReceiptsCount();

        state = state.copyWith(
          isUploading: false,
          collectionsCompleted: true,
          todayStatus: updatedStatus,
          pendingReceiptsCount: pendingReceipts,
          uploadProgress: 1.0,
          uploadStatus: 'Collections day end completed successfully!',
        );
        return true;
      } else {
        state = state.copyWith(
          isUploading: false,
          error: 'Collections day end process failed',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isUploading: false,
        error: 'Collections day end failed: $e',
        uploadStatus: null,
        uploadProgress: 0.0,
      );
      return false;
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void reset() {
    state = const DayEndState();
    initialize(); // Re-initialize after reset
  }

  /// Start a new business day - clears completion status and resets all states
  Future<NewDayReadiness> checkNewDayReadiness() async {
    final db = _repository.database;
    final salesRows = await db.select(db.tSLSum).get();
    final itemRows = await db.select(db.itemTable).get();
    final itemCount = itemRows.length;
    final receiptRows = await db.select(db.receipt).get();
    final hasSales = await _repository.hasSalesRelatedData();
    final hasExtraSalesData =
        hasSales && salesRows.isEmpty && itemCount == 0;

    return NewDayReadiness(
      salesCount: salesRows.length,
      itemCount: itemCount,
      receiptCount: receiptRows.length,
      hasExtraSalesData: hasExtraSalesData,
    );
  }

  Future<bool> startNewBusinessDay() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      // PRE-CHECK: don't allow starting a new business day if there is
      // any local sales data (unsent or otherwise) OR any receipt data.
      // This ensures we don't lose or hide transactions accidentally.
      final hasSales = await _repository.hasSalesRelatedData();
      final receiptsEmpty = await _repository.isReceiptsEmpty();

      if (hasSales || !receiptsEmpty) {
        // Build an explanatory error message for the UI
        final parts = <String>[];
        if (hasSales) parts.add('There are local sales records.');
        if (!receiptsEmpty) {
          parts.add('There are local receipt/collection records.');
        }
        final message =
            'Cannot start a new business day: ${parts.join(' ')} Please upload/clear these before starting a new day.';

        state = state.copyWith(isLoading: false, error: message);
        return false;
      }

      // Clear day-end completion status and download statuses
      await DayEndStatusService.startNewBusinessDay();

      // Reset all in-memory provider states (items, customers, collections, payments)
      await resetAllProviderStates();

      // Re-initialize to refresh the state
      await initialize();

      state = state.copyWith(isLoading: false);

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to start new business day: $e',
      );
      return false;
    }
  }

  // Add this private method to reset all download states
  Future<void> _resetAllDownloadStates() async {
    try {
      // Reset download statuses in SharedPreferences
      await DayEndStatusService.resetAllDownloadStatuses();

      // Note: We can't directly access other providers from here
      // The reset will happen when providers re-initialize from SharedPreferences
    } catch (e) {
      Logger().e('Error resetting download states: $e');
      // Don't throw - day end should complete even if reset fails
    }
  }

  // Safe method to reset all provider states after day end
  Future<void> resetAllProviderStates() async {
    try {
      // Force reset all provider states
      ref.read(masterDataProvider.notifier).resetDownloadStates();
      await ref.read(collectionProvider.notifier).resetDownloadStates();
      ref.read(downloadsProvider.notifier).resetSelections();
      ref.read(paymentProvider.notifier).resetAllStates();
      await ref.read(itemProvider.notifier).resetDownloadStates();

      // Reset payment states safely using Ref
      await resetAllPaymentStates(ref);

      Logger().i('All provider states reset safely from notifier');
    } catch (e) {
      Logger().e('Error resetting provider states: $e');
    }
  }
}

// Provider
final dayEndRepositoryProvider = Provider<DayEndRepository>((ref) {
  final database = ref.read(appDatabaseProvider);
  return DayEndRepository(database);
});

final dayEndProvider = StateNotifierProvider<DayEndNotifier, DayEndState>((
  ref,
) {
  final repository = ref.read(dayEndRepositoryProvider);
  return DayEndNotifier(repository, ref);
});

// Auto-sync provider - create and start service when read
final salesOrderAutoSyncServiceProvider = Provider<AutoSyncService>((ref) {
  final repo = ref.read(saleOrderRepositoryProvider);
  final svc = AutoSyncService(repo);
  // Start service immediately
  svc.start();
  ref.onDispose(() {
    svc.stop();
  });
  return svc;
});

extension DayEndStateX on DayEndState {
  bool get canStartNewDay =>
      (todayStatus?.isFullyCompleted ?? false); // Only true if both done
}
