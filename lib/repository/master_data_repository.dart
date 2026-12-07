import 'dart:convert';

import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/bank_data.dart';
import 'package:mobile_sales_app/business_logic/models/branch.dart';
import 'package:mobile_sales_app/business_logic/models/client.dart';
import 'package:mobile_sales_app/business_logic/models/cluster.dart';
import 'package:mobile_sales_app/business_logic/models/customer.dart';
// import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/business_logic/models/root.dart' as model;
import 'package:mobile_sales_app/business_logic/models/store.dart' as model;
import 'package:mobile_sales_app/core/services/api_service.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';

class MasterDataRepository {
  final ApiService _apiService = ApiService();
  Logger _logger = Logger();

  // Future<List<Cluster>> fetchClusters() async {
  //   try {
  //     final response = await _apiService.get(_apiService.getClusters);
  //     Logger().d('Response Text: $response');
  //     final List<dynamic> dataList =
  //         response is List ? response : (response['clusters'] ?? []);
  //     Logger().d('Parsed Data List: $dataList');
  //     return dataList.map((json) => Cluster.fromJson(json)).toList();
  //   } catch (e) {
  //     Logger().e('Error fetching clusters: $e');
  //     rethrow;
  //   }
  // }

  // Future<List<Cluster>> fetchClusters() async {
  //   try {
  //     final response = await _apiService.get(_apiService.getClusters);
  //     // Logger().d('Response Text: $response');
  //     dynamic decoded;
  //     if (response is String) {
  //       decoded = jsonDecode(response);
  //     } else {
  //       decoded = response;
  //     }
  //     final List<dynamic> dataList =
  //         decoded is List ? decoded : (decoded['clusters'] ?? []);
  //     // Logger().d('Parsed Data List: $dataList');
  //     return dataList.map((json) => Cluster.fromJson(json)).toList();
  //   } catch (e) {
  //     _logger.e('Error fetching clusters: $e');
  //     rethrow;
  //   }
  // }

  /// Get local customers with visit counts (OPTIMIZED)
  Future<List<CustomerWithVisitInfo>> getLocalCustomersWithVisitInfo({
    required AppDatabase database,
    int limit = 20,
    int offset = 0,
    String? searchQuery,
  }) async {
    try {
      return await database.getCustomersWithLatestVisitInfo(
        limit: limit,
        offset: offset,
        searchQuery: searchQuery,
      );
    } catch (e) {
      _logger.e('Error fetching local customers with visit info: $e');
      rethrow;
    }
  }

  Future<List<Cluster>> fetchClusters() async {
    try {
      final response = await _apiService.get(_apiService.getClusters);
      if (response is! Map<String, dynamic>) {
        throw Exception('Invalid response format: $response');
      }
      final nestedData = response['data'];
      final clusters =
          nestedData is Map<String, dynamic>
              ? nestedData['clusters']
              : response['clusters'];
      final List<dynamic> dataList = clusters is List ? clusters : const [];
      return dataList.map((json) => Cluster.fromJson(json)).toList();
    } catch (e) {
      _logger.e('Error fetching clusters: $e');
      rethrow;
    }
  }

  // Future<List<Branch>> fetchBranches({required String cluster}) async {
  //   try {
  //     final response = await _apiService.post(
  //       _apiService.getBranches,
  //       data: {'cluster': cluster},
  //       formData: false, // Use JSON now
  //     );
  //     dynamic decoded;
  //     if (response is String) {
  //       decoded = jsonDecode(response);
  //     } else {
  //       decoded = response;
  //     }
  //     final branchData = decoded['branch'];
  //     if (branchData is String && branchData == "No data") {
  //       return [];
  //     }
  //     final List<dynamic> dataList = branchData is List ? branchData : [];
  //     return dataList.map((json) => Branch.fromJson(json)).toList();
  //   } catch (e) {
  //     _logger.e('Error fetching branches: $e');
  //     rethrow;
  //   }
  // }

  Future<List<Branch>> fetchBranches({required String cluster}) async {
    try {
      final response = await _apiService.post(
        _apiService.getBranches,
        data: {'cluster': cluster},
      );
      if (response is! Map<String, dynamic>) {
        throw Exception('Invalid response format: $response');
      }
      final List<dynamic> dataList = response['branch'];
      // if (dataList is String && dataList == "No data") {
      //   return [];
      // }
      return dataList.map((json) => Branch.fromJson(json)).toList();
    } catch (e) {
      _logger.e('Error fetching branches: $e');
      rethrow;
    }
  }

