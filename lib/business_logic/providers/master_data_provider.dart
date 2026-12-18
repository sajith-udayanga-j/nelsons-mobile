import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/bank_data.dart';
import 'package:mobile_sales_app/business_logic/models/customer.dart';
import 'package:mobile_sales_app/business_logic/models/root.dart' as model;
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart' as db;
import 'package:mobile_sales_app/repository/master_data_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/branch.dart';
import '../models/cluster.dart';
import '../models/root.dart';
import '../models/store.dart';

class MasterDataState {
  final List<Cluster> clusters;
  final List<Branch> branches;
  final List<Store> stores;
  final List<Root> roots;
  final List<db.RootTableData> localRoots;
  final List<CustomerModel> customers;
  final List<db.CustomerData> localCustomers;
  final List<db.CustomerWithVisitInfo>
  localCustomersWithVisitInfo; // NEW: Add this
  final List<Bankdata> banks;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  final Cluster? selectedCluster;
  final Branch? selectedBranch;
  final bool hasMoreCustomers;
  final int currentPage;
  final bool customersDownloaded;
  final DateTime? customersDownloadedAt;

  MasterDataState({
    this.clusters = const [],
    this.branches = const [],
    this.stores = const [],
    this.roots = const [],
    this.localRoots = const [],
    this.customers = const [],
    this.localCustomers = const [],
    this.localCustomersWithVisitInfo = const [], // NEW: Add this
    this.banks = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.selectedCluster,
    this.selectedBranch,
    this.hasMoreCustomers = true,
    this.currentPage = 0,
    this.customersDownloaded = false,
    this.customersDownloadedAt,
  });

  MasterDataState copyWith({
    List<Cluster>? clusters,
    List<Branch>? branches,
    List<Store>? stores,
    List<Root>? roots,
    List<db.RootTableData>? localRoots,
    List<CustomerModel>? customers,
    List<db.CustomerData>? localCustomers,
    List<db.CustomerWithVisitInfo>?
    localCustomersWithVisitInfo, // NEW: Add this
    List<Bankdata>? banks,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    Cluster? selectedCluster,
    Branch? selectedBranch,
    bool? hasMoreCustomers,
    int? currentPage,
    bool? customersDownloaded,
    DateTime? customersDownloadedAt,
  }) {
    return MasterDataState(
      clusters: clusters ?? this.clusters,
      branches: branches ?? this.branches,
      stores: stores ?? this.stores,
      roots: roots ?? this.roots,
      localRoots: localRoots ?? this.localRoots,
      customers: customers ?? this.customers,
      localCustomers: localCustomers ?? this.localCustomers,
      localCustomersWithVisitInfo:
          localCustomersWithVisitInfo ??
          this.localCustomersWithVisitInfo, // NEW: Add this
      banks: banks ?? this.banks,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      selectedCluster: selectedCluster ?? this.selectedCluster,
      selectedBranch: selectedBranch ?? this.selectedBranch,
      hasMoreCustomers: hasMoreCustomers ?? this.hasMoreCustomers,
      currentPage: currentPage ?? this.currentPage,
      customersDownloaded: customersDownloaded ?? this.customersDownloaded,
      customersDownloadedAt:
          customersDownloadedAt ?? this.customersDownloadedAt,
    );
  }
}

class MasterDataNotifier extends StateNotifier<MasterDataState> {
  final MasterDataRepository _repository = MasterDataRepository();
  final Ref ref;
  static const int _pageSize = 20;

  MasterDataNotifier(this.ref) : super(MasterDataState()) {
    _initializeDownloadStatus(); // NEW: Initialize download status
  }

  // NEW: Initialize download status from SharedPreferences
  Future<void> _initializeDownloadStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final customersDownloaded =
          prefs.getBool('customers_downloaded') ?? false;
      final customersDownloadedAtString = prefs.getString(
        'customers_downloaded_at',
      );
      DateTime? customersDownloadedAt;

      if (customersDownloadedAtString != null) {
        customersDownloadedAt = DateTime.tryParse(customersDownloadedAtString);
      }

