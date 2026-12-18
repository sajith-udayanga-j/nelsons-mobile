import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart' as model;
import 'package:mobile_sales_app/business_logic/models/item_free.dart';
import 'package:mobile_sales_app/business_logic/models/main_category.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/repository/item_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final itemRepositoryProvider = Provider<ItemRepository>((ref) {
  return ItemRepository();
});

final itemProvider = StateNotifierProvider<ItemNotifier, ItemState>((ref) {
  final repository = ref.read(itemRepositoryProvider);
  return ItemNotifier(repository, ref);
});

// Update the ItemState class to include missing properties
class ItemState {
  final List<model.Item> items;
  final List<model.Item> localItems;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  final bool hasMoreItems;
  final int currentPage;
  final String? lastDownloadedStore;
  final String? lastDownloadedStoreCode;
  final bool itemsDownloaded; // <-- Add this
  final DateTime? itemsDownloadedAt; // <-- Add this
  final List<MainCategory> categories;
  final int? selectedCategoryId;

  ItemState({
    this.items = const [],
    this.localItems = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.hasMoreItems = true,
    this.currentPage = 0,
    this.lastDownloadedStore,
    this.lastDownloadedStoreCode,
    this.itemsDownloaded = false, // <-- Add this
    this.itemsDownloadedAt, // <-- Add this
    this.categories = const [],
    this.selectedCategoryId,
  });

  ItemState copyWith({
    List<model.Item>? items,
    List<model.Item>? localItems,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    bool? hasMoreItems,
    int? currentPage,
    String? lastDownloadedStore,
    String? lastDownloadedStoreCode,
    bool? itemsDownloaded, // <-- Add this
    DateTime? itemsDownloadedAt, // <-- Add this
    List<MainCategory>? categories,
    int? selectedCategoryId,
    bool clearSelectedCategory = false,
  }) {
    return ItemState(
      items: items ?? this.items,
      localItems: localItems ?? this.localItems,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
      hasMoreItems: hasMoreItems ?? this.hasMoreItems,
      currentPage: currentPage ?? this.currentPage,
      lastDownloadedStore: lastDownloadedStore ?? this.lastDownloadedStore,
      lastDownloadedStoreCode:
          lastDownloadedStoreCode ?? this.lastDownloadedStoreCode,
      itemsDownloaded: itemsDownloaded ?? this.itemsDownloaded, // <-- Add this
      itemsDownloadedAt:
          itemsDownloadedAt ?? this.itemsDownloadedAt, // <-- Add this
      categories: categories ?? this.categories,
      selectedCategoryId: clearSelectedCategory
          ? null
          : (selectedCategoryId ?? this.selectedCategoryId),
    );
  }
}

class ItemNotifier extends StateNotifier<ItemState> {
  final ItemRepository _repository;
  final Ref ref;
  static const int _pageSize = 50;
  final Logger _logger = Logger();

  ItemNotifier(this._repository, this.ref) : super(ItemState()) {
    _loadLastDownloadedStore();
    _loadDownloadStatus(); // <-- Add this
  }

  Future<void> resetDownloadStates() async {
    try {
      // Reset SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('items_downloaded');
      await prefs.remove('items_downloaded_at');
      await prefs.remove('last_downloaded_store');
      await prefs.remove('last_downloaded_store_code'); // <-- Add this

      // Reset state
      state = state.copyWith(
        lastDownloadedStore: null,
        lastDownloadedStoreCode: null, // <-- Add this
        itemsDownloaded: false,
        itemsDownloadedAt: null,
        items: [], // <-- Clear downloaded items
        localItems: [], // <-- Clear local items
        currentPage: 0, // <-- Reset pagination
        hasMoreItems: true, // <-- Reset pagination
        error: null, // <-- Clear any errors
      );

      _logger.i('Item download states reset successfully');
    } catch (e) {
      _logger.e('Error resetting item download states: $e');
      state = state.copyWith(error: 'Failed to reset download states: $e');
    }
  }

