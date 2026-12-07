import 'dart:convert';
import 'package:logger/logger.dart';
// import 'package:mobile_sales_app/business_logic/models/receipt.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/services/api_service.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';

// import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';

class CollectionRepository {
  final AppDatabase _database;
  final ApiService _apiService = ApiService();
  final Logger _logger = Logger();

  CollectionRepository(this._database);

  // Future<List<Map<String, dynamic>>> downloadCollectionData({
  //   required String cluster,
  //   required String branch,
  //   required String storeCode,
  //   required String rootCode,
  //   required String username,
  //   required AppDatabase database,
  // }) async {
  //   try {
  //     final response = await _apiService.post(
  //       _apiService.getCollections,
  //       data: {
  //         'user': username,
  //         'cl': cluster,
  //         'bc': branch,
  //         'store': storeCode,
  //         'root': rootCode,
  //       },
  //     );

  //     if (response is! Map<String, dynamic>) {
  //       throw Exception('Invalid response format: $response');
  //     }

  //     // Extract the sale_det array safely
  //     final List<dynamic> saleDetJson = response['data']?['sale_det'] ?? [];

  //     // Convert to List<Map<String, dynamic>>
  //     final List<Map<String, dynamic>> arrearsData =
  //         saleDetJson.map((item) => Map<String, dynamic>.from(item)).toList();

  //     // Clear existing data first
  //     await database.clearArrearsData();

  //     // Insert arrears data into the database
  //     await database.insertArrearsData(arrearsData);

  //     _logger.i('Downloaded ${arrearsData.length} collection records');
  //     return arrearsData;
  //   } catch (e) {
  //     _logger.e('Error downloading collection data: $e');
  //     rethrow;
  //   }
  // }