      state = state.copyWith(
        customersDownloaded: customersDownloaded,
        customersDownloadedAt: customersDownloadedAt,
      );
    } catch (e) {
      // Handle initialization error silently
    }
  }

  void resetCustomersDownloaded() {
    state = state.copyWith(
      customersDownloaded: false,
      customersDownloadedAt: null,
    );
  }

  // NEW: Load local roots from database
  Future<void> loadLocalRoots() async {
    try {
      final database = ref.read(appDatabaseProvider);
      final localRoots = await _repository.getLocalRoots(database: database);
      state = state.copyWith(localRoots: localRoots);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> fetchAndSaveRoots() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final database = ref.read(appDatabaseProvider);
      final selectedCluster = state.selectedCluster;
      if (selectedCluster == null) {
        throw Exception('Please select a cluster before downloading routes');
      }
      final roots = await _repository.fetchRootsAndSave(
        database,
        clusterCode: selectedCluster.code,
      );

      // Convert model.Root to RootTableData for local storage
      final localRoots = await _repository.getLocalRoots(database: database);

      state = state.copyWith(
        roots: roots,
        localRoots: localRoots,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to fetch roots: ${e.toString()}',
      );
    }
  }

  // NEW: Save download status to SharedPreferences
  Future<void> _saveCustomerDownloadStatus(bool downloaded) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('customers_downloaded', downloaded);
      if (downloaded) {
        await prefs.setString(
          'customers_downloaded_at',
          DateTime.now().toIso8601String(),
        );
      } else {
        await prefs.remove('customers_downloaded_at');
      }
    } catch (e) {
      // Handle save error silently
    }
  }

  int _clusterRequestSeq = 0;

  Future<void> selectCluster(Cluster? cluster) async {
    final requestSeq = ++_clusterRequestSeq;
    state = state.copyWith(
      selectedCluster: cluster,
      selectedBranch: null,
      branches: [],
      error: null,
    );
    if (cluster == null) return;

    try {
      final branches = await _repository.fetchBranches(cluster: cluster.code);
      if (requestSeq != _clusterRequestSeq) return;
      state = state.copyWith(branches: branches);
    } catch (e) {
      if (requestSeq != _clusterRequestSeq) return;
      state = state.copyWith(error: 'Failed to load branches: $e');
    }
  }

  Future<void> setSelectedCluster(Cluster cluster) async {
    state = state.copyWith(selectedCluster: cluster);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('clusterCode', cluster.code);
      await prefs.setString('clusterDescription', cluster.description);
    } catch (_) {
      // Ignore prefs write errors
    }
  }

  void selectBranch(Branch? branch) {
    state = state.copyWith(selectedBranch: branch);
  }

  Future<void> fetchAllMasterData() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final clusters = await _repository.fetchClusters();
      final roots = await _repository.fetchRoots();
      state = state.copyWith(
        clusters: clusters,
        roots: roots,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  // Individual fetch for clusters
  Future<void> fetchClusters() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final clusters = await _repository.fetchClusters();
      state = state.copyWith(clusters: clusters, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchBranches(String cluster) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final branches = await _repository.fetchBranches(cluster: cluster);
      state = state.copyWith(branches: branches, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchStores(String cluster, String branch) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final stores = await _repository.fetchStores(
        cluster: cluster,
        branch: branch,
      );
      state = state.copyWith(stores: stores, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  // Individual fetch for roots
  Future<void> fetchRoots() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final roots = await _repository.fetchRoots();
      state = state.copyWith(roots: roots, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchCustomers({required String routeCode}) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final database = ref.read(appDatabaseProvider);
      // Get the logged-in user from DB
      final prefs = await SharedPreferences.getInstance();
      final username = prefs.getString('username') ?? '';
      final userLogin = await database.getCurrentUserLogin(username);

      final cluster = userLogin?.cluster ?? '';
      final branch = userLogin?.branch ?? '';

      final (customers, _) = await _repository.fetchCustomersAndBanks(
        cluster: cluster,
        branch: branch,
        routeCode: routeCode,
      );
      // Insert into local DB
      await database.insertCustomers(customers);

      final banks = await _repository.fetchBanks(cluster: cluster);
      await database.delete(database.bankDetails).go();
      await database.insertBankDetails(banks);

      // NEW: Mark customers as downloaded and save status
      await _saveCustomerDownloadStatus(true);

      state = state.copyWith(
        customers: customers,
        banks: banks,
        isLoading: false,
        customersDownloaded: true, // NEW
        customersDownloadedAt: DateTime.now(), // NEW
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  // Load initial customers
  Future<void> loadLocalCustomers({String? searchQuery}) async {
    state = state.copyWith(
      isLoading: true,
      error: null,
      currentPage: 0,
      localCustomers: [],
      hasMoreCustomers: true,
    );

    try {
      final database = ref.read(appDatabaseProvider);
      final customers = await _repository.getLocalCustomers(
        database: database,
        limit: _pageSize,
        offset: 0,
        searchQuery: searchQuery,
      );

      state = state.copyWith(
        localCustomers: customers,
        isLoading: false,
        hasMoreCustomers: customers.length == _pageSize,
        currentPage: 1,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  // Load more customers (pagination)
  Future<void> loadMoreCustomers({String? searchQuery}) async {
    if (state.isLoadingMore || !state.hasMoreCustomers) return;

    state = state.copyWith(isLoadingMore: true);

    try {
      final database = ref.read(appDatabaseProvider);
      final newCustomers = await _repository.getLocalCustomers(
        database: database,
        limit: _pageSize,
        offset: state.currentPage * _pageSize,
        searchQuery: searchQuery,
      );

      final updatedCustomers = [...state.localCustomers, ...newCustomers];

      state = state.copyWith(
        localCustomers: updatedCustomers,
        isLoadingMore: false,
        hasMoreCustomers: newCustomers.length == _pageSize,
        currentPage: state.currentPage + 1,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    }
  }

  // Search customers
  Future<void> searchCustomers(String query) async {
    await loadLocalCustomers(searchQuery: query.isEmpty ? null : query);
  }

  // Fetch stores using cluster and branch from user_login table
  Future<void> fetchStoresFromUserLogin() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final database = ref.read(appDatabaseProvider);
      // Get the logged-in user from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final username = prefs.getString('username') ?? '';

      if (username.isEmpty) {
        throw Exception('No logged-in user found');
      }

      final userLogin = await database.getCurrentUserLogin(username);

      if (userLogin == null) {
        throw Exception('User login data not found');
      }

      final cluster = userLogin.cluster ?? '';
      final branch = userLogin.branch ?? '';

      if (cluster.isEmpty || branch.isEmpty) {
        throw Exception('Cluster or branch not found for user');
      }

      final stores = await _repository.fetchStores(
        cluster: cluster,
        branch: branch,
      );

      await database.insertStores(stores);
      state = state.copyWith(stores: stores, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<List<model.Root>> fetchRootsAndSave(
    db.AppDatabase database, {
    required String clusterCode,
  }) async {
    return await _repository.fetchRootsAndSave(
      database,
      clusterCode: clusterCode,
    );
  }

  void resetDownloadStates() {
    state = state.copyWith(
      customersDownloaded: false,
      customersDownloadedAt: null,
      stores: [],
      localRoots: [], // Clear local roots so they get re-fetched
    );
    _saveCustomerDownloadStatus(false);
  }

  // Add method to reset stores and roots
  Future<void> resetStoresAndRoots() async {
    state = state.copyWith(stores: [], localRoots: [], roots: []);
  }

  // NEW: Load customers with visit info (OPTIMIZED)
  Future<void> loadLocalCustomersWithVisitInfo({String? searchQuery}) async {
    state = state.copyWith(
      isLoading: true,
      error: null,
      currentPage: 0,
      localCustomersWithVisitInfo: [],
      hasMoreCustomers: true,
    );

    try {
      final database = ref.read(appDatabaseProvider);
      final customersWithVisitInfo = await _repository
          .getLocalCustomersWithVisitInfo(
            database: database,
            limit: _pageSize,
            offset: 0,
            searchQuery: searchQuery,
          );

      state = state.copyWith(
        localCustomersWithVisitInfo: customersWithVisitInfo,
        isLoading: false,
        hasMoreCustomers: customersWithVisitInfo.length == _pageSize,
        currentPage: 1,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  // NEW: Load more customers with visit info (OPTIMIZED)
  Future<void> loadMoreCustomersWithVisitInfo({String? searchQuery}) async {
    if (state.isLoadingMore || !state.hasMoreCustomers) return;

    state = state.copyWith(isLoadingMore: true);

    try {
      final database = ref.read(appDatabaseProvider);
      final newCustomersWithVisitInfo = await _repository
          .getLocalCustomersWithVisitInfo(
            database: database,
            limit: _pageSize,
            offset: state.currentPage * _pageSize,
            searchQuery: searchQuery,
          );

      final updatedCustomersWithVisitInfo = [
        ...state.localCustomersWithVisitInfo,
        ...newCustomersWithVisitInfo,
      ];

      state = state.copyWith(
        localCustomersWithVisitInfo: updatedCustomersWithVisitInfo,
        isLoadingMore: false,
        hasMoreCustomers: newCustomersWithVisitInfo.length == _pageSize,
        currentPage: state.currentPage + 1,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    }
  }

  // NEW: Search customers with visit info (OPTIMIZED)
  Future<void> searchCustomersWithVisitInfo(String query) async {
    await loadLocalCustomersWithVisitInfo(
      searchQuery: query.isEmpty ? null : query,
    );
  }
}

final masterDataProvider =
    StateNotifierProvider<MasterDataNotifier, MasterDataState>((ref) {
      return MasterDataNotifier(ref);
    });