  Future<void> _loadLastDownloadedStore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastDownloadedStore = prefs.getString('last_downloaded_store');
      final lastDownloadedStoreCode = prefs.getString(
        'last_downloaded_store_code',
      );

      if (lastDownloadedStore != null || lastDownloadedStoreCode != null) {
        state = state.copyWith(
          lastDownloadedStore: lastDownloadedStore,
          lastDownloadedStoreCode: lastDownloadedStoreCode,
        );
      }
    } catch (e) {
      _logger.e('Error loading last downloaded store: $e');
    }
  }

  // Add this method to load download status on initialization
  Future<void> _loadDownloadStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final itemsDownloaded = prefs.getBool('items_downloaded') ?? false;
      final itemsDownloadedAtString = prefs.getString('items_downloaded_at');

      DateTime? itemsDownloadedAt;
      if (itemsDownloadedAtString != null) {
        itemsDownloadedAt = DateTime.tryParse(itemsDownloadedAtString);
      }

      state = state.copyWith(
        itemsDownloaded: itemsDownloaded,
        itemsDownloadedAt: itemsDownloadedAt,
      );
    } catch (e) {
      _logger.e('Error loading download status: $e');
    }
  }

  // Helper method to convert ItemData to Item
  // model.Item _itemDataToItem(ItemTableData itemData) {
  //   return model.Item(
  //     indexNo: itemData.indexNo,
  //     code: itemData.code,
  //     name: itemData.name,
  //     model: itemData.model,
  //     minPrice: itemData.minPrice ?? 0.0,
  //     maxPrice: itemData.maxPrice ?? 0.0,
  //     batchNo: itemData.batchNo ?? '',
  //     storeCode: itemData.storeCode ?? '',
  //     taxRate: itemData.taxRate ?? 0.0,
  //     cluster: itemData.cl ?? '',
  //     branch: itemData.bc ?? '',
  //     qty: itemData.qty,
  //   );
  // }

  // Update the downloadItems method
  Future<void> downloadItems({
    required String storeCode,
    required String storeDescription,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final database = ref.read(appDatabaseProvider);
      final prefs = await SharedPreferences.getInstance();
      final username = prefs.getString('username') ?? '';
      if (username.isEmpty) throw Exception('No logged-in user found');

      final userLogin = await database.getCurrentUserLogin(username);
      if (userLogin == null) throw Exception('User login data not found');

      final cluster = userLogin.cluster ?? '';
      final branch = userLogin.branch ?? '';
      if (cluster.isEmpty || branch.isEmpty) {
        throw Exception('Cluster or branch not found for user');
      }

      // Check if items already downloaded for this store
      final lastDownloadedStoreCode = prefs.getString(
        'last_downloaded_store_code',
      );
      if (lastDownloadedStoreCode != null &&
          lastDownloadedStoreCode == storeCode) {
        throw Exception(
          'Items already downloaded for this store. Please clear data before downloading again.',
        );
      }

      // Fetch main categories first so items can be filtered by category
      final categories = await _repository.fetchMainCategories(
        cluster: cluster,
        branch: branch,
      );
      await database.replaceMainCategories(categories);

      // Fetch items and free items from repository (API)
      final result = await _repository.fetchItemsAndFree(
        cluster: cluster,
        branch: branch,
        storeCode: storeCode,
      );

      final items = result['items'] as List<model.Item>;
      final freeItems = result['freeItems'] as List<ItemFreeModel>;

      // Save to local DB
      await _repository.clearLocalItems(database);
      await database.insertItems(items);
      await database.clearItemFree();
      if (freeItems.isNotEmpty) {
        await database.insertItemFreeList(freeItems);
      }

      // Save store info in m_store table
      await database
          .into(database.store)
          .insertOnConflictUpdate(
            StoreCompanion(
              code: Value(storeCode),
              description: Value(storeDescription),
            ),
          );

      // Save download status
      final now = DateTime.now();
      await prefs.setString('last_downloaded_store', storeDescription);
      await prefs.setString('last_downloaded_store_code', storeCode);
      await prefs.setBool('items_downloaded', true);
      await prefs.setString('items_downloaded_at', now.toIso8601String());

      state = state.copyWith(
        items: items,
        isLoading: false,
        lastDownloadedStore: storeDescription,
        lastDownloadedStoreCode: storeCode,
        itemsDownloaded: true, // <-- Add this
        itemsDownloadedAt: now, // <-- Add this
      );

      _logger.i('Items downloaded successfully for store: $storeDescription');
    } catch (e) {
      _logger.e('Error downloading items: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Load local items with pagination
  // Future<void> loadLocalItems({String? searchQuery}) async {
  //   state = state.copyWith(
  //     isLoading: true,
  //     error: null,
  //     currentPage: 0,
  //     localItems: [],
  //     hasMoreItems: true,
  //   );

  //   try {
  //     final database = ref.read(appDatabaseProvider);
  //     final itemDataList = await _repository.getLocalItems(
  //       database: database,
  //       limit: _pageSize,
  //       offset: 0,
  //       searchQuery: searchQuery,
  //     );

  //     // Convert ItemData to Item
  //     final items = itemDataList.map(_itemDataToItem).toList();

  //     state = state.copyWith(
  //       localItems: items,
  //       isLoading: false,
  //       hasMoreItems: items.length == _pageSize,
  //       currentPage: 1,
  //     );
  //   } catch (e) {
  //     state = state.copyWith(isLoading: false, error: e.toString());
  //   }
  // }

  /// Load local items with pagination and calculated available quantities
  Future<void> loadLocalItems({
    String? searchQuery,
    int? mainCategoryId,
    bool clearCategory = false,
  }) async {
    final effectiveCategoryId =
        clearCategory ? null : (mainCategoryId ?? state.selectedCategoryId);
    state = state.copyWith(
      isLoading: true,
      error: null,
      currentPage: 0,
      localItems: [],
      hasMoreItems: true,
      selectedCategoryId: effectiveCategoryId,
      clearSelectedCategory: clearCategory,
    );

    try {
      final database = ref.read(appDatabaseProvider);
      final categories = await database.getMainCategories();
      final items = await _repository.getLocalItemsWithAvailableQty(
        database: database,
        limit: _pageSize,
        offset: 0,
        searchQuery: searchQuery,
        mainCategoryId: effectiveCategoryId,
      );

      state = state.copyWith(
        localItems: items,
        categories: categories,
        isLoading: false,
        hasMoreItems: items.length == _pageSize,
        currentPage: 1,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Load more items (pagination)
  // Future<void> loadMoreItems({String? searchQuery}) async {
  //   if (state.isLoadingMore || !state.hasMoreItems) return;

  //   state = state.copyWith(isLoadingMore: true);

  //   try {
  //     final database = ref.read(appDatabaseProvider);
  //     final newItemDataList = await _repository.getLocalItems(
  //       database: database,
  //       limit: _pageSize,
  //       offset: state.currentPage * _pageSize,
  //       searchQuery: searchQuery,
  //     );

  //     // Convert ItemData to Item
  //     final newItems = newItemDataList.map(_itemDataToItem).toList();
  //     final updatedItems = [...state.localItems, ...newItems];

  //     state = state.copyWith(
  //       localItems: updatedItems,
  //       isLoadingMore: false,
  //       hasMoreItems: newItems.length == _pageSize,
  //       currentPage: state.currentPage + 1,
  //     );
  //   } catch (e) {
  //     state = state.copyWith(isLoadingMore: false, error: e.toString());
  //   }
  // }

  /// Load more items with calculated available quantities
  Future<void> loadMoreItems({
    String? searchQuery,
    int? mainCategoryId,
  }) async {
    if (state.isLoadingMore || !state.hasMoreItems) return;

    state = state.copyWith(isLoadingMore: true);

    try {
      final database = ref.read(appDatabaseProvider);
      final newItems = await _repository.getLocalItemsWithAvailableQty(
        database: database,
        limit: _pageSize,
        offset: state.currentPage * _pageSize,
        searchQuery: searchQuery,
        mainCategoryId: mainCategoryId ?? state.selectedCategoryId,
      );

      final updatedItems = [...state.localItems, ...newItems];

      state = state.copyWith(
        localItems: updatedItems,
        isLoadingMore: false,
        hasMoreItems: newItems.length == _pageSize,
        currentPage: state.currentPage + 1,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    }
  }

  /// Search items
  Future<void> searchItems(String query) async {
    await loadLocalItems(searchQuery: query.isEmpty ? null : query);
  }

  /// Get local items count
  Future<int> getLocalItemsCount() async {
    try {
      final database = ref.read(appDatabaseProvider);
      return await _repository.getLocalItemsCount(database: database);
    } catch (e) {
      return 0;
    }
  }

  /// Load first 5 items for sales screen
  // Future<void> loadInitialSalesItems() async {
  //   _logger.d('Loading initial sales items');
  //   state = state.copyWith(isLoading: true, error: null);

  //   try {
  //     final database = ref.read(appDatabaseProvider);
  //     final itemDataList = await _repository.getLocalItems(
  //       database: database,
  //       limit: 5,
  //       offset: 0,
  //     );

  //     _logger.d('Initial sales items loaded: ${itemDataList.length}');

  //     // Convert ItemData to Item
  //     final items = itemDataList.map(_itemDataToItem).toList();

  //     state = state.copyWith(localItems: items, isLoading: false);
  //   } catch (e) {
  //     _logger.e('Error loading initial sales items: $e');
  //     state = state.copyWith(isLoading: false, error: e.toString());
  //   }
  // }

  /// Load initial sales items with calculated available quantities
  Future<void> loadInitialSalesItems() async {
    _logger.d('Loading initial sales items with available quantities');
    state = state.copyWith(isLoading: true, error: null);

    try {
      final database = ref.read(appDatabaseProvider);
      final items = await _repository.getLocalItemsWithAvailableQty(
        database: database,
        limit: 5,
        offset: 0,
      );

      _logger.d('Initial sales items loaded: ${items.length}');
      state = state.copyWith(localItems: items, isLoading: false);
    } catch (e) {
      _logger.e('Error loading initial sales items: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Load all items for product selection
  // Future<void> loadAllItems() async {
  //   try {
  //     final database = ref.read(appDatabaseProvider);
  //     final itemDataList = await _repository.getLocalItems(
  //       database: database,
  //       limit: 1000, // Load a large number
  //       offset: 0,
  //     );

  //     // Convert ItemData to Item
  //     final items = itemDataList.map(_itemDataToItem).toList();

  //     state = state.copyWith(localItems: items);
  //   } catch (e) {
  //     state = state.copyWith(error: e.toString());
  //   }
  // }

  /// Load all items with calculated available quantities
  Future<void> loadAllItems() async {
    try {
      final database = ref.read(appDatabaseProvider);
      final items = await _repository.getLocalItemsWithAvailableQty(
        database: database,
        limit: 1000,
        offset: 0,
      );

      state = state.copyWith(localItems: items);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// Clear all local items
  Future<void> clearAllItems() async {
    try {
      final database = ref.read(appDatabaseProvider);
      await _repository.clearLocalItems(database);
      await database.clearItemFree(); // <-- Also clear free items

      state = state.copyWith(
        items: [],
        localItems: [],
        lastDownloadedStore: null,
        lastDownloadedStoreCode: null,
        itemsDownloaded: false, // <-- Add this
        itemsDownloadedAt: null, // <-- Add this
        currentPage: 0, // <-- Reset pagination
        hasMoreItems: true, // <-- Reset pagination
        error: null, // <-- Clear errors
      );

      // Clear preferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('last_downloaded_store');
      await prefs.remove('last_downloaded_store_code');
      await prefs.remove('items_downloaded'); // <-- Add this
      await prefs.remove('items_downloaded_at'); // <-- Add this

      _logger.i('All items cleared successfully');
    } catch (e) {
      _logger.e('Error clearing items: $e');
      state = state.copyWith(error: e.toString());
    }
  }
}