  /// Get arrears list items for a specific mobRef
  Future<List<ArrearsListItemData>> getArrearsListItems(String mobRef) async {
    try {
      return await _database.getArrearsListItems(mobRef);
    } catch (e) {
      _logger.e('Error getting arrears list items: $e');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> downloadCollectionData({
    required String cluster,
    required String branch,
    required String storeCode,
    required String rootCode,
    required String username,
    required AppDatabase database,
  }) async {
    try {
      final response = await _apiService.post(
        _apiService.getCollections,
        data: {
          'user': username,
          'cl': cluster,
          'bc': branch,
          'store': storeCode,
          'route': rootCode,
        },
      );

      final saleDetJson = _parseSalesResponse(response);
      final arrearsData =
          saleDetJson
              .map((record) => _normalizeCollectionRecord(record, rootCode))
              .toList();

      // Prepare items for ArrearsListItem table
      final List<Map<String, dynamic>> arrearsItems = [];
      for (final record in arrearsData) {
        final mobRef = record['mob_ref']?.toString() ?? '';
        final items = record['items'] as List<dynamic>? ?? [];
        for (final itemName in items) {
          arrearsItems.add({
            'mob_ref': mobRef,
            'item_name': itemName.toString(),
          });
        }
      }

      // Clear existing data first
      await database.clearArrearsData();
      await database.clearArrearsListItems();

      // Insert arrears data into the database
      await database.insertArrearsData(arrearsData);

      // Insert items into the database
      await database.insertArrearsListItems(arrearsItems);

      _logger.i(
        'Downloaded ${arrearsData.length} collection records and ${arrearsItems.length} items',
      );
      return arrearsData;
    } catch (e) {
      _logger.e('Error downloading collection data: $e');
      rethrow;
    }
  }

  List<Map<String, dynamic>> _parseSalesResponse(dynamic response) {
    dynamic decoded = response;

    if (response is String) {
      final text = response.trim();
      if (text.isEmpty) return [];

      try {
        decoded = jsonDecode(text);
      } on FormatException {
        final records = <Map<String, dynamic>>[];
        for (final line in text.split(RegExp(r'\r?\n'))) {
          final trimmed = line.trim();
          if (trimmed.isEmpty) continue;
          final record = jsonDecode(trimmed);
          if (record is Map) {
            records.add(Map<String, dynamic>.from(record));
          }
        }
        return records;
      }
    }

    if (decoded is List) {
      return decoded
          .whereType<Map>()
          .map((record) => Map<String, dynamic>.from(record))
          .toList();
    }

    if (decoded is Map) {
      final responseMap = Map<String, dynamic>.from(decoded);
      final data =
          responseMap['data'] is Map
              ? Map<String, dynamic>.from(responseMap['data'] as Map)
              : responseMap;
      final records = data['sale_det'] ?? data['sales'] ?? data['data'];
      if (records is List) {
        return records
            .whereType<Map>()
            .map((record) => Map<String, dynamic>.from(record))
            .toList();
      }
    }

    throw FormatException('Invalid collection response format');
  }

  Map<String, dynamic> _normalizeCollectionRecord(
    Map<String, dynamic> record,
    String rootCode,
  ) {
    final customer =
        record['customer'] is Map
            ? Map<String, dynamic>.from(record['customer'] as Map)
            : <String, dynamic>{};
    final address = [
          customer['address_01'],
          customer['address_02'],
          customer['address_03'],
        ]
        .where((part) => part != null && part.toString().trim().isNotEmpty)
        .map((part) => part.toString().trim())
        .join(', ');

    return {
      ...record,
      'mob_ref':
          record['mob_ref']?.toString() ?? record['id']?.toString() ?? '',
      'nno': record['nno']?.toString() ?? '',
      'cus_id':
          record['cus_id']?.toString() ??
          record['customer_id']?.toString() ??
          '',
      'balance':
          record['balance']?.toString() ??
          record['balance_amount']?.toString() ??
          '0',
      'store':
          record['store']?.toString() ?? record['store_id']?.toString() ?? '',
      'root': record['root']?.toString() ?? rootCode,
      'c_name':
          customer['name']?.toString() ?? record['c_name']?.toString() ?? '',
      'c_address':
          address.isNotEmpty
              ? address
              : (record['c_address']?.toString() ?? ''),
      'nic': customer['nic']?.toString() ?? record['nic']?.toString() ?? '',
      'tp':
          customer['contact_01']?.toString() ??
          customer['contact_02']?.toString() ??
          record['tp']?.toString() ??
          '',
      'items': record['items'] is List ? record['items'] : const [],
    };
  }

  /// Get payment summary for a mobRef
  Future<Map<String, dynamic>> getPaymentSummary(String mobRef) async {
    try {
      final receipts =
          await (_database.select(_database.receipt)
            ..where((tbl) => tbl.agreementNo.equals(mobRef))).get();

      double totalPaid = 0.0;
      for (final receipt in receipts) {
        totalPaid += receipt.paidAmount ?? 0.0;
      }

      return {
        'totalPaid': totalPaid,
        'paymentCount': receipts.length,
        'lastPaymentDate': receipts.isNotEmpty ? receipts.last.date : null,
      };
    } catch (e) {
      _logger.e('Error getting payment summary: $e');
      return {'totalPaid': 0.0, 'paymentCount': 0, 'lastPaymentDate': null};
    }
  }

  Future<List<ArrearsListData>> getLocalArrearsData({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
    PaymentFilter paymentFilter = PaymentFilter.all, // Add this parameter
  }) async {
    try {
      return await _database.getArrearsList(
        limit: limit,
        offset: offset,
        searchQuery: searchQuery,
        paymentFilter: paymentFilter, // Pass to database
      );
    } catch (e) {
      _logger.e('Error getting local arrears data: $e');
      rethrow;
    }
  }

  Future<int> getLocalArrearsCount({
    String? searchQuery,
    PaymentFilter paymentFilter = PaymentFilter.all, // Add this parameter
  }) async {
    try {
      return await _database.getArrearsCount(
        searchQuery: searchQuery,
        paymentFilter: paymentFilter, // Pass to database
      );
    } catch (e) {
      _logger.e('Error getting local arrears count: $e');
      return 0;
    }
  }

  Future<List<ReceiptData>> getLocalReceipts({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
  }) async {
    try {
      return await _database.getReceipts(
        limit: limit,
        offset: offset,
        searchQuery: searchQuery,
      );
    } catch (e) {
      _logger.e('Error getting local receipts: $e');
      rethrow;
    }
  }

  Future<int> getLocalReceiptsCount({String? searchQuery}) async {
    try {
      return await _database.getReceiptsCount(searchQuery: searchQuery);
    } catch (e) {
      _logger.e('Error getting local receipts count: $e');
      return 0;
    }
  }

  Future<void> clearLocalArrearsData() async {
    try {
      await _database.clearArrearsData();
    } catch (e) {
      _logger.e('Error clearing local arrears data: $e');
      rethrow;
    }
  }

  Future<void> clearLocalReceipts() async {
    try {
      await _database.clearReceipts();
    } catch (e) {
      _logger.e('Error clearing local receipts: $e');
      rethrow;
    }
  }
}
