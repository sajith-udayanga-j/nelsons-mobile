import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
// import 'package:mobile_sales_app/business_logic/models/receipt.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
// import 'package:mobile_sales_app/core/services/auto_location_tracking_service.dart';
import 'package:mobile_sales_app/repository/collection_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CollectionState {
  final List<ArrearsListData> arrearsData;
  final List<ReceiptData> receipts;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  final bool collectionDataDownloaded;
  final DateTime? collectionDataDownloadedAt;
  final String? lastDownloadedStore;
  final String searchQuery;
  final bool hasMoreData;
  final PaymentFilter paymentFilter; // Add this

  const CollectionState({
    this.arrearsData = const [],
    this.receipts = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.collectionDataDownloaded = false,
    this.collectionDataDownloadedAt,
    this.lastDownloadedStore,
    this.searchQuery = '',
    this.hasMoreData = true,
    this.paymentFilter = PaymentFilter.pending, // Hide fully paid by default
  });

  CollectionState copyWith({
    List<ArrearsListData>? arrearsData,
    List<ReceiptData>? receipts,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    bool? collectionDataDownloaded,
    DateTime? collectionDataDownloadedAt,
    String? lastDownloadedStore,
    String? searchQuery,
    bool? hasMoreData,
    PaymentFilter? paymentFilter, // Add this
  }) {
    return CollectionState(
      arrearsData: arrearsData ?? this.arrearsData,
      receipts: receipts ?? this.receipts,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
      collectionDataDownloaded:
          collectionDataDownloaded ?? this.collectionDataDownloaded,
      collectionDataDownloadedAt:
          collectionDataDownloadedAt ?? this.collectionDataDownloadedAt,
      lastDownloadedStore: lastDownloadedStore ?? this.lastDownloadedStore,
      searchQuery: searchQuery ?? this.searchQuery,
      hasMoreData: hasMoreData ?? this.hasMoreData,
      paymentFilter: paymentFilter ?? this.paymentFilter, // Add this
    );
  }

  // Backward compatibility getter
  bool get receiptsDownloaded => collectionDataDownloaded;
}

class CollectionNotifier extends StateNotifier<CollectionState> {
  final CollectionRepository _repository;
  final Ref ref;
  static const int _pageSize = 20;

  CollectionNotifier(this._repository, this.ref)
    : super(const CollectionState()) {
    _initializeDownloadStatus();
  }

  Future<void> _initializeDownloadStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final collectionDataDownloaded =
          prefs.getBool('collection_data_downloaded') ?? false;
      final collectionDataDownloadedAtString = prefs.getString(
        'collection_data_downloaded_at',
      );
      final lastDownloadedStore = prefs.getString(
        'last_downloaded_collection_store',
      );

      DateTime? collectionDataDownloadedAt;
      if (collectionDataDownloadedAtString != null) {
        collectionDataDownloadedAt = DateTime.tryParse(
          collectionDataDownloadedAtString,
        );
      }

