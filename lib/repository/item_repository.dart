import 'dart:convert';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart' as model;
import 'package:mobile_sales_app/business_logic/models/item_free.dart';
import 'package:mobile_sales_app/business_logic/models/main_category.dart';
import 'package:mobile_sales_app/core/services/api_service.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';

class ItemRepository {
  final ApiService _apiService = ApiService();
  final Logger _logger = Logger();

  // /// Fetch items and free items from API for a specific store
  // Future<Map<String, dynamic>> fetchItemsAndFree({
  //   required String cluster,
  //   required String branch,
  //   required String storeCode,
  // }) async {
  //   try {
  //     final response = await _apiService.post(
  //       _apiService.getItems,
  //       data: {'cl': cluster, 'bc': branch, 'store': storeCode},
  //       formData: false,
  //     );

  //     dynamic decoded;
  //     if (response is String) {
  //       decoded = jsonDecode(response);
  //     } else {
  //       decoded = response;
  //     }

  //     _logger.d('Items Response: $response');

  //     // Parse items and free items from response
  //     final List<dynamic> itemsList = decoded['items'] ?? [];
  //     final List<dynamic> freeList = decoded['item_free_list'] ?? [];

  //     return {
  //       'items': itemsList.map((json) => model.Item.fromJson(json)).toList(),
  //       'freeItems':
  //           freeList.map((json) => ItemFreeModel.fromJson(json)).toList(),
  //     };
  //   } catch (e) {
  //     _logger.e('Error fetching items: $e');
  //     rethrow;
  //   }
  // }

  /// Fetch items and free items from API for a specific store
  Future<Map<String, dynamic>> fetchItemsAndFree({
    required String cluster,
    required String branch,
    required String storeCode,
  }) async {
    try {
      final response = await _apiService.post(
        _apiService.getItems,
        data: {'cl': cluster, 'bc': branch, 'store': storeCode},
      );

      _logger.d('Items Response: $response');
      final parsed = _parseResponse(response);
      final itemsList = parsed.items;
      final freeList = parsed.freeItems;

      return {
        'items':
            itemsList
                .map((json) => model.Item.fromJson(_normalizeItem(json)))
                .toList(),
        'freeItems':
            freeList.map((json) => ItemFreeModel.fromJson(json)).toList(),
      };
    } catch (e) {
      _logger.e('Error fetching items: $e');
      rethrow;
    }
  }

  ({List<Map<String, dynamic>> items, List<Map<String, dynamic>> freeItems})
  _parseResponse(dynamic response) {
    dynamic decoded = response;
    if (response is String) {
      final text = response.trim();
      if (text.isEmpty) {
        return (
          items: <Map<String, dynamic>>[],
          freeItems: <Map<String, dynamic>>[],
        );
      }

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
        decoded = records;
      }
    }

    if (decoded is List) {
      final records =
          decoded
              .whereType<Map>()
              .map((record) => Map<String, dynamic>.from(record))
              .toList();
      return _splitRecords(records);
    }

    if (decoded is Map) {
      final responseMap = Map<String, dynamic>.from(decoded);
      final data =
          responseMap['data'] is Map
              ? Map<String, dynamic>.from(responseMap['data'] as Map)
              : responseMap;
      final items = _mapList(data['items']);
      final freeItems = _mapList(data['item_free_list']);
      if (items.isNotEmpty || freeItems.isNotEmpty) {
        return (items: items, freeItems: freeItems);
      }
    }

