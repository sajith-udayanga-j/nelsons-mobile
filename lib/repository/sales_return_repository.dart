import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/business_logic/models/return_reason.dart';
import 'package:mobile_sales_app/core/services/api_service.dart';
import 'package:drift/drift.dart';
import 'package:logger/logger.dart';

class ReturnCartItem {
  final Item item;
  final int quantity;
  final int? reasonId;
  final String reason;
  final double returnPrice;

  ReturnCartItem({
    required this.item,
    required this.quantity,
    this.reasonId,
    required this.reason,
    required this.returnPrice,
  });

  ReturnCartItem copyWith({
    Item? item,
    int? quantity,
    int? reasonId,
    String? reason,
    double? returnPrice,
  }) {
    return ReturnCartItem(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
      reasonId: reasonId ?? this.reasonId,
      reason: reason ?? this.reason,
      returnPrice: returnPrice ?? this.returnPrice,
    );
  }
}

class SalesReturnRepository {
  final AppDatabase db;
  final ApiService _apiService = ApiService();
  final Logger _logger = Logger();
  
  SalesReturnRepository(this.db);

  Future<List<ReturnReasonTableData>> getLocalReturnReasons() {
    return db.returnReasonDao.getAllReturnReasons();
  }

  Future<List<ReturnReasonTableData>> fetchAndSaveReturnReasons({
    required String clusterCode,
  }) async {
    try {
      final response = await _apiService.fetchReturnReasons(clusterCode: clusterCode);
      List<dynamic> list = [];
      if (response is Map<String, dynamic>) {
        if (response['data'] != null && response['data'] is Map<String, dynamic>) {
          list = response['data']['return_reasons'] ?? [];
        } else if (response['return_reasons'] != null) {
          list = response['return_reasons'];
        }
      } else if (response is List) {
        list = response;
      }

      final reasons = list
          .whereType<Map>()
          .map((json) => ReturnReasonModel.fromJson(Map<String, dynamic>.from(json)))
          .toList();

      if (reasons.isNotEmpty) {
        final companions = reasons.map((r) {
          return ReturnReasonTableCompanion(
            id: Value(r.id),
            code: Value(r.code),
            description: Value(r.description),
          );
        }).toList();

        await db.returnReasonDao.syncReturnReasons(companions);
      }

      return await db.returnReasonDao.getAllReturnReasons();
    } catch (e, stack) {
      _logger.e('Error fetching return reasons: $e', error: e, stackTrace: stack);
      rethrow;
    }
  }

  Future<void> saveReturn({
    required String customerCode,
    required List<ReturnCartItem> items,
    required double totalAmount,
    required String operatorCode,
  }) async {
    final returnNo = 'RET-${DateTime.now().millisecondsSinceEpoch}';
    final returnDate = DateTime.now().toIso8601String();
    
    await db.transaction(() async {
      // 1. Save Return Sum
      await db.into(db.tReturnSum).insert(
        TReturnSumCompanion.insert(
          returnNo: returnNo,
          returnDate: returnDate,
          totAmount: totalAmount,
          customerCode: customerCode,
          status: const Value('Active'),
          operator: operatorCode,
        ),
      );

      // 2. Save Return Details
      for (var cartItem in items) {
        // Save the selected return reason's ID in returnReason
        final reasonValue = cartItem.reasonId != null
            ? cartItem.reasonId.toString()
            : cartItem.reason;

        await db.into(db.tReturnDetail).insert(
          TReturnDetailCompanion.insert(
            returnNo: returnNo,
            itemCode: cartItem.item.code,
            qty: Value(cartItem.quantity.toDouble()),
            returnReason: Value(reasonValue),
            salesPrice: Value(cartItem.returnPrice),
            description: Value(cartItem.item.name),
          ),
        );
      }
    });
  }
}