  // Future<List<model.Store>> fetchStores({
  //   required String cluster,
  //   required String branch,
  // }) async {
  //   try {
  //     final response = await _apiService.post(
  //       _apiService.getStores,
  //       queryParameters: {'cl': cluster, 'bc': branch},
  //     );
  //     final List<dynamic> dataList =
  //         response is List ? response : (response['store'] ?? []);
  //     return dataList.map((json) => model.Store.fromJson(json)).toList();
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  // Future<List<model.Store>> fetchStores({
  //   required String cluster,
  //   required String branch,
  // }) async {
  //   try {
  //     final response = await _apiService.post(
  //       _apiService.getStores,
  //       data: {'cl': cluster, 'bc': branch},
  //       formData: false,
  //     );

  //     dynamic decoded;
  //     if (response is String) {
  //       decoded = jsonDecode(response);
  //     } else {
  //       decoded = response;
  //     }

  //     _logger.d('Stores Response: $response');

  //     // Updated parsing logic to match the API response structure
  //     final List<dynamic> dataList;
  //     if (decoded is List) {
  //       dataList = decoded;
  //     } else if (decoded['data'] != null && decoded['data']['stores'] != null) {
  //       dataList = decoded['data']['stores'];
  //     } else if (decoded['stores'] != null) {
  //       dataList = decoded['stores'];
  //     } else {
  //       dataList = [];
  //     }

  //     _logger.d('Parsed Store List: $dataList');

  //     return dataList.map((json) => model.Store.fromJson(json)).toList();
  //   } catch (e) {
  //     _logger.e('Error fetching stores: $e');
  //     rethrow;
  //   }
  // }

  Future<List<model.Store>> fetchStores({
    required String cluster,
    required String branch,
  }) async {
    try {
      final response = await _apiService.post(
        _apiService.getStores,
        data: {'cl': cluster, 'bc': branch},
      );

      if (response is! Map<String, dynamic>) {
        throw Exception('Invalid response format: $response');
      }

      _logger.d('Stores Response: $response');

      // Fix: Parse stores from response['data']['stores']
      final List<dynamic> dataList = response['data']?['stores'] ?? [];

      _logger.d('Parsed Store List: $dataList');

      return dataList.map((json) => model.Store.fromJson(json)).toList();
    } catch (e) {
      _logger.e('Error fetching stores: $e');
      rethrow;
    }
  }

  // Future<List<model.Root>> fetchRoots() async {
  //   try {
  //     final response = await _apiService.get(_apiService.getRoots);
  //     final List<dynamic> dataList =
  //         response is List ? response : (response['roots'] ?? []);
  //     return dataList.map((json) => model.Root.fromJson(json)).toList();
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<List<model.Root>> fetchRoots({String? clusterCode}) async {
    try {
      final response = await _apiService.get(
        _apiService.getRoots,
        queryParameters: clusterCode == null ? null : {'cl': clusterCode},
      );
      return _parseRoots(response);
    } catch (e, stack) {
      _logger.e('Error fetching roots', error: e, stackTrace: stack);
      rethrow;
    }
  }

  Future<List<model.Root>> fetchRootsAndSave(
    AppDatabase database, {
    required String clusterCode,
  }) async {
    try {
      final raw = await _apiService.get(
        _apiService.getRoots,
        queryParameters: {'cl': clusterCode},
      );
      final roots = _parseRoots(raw);

      await database.insertRoots(roots);

      return roots;
    } catch (e) {
      _logger.e('Error fetching/saving roots: $e');
      rethrow;
    }
  }

  List<model.Root> _parseRoots(dynamic response) {
    final decoded = response is String ? jsonDecode(response) : response;
    final List<dynamic> dataList;

    if (decoded is List) {
      dataList = decoded;
    } else if (decoded is Map<String, dynamic>) {
      final data = decoded['data'];
      final roots =
          data is Map<String, dynamic> ? data['roots'] : decoded['roots'];
      dataList = roots is List ? roots : const [];
    } else {
      throw FormatException('Invalid routes response format');
    }

    return dataList
        .whereType<Map>()
        .map((json) => model.Root.fromJson(Map<String, dynamic>.from(json)))
        .toList();
  }

  // JSON
  /// Fetch customers from API and parse JSON response, also fetching bank details
  // Future<(List<CustomerModel>, List<Bankdata>)> fetchCustomersAndBanks({
  //   required String cluster,
  //   required String branch,
  // }) async {
  //   try {
  //     final response = await _apiService.post(
  //       _apiService.getCustomers,
  //       data: {'cl': cluster, 'bc': branch},
  //       formData: false,
  //     );
  //     dynamic decoded;
  //     if (response is String) {
  //       decoded = jsonDecode(response);
  //     } else {
  //       decoded = response;
  //     }
  //     final List<dynamic> customerList =
  //         decoded is List ? decoded : (decoded['customers'] ?? []);
  //     final List<dynamic> bankList =
  //         decoded is List ? [] : (decoded['bank_details'] ?? []);
  //     _logger.d('Customer Response: $response');
  //     _logger.d('Parsed Customer List: $customerList');
  //     _logger.d('Parsed Bank List: $bankList');
  //     final customers =
  //         customerList.map((json) => CustomerModel.fromJson(json)).toList();
  //     final banks = bankList.map((json) => Bankdata.fromJson(json)).toList();
  //     return (customers, banks);
  //   } catch (e) {
  //     _logger.e('Error fetching customers/banks: $e');
  //     rethrow;
  //   }
  // }