    throw FormatException('Invalid items response format');
  }

  ({List<Map<String, dynamic>> items, List<Map<String, dynamic>> freeItems})
  _splitRecords(List<Map<String, dynamic>> records) {
    final items = <Map<String, dynamic>>[];
    final freeItems = <Map<String, dynamic>>[];
    for (final record in records) {
      if (record.containsKey('no_of_items_free')) {
        freeItems.add(record);
      } else {
        items.add(record);
      }
    }
    return (items: items, freeItems: freeItems);
  }

  List<Map<String, dynamic>> _mapList(dynamic value) {
    if (value is! List) return <Map<String, dynamic>>[];
    return value
        .whereType<Map>()
        .map((record) => Map<String, dynamic>.from(record))
        .toList();
  }

  Map<String, dynamic> _normalizeItem(Map<String, dynamic> json) {
    return {
      ...json,
      'code': json['code'] ?? json['item_code'] ?? '',
      'name': json['name'] ?? json['description'] ?? '',
      'batch_no': json['batch_no']?.toString() ?? '',
      'store_code': json['store_code'] ?? json['store_id']?.toString() ?? '',
      'tax_rate': json['tax_rate'] ?? 0,
      'available_qty': json['available_qty'] ?? json['qty'] ?? 0,
    };
  }

  /// Get items from local database with pagination
  Future<List<ItemTableData>> getLocalItems({
    required AppDatabase database,
    int limit = 50,
    int offset = 0,
    String? searchQuery,
  }) async {
    return await database.getItems(
      limit: limit,
      offset: offset,
      searchQuery: searchQuery,
    );
  }

  /// Fetch main categories from API before downloading items
  Future<List<MainCategory>> fetchMainCategories({
    required String cluster,
    String? branch,
  }) async {
    try {
      final response = await _apiService.get(
        _apiService.getMainCategories,
        queryParameters: {
          'cl': cluster,
          if (branch != null && branch.isNotEmpty) 'bc': branch,
        },
      );

      final dynamic decoded =
          response is String ? jsonDecode(response) : response;
      final data = decoded is Map ? decoded['data'] : null;
      final rawList =
          data is Map ? (data['main_categories'] as List<dynamic>? ?? []) : [];

      return rawList
          .whereType<Map>()
          .map((e) => MainCategory.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      _logger.e('Error fetching main categories: $e');
      rethrow;
    }
  }

  /// Get items from local database with calculated available quantities
  Future<List<model.Item>> getLocalItemsWithAvailableQty({
    required AppDatabase database,
    int limit = 50,
    int offset = 0,
    String? searchQuery,
    int? mainCategoryId,
  }) async {
    final itemsWithQty = await database.getItemsWithAvailableQty(
      limit: limit,
      offset: offset,
      searchQuery: searchQuery,
      mainCategoryId: mainCategoryId,
    );

    return itemsWithQty
        .map(
          (itemWithQty) =>
              _itemDataToItem(itemWithQty.item, itemWithQty.availableQty),
        )
        .toList();
  }

  /// Get single item with available quantity by code
  Future<model.Item?> getItemWithAvailableQtyByCode({
    required AppDatabase database,
    required String code,
  }) async {
    final itemWithQty = await database.getItemWithAvailableQtyByCode(code);
    if (itemWithQty == null) return null;

    return _itemDataToItem(itemWithQty.item, itemWithQty.availableQty);
  }

  /// Get items count from local database
  Future<int> getLocalItemsCount({required AppDatabase database}) async {
    return await database.getItemsCount();
  }

  Future<void> clearLocalItems(AppDatabase database) async {
    await database.clearItems();
  }

  Future<void> saveFreeItems(
    AppDatabase database,
    List<dynamic> freeList,
  ) async {
    final freeItems =
        freeList.map((json) => ItemFreeModel.fromJson(json)).toList();
    await database.clearItemFree();
    await database.insertItemFreeList(freeItems);
  }

  /// Helper method to convert ItemTableData to Item with available quantity
  model.Item _itemDataToItem(ItemTableData itemData, int availableQty) {
    return model.Item(
      indexNo: itemData.indexNo,
      itemId: itemData.itemId,
      code: itemData.code,
      name: itemData.name,
      model: itemData.model,
      minPrice: itemData.minPrice ?? 0.0,
      maxPrice: itemData.maxPrice ?? 0.0,
      batchNo: itemData.batchNo ?? '',
      storeCode: itemData.storeCode ?? '',
      taxRate: itemData.taxRate ?? 0.0,
      cluster: itemData.cl ?? '',
      branch: itemData.bc ?? '',
      qty: itemData.qty, // Original quantity
      availableQty: availableQty.clamp(
        0,
        999999,
      ), // Calculated available quantity
      mainCategoryId: itemData.mainCategoryId,
      mainCategoryCode: itemData.mainCategoryCode,
    );
  }
}