      state = state.copyWith(
        collectionDataDownloaded: collectionDataDownloaded,
        collectionDataDownloadedAt: collectionDataDownloadedAt,
        lastDownloadedStore: lastDownloadedStore,
      );
    } catch (e) {
      // Handle initialization error silently
    }
  }

  Future<void> _saveCollectionDownloadStatus(
    bool downloaded,
    String? storeDescription,
    String? routeCode,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('collection_data_downloaded', downloaded);
      if (downloaded) {
        await prefs.setString(
          'collection_data_downloaded_at',
          DateTime.now().toIso8601String(),
        );
        if (storeDescription != null) {
          await prefs.setString(
            'last_downloaded_collection_store',
            storeDescription,
          );
        }
        if (routeCode != null) {
          await prefs.setString('last_downloaded_collection_route', routeCode);
        }
      } else {
        await prefs.remove('collection_data_downloaded_at');
        await prefs.remove('last_downloaded_collection_store');
        await prefs.remove('last_downloaded_collection_route');
      }
    } catch (e) {
      // Handle save error silently
    }
  }

  // Load initial arrears data
  Future<void> loadArrearsData({bool refresh = false}) async {
    if (state.isLoading && !refresh) return;

    if (refresh) {
      state = state.copyWith(
        isLoading: true,
        error: null,
        arrearsData: [],
        hasMoreData: true,
      );
    } else if (state.isLoadingMore || !state.hasMoreData) {
      return;
    } else {
      state = state.copyWith(isLoadingMore: true, error: null);
    }

    try {
      final offset = refresh ? 0 : state.arrearsData.length;
      final searchQuery = state.searchQuery.isEmpty ? null : state.searchQuery;

      final newData = await _repository.getLocalArrearsData(
        limit: _pageSize,
        offset: offset,
        searchQuery: searchQuery,
        paymentFilter: state.paymentFilter, // Add this
      );

      if (refresh) {
        state = state.copyWith(
          arrearsData: newData,
          isLoading: false,
          isLoadingMore: false,
          hasMoreData: newData.length == _pageSize,
        );
      } else {
        state = state.copyWith(
          arrearsData: [...state.arrearsData, ...newData],
          isLoadingMore: false,
          hasMoreData: newData.length == _pageSize,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        error: e.toString(),
      );
    }
  }

  // Search arrears data
  Future<void> searchArrearsData(String query) async {
    if (state.searchQuery == query) return;

    state = state.copyWith(
      searchQuery: query,
      isLoading: true,
      error: null,
      arrearsData: [],
      hasMoreData: true,
    );

    try {
      final searchQuery = query.isEmpty ? null : query;

      final newData = await _repository.getLocalArrearsData(
        limit: _pageSize,
        offset: 0,
        searchQuery: searchQuery,
        paymentFilter: state.paymentFilter, // Add this
      );

      state = state.copyWith(
        arrearsData: newData,
        isLoading: false,
        hasMoreData: newData.length == _pageSize,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Get arrears with payment summaries
  Future<List<Map<String, dynamic>>> getArrearsWithPaymentSummary({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
  }) async {
    try {
      final arrearsData = await _repository.getLocalArrearsData(
        limit: limit,
        offset: offset,
        searchQuery: searchQuery,
      );

      final arrearsWithPayments = <Map<String, dynamic>>[];

      for (final arrears in arrearsData) {
        final paymentSummary = await _repository.getPaymentSummary(
          arrears.mobRef,
        );

        arrearsWithPayments.add({
          'arrears': arrears,
          'totalPaid': paymentSummary['totalPaid'] ?? 0.0,
          'paymentCount': paymentSummary['paymentCount'] ?? 0,
          'lastPaymentDate': paymentSummary['lastPaymentDate'],
          'remainingAmount':
              (double.tryParse(arrears.balance ?? '0') ?? 0.0) -
              (paymentSummary['totalPaid'] ?? 0.0),
        });
      }

      return arrearsWithPayments;
    } catch (e) {
      Logger().e('Error getting arrears with payment summary: $e');
      return [];
    }
  }

  // Load more data (for pagination)
  Future<void> loadMoreArrearsData() async {
    if (state.isLoadingMore || !state.hasMoreData || state.isLoading) return;

    await loadArrearsData(refresh: false);
  }

  Future<void> downloadCollectionData({
    required String storeCode,
    required String storeDescription,
    required String rootCode,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final database = ref.read(appDatabaseProvider);
      final prefs = await SharedPreferences.getInstance();
      final username = prefs.getString('username') ?? '';
      final userLogin = await database.getCurrentUserLogin(username);

      if (userLogin == null) {
        throw Exception('User login data not found');
      }

      // final arrearsData = 
      await _repository.downloadCollectionData(
        username: username,
        cluster: userLogin.cluster ?? '',
        branch: userLogin.branch ?? '',
        storeCode: storeCode,
        rootCode: rootCode,
        database: database,
      );

      await _saveCollectionDownloadStatus(true, storeDescription, rootCode);

      // --- Restart tracking service here (disabled) ---
      // final trackingService = ref.read(autoLocationTrackingProvider);
      // trackingService.stop();
      // await trackingService.start();

      // Reload the data after download
      await loadArrearsData(refresh: true);

      state = state.copyWith(
        isLoading: false,
        collectionDataDownloaded: true,
        collectionDataDownloadedAt: DateTime.now(),
        lastDownloadedStore: storeDescription,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow;
    }
  }

  Future<void> resetDownloadStates() async {
    // Reset SharedPreferences
    await _saveCollectionDownloadStatus(false, null, null);

    // Reset state
    state = state.copyWith(
      collectionDataDownloaded: false,
      collectionDataDownloadedAt: null,
      lastDownloadedStore: null,
      arrearsData: [],
      receipts: [],
      searchQuery: '',
      paymentFilter: PaymentFilter.all,
      hasMoreData: true,
    );
  }

  // Backward compatibility method
  Future<void> downloadReceipts({
    required String storeCode,
    required String storeDescription,
    required String rootCode,
  }) async {
    return downloadCollectionData(
      storeCode: storeCode,
      storeDescription: storeDescription,
      rootCode: rootCode,
    );
  }

  Future<List<ArrearsListData>> getLocalArrearsData() async {
    try {
      return await _repository.getLocalArrearsData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return [];
    }
  }

  Future<int> getLocalArrearsCount() async {
    try {
      return await _repository.getLocalArrearsCount();
    } catch (e) {
      return 0;
    }
  }

  Future<List<ReceiptData>> getLocalReceipts() async {
    try {
      return await _repository.getLocalReceipts();
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return [];
    }
  }

  Future<int> getLocalReceiptsCount() async {
    try {
      return await _repository.getLocalReceiptsCount();
    } catch (e) {
      return 0;
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void clearSearchQuery() {
    if (state.searchQuery.isNotEmpty) {
      state = state.copyWith(searchQuery: '');
      loadArrearsData(refresh: true);
    }
  }

  // Add filter method
  void setPaymentFilter(PaymentFilter filter) {
    if (state.paymentFilter == filter) return;

    state = state.copyWith(paymentFilter: filter);
    loadArrearsData(refresh: true);
  }

  /// Switches the receipt list directly to a customer's pending receipts.
  Future<void> focusCustomerPendingReceipts(String customerCode) async {
    state = state.copyWith(
      searchQuery: customerCode,
      paymentFilter: PaymentFilter.pending,
    );
    await loadArrearsData(refresh: true);
  }
}

final collectionRepositoryProvider = Provider<CollectionRepository>((ref) {
  final db = ref.read(appDatabaseProvider);
  return CollectionRepository(db);
});

final collectionProvider =
    StateNotifierProvider<CollectionNotifier, CollectionState>((ref) {
      final repository = ref.read(collectionRepositoryProvider);
      return CollectionNotifier(repository, ref);
    });

final arrearsListItemsProvider = FutureProvider.family<List<ArrearsListItemData>, String>((ref, mobRef) async {
  final repository = ref.read(collectionRepositoryProvider);
  return await repository.getArrearsListItems(mobRef);
});