  Future<(List<CustomerModel>, List<Bankdata>)> fetchCustomersAndBanks({
    required String cluster,
    required String branch,
    required String routeCode,
  }) async {
    try {
      final response = await _apiService.post(
        _apiService.getCustomers,
        data: {'cl': cluster, 'bc': branch, 'route': routeCode},
      );

      if (response is! Map<String, dynamic>) {
        throw Exception('Invalid response format: $response');
      }

      final data = response['data'];
      final payload = data is Map<String, dynamic> ? data : response;
      final customerList =
          payload['customers'] is List
              ? payload['customers'] as List
              : const [];
      final bankList =
          payload['bank_details'] is List
              ? payload['bank_details'] as List
              : const [];
      _logger.d('Parsed Customer List: $customerList');
      _logger.d('Parsed Bank List: $bankList');
      final customers =
          customerList
              .whereType<Map>()
              .map(
                (json) =>
                    CustomerModel.fromJson(Map<String, dynamic>.from(json)),
              )
              .toList();
      final banks =
          bankList
              .whereType<Map>()
              .map((json) => Bankdata.fromJson(Map<String, dynamic>.from(json)))
              .toList();
      return (customers, banks);
    } catch (e) {
      _logger.e('Error fetching customers/banks: $e');
      rethrow;
    }
  }

  Future<List<Bankdata>> fetchBanks({required String cluster}) async {
    try {
      final response = await _apiService.get(
        _apiService.getBanks,
        queryParameters: {'cl': cluster},
      );
      if (response is! Map<String, dynamic>) {
        throw Exception('Invalid bank response format: $response');
      }

      final data = response['data'];
      final payload = data is Map<String, dynamic> ? data : response;
      final bankList =
          payload['banks'] is List ? payload['banks'] as List : const [];

      return bankList
          .whereType<Map>()
          .map((json) => Bankdata.fromJson(Map<String, dynamic>.from(json)))
          .toList();
    } catch (e, stackTrace) {
      _logger.e(
        'Error fetching bank details',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  // Future<List<Client>> fetchClients({
  //   required String cluster,
  //   required String branch,
  // }) async {
  //   try {
  //     final response = await _apiService.post(
  //       _apiService.getClients,
  //       formData: false,
  //     );
  //     dynamic decoded;
  //     if (response is String) {
  //       decoded = jsonDecode(response);
  //     } else {
  //       decoded = response;
  //     }
  //     final List<dynamic> clientsList =
  //         decoded is List ? decoded : (decoded['clients'] ?? []);
  //     final clients = clientsList.map((json) => Client.fromJson(json)).toList();
  //     return clients;
  //   } catch (e) {
  //     _logger.e('Error fetching clients: $e');
  //     rethrow;
  //   }
  // }

  Future<List<Client>> fetchClients({
    required String cluster,
    required String branch,
  }) async {
    try {
      final response = await _apiService.post(_apiService.getClients);

      if (response is! Map<String, dynamic>) {
        throw Exception('Invalid response format: $response');
      }

      final List<dynamic> clientsList = response['clients'] ?? [];

      final clients = clientsList.map((json) => Client.fromJson(json)).toList();
      return clients;
    } catch (e) {
      _logger.e('Error fetching clients: $e');
      rethrow;
    }
  }

  // Local database methods
  Future<List<CustomerData>> getLocalCustomers({
    required AppDatabase database,
    int limit = 20,
    int offset = 0,
    String? searchQuery,
  }) async {
    try {
      return await database.getCustomers(
        limit: limit,
        offset: offset,
        searchQuery: searchQuery,
      );
    } catch (e) {
      _logger.e('Error fetching local customers: $e');
      rethrow;
    }
  }

  Future<int> getLocalCustomerCount({
    required AppDatabase database,
    String? searchQuery,
  }) async {
    try {
      return await database.getCustomerCount(searchQuery: searchQuery);
    } catch (e) {
      _logger.e('Error getting customer count: $e');
      return 0;
    }
  }

  // NEW: Get local roots from database
  Future<List<RootTableData>> getLocalRoots({
    required AppDatabase database,
  }) async {
    try {
      return await database.getRoots();
    } catch (e) {
      _logger.e('Error fetching local roots: $e');
      rethrow;
    }
  }

  // NEW: Get local roots count
  Future<int> getLocalRootsCount({required AppDatabase database}) async {
    try {
      return await database.getRootsCount();
    } catch (e) {
      _logger.e('Error getting roots count: $e');
      return 0;
    }
  }
}
