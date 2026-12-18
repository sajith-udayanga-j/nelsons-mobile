import 'package:dio/dio.dart';
import 'package:mobile_sales_app/business_logic/models/sale_order_request.dart';
import 'package:mobile_sales_app/business_logic/models/stock_check_result.dart';
import 'package:mobile_sales_app/core/services/api_service.dart';

abstract interface class SalesOrderRemoteDataSource {
  Future<void> saveOrder(SaleOrderRequest request);

  Future<StockCheckResult> checkItemStock({
    required String cluster,
    required String branch,
    required String storeCode,
    required int storeId,
    required List<Map<String, dynamic>> details,
  });
}

class ApiSalesOrderRemoteDataSource implements SalesOrderRemoteDataSource {
  final ApiService api;

  ApiSalesOrderRemoteDataSource({ApiService? api}) : api = api ?? ApiService();

  @override
  Future<void> saveOrder(SaleOrderRequest request) async {
    final response = await api.post(
      api.saveSaleOrders,
      data: request.toJson(),
    );

    if (response is! Map<String, dynamic>) return;

    final status = response['status'];
    final rejected = response['success'] == false ||
        status is bool && !status ||
        status is int && status >= 400;
    if (rejected) {
      throw Exception(
        response['message']?.toString() ?? 'The order was rejected by the server',
      );
    }
  }

  @override
  Future<StockCheckResult> checkItemStock({
    required String cluster,
    required String branch,
    required String storeCode,
    required int storeId,
    required List<Map<String, dynamic>> details,
  }) async {
    final response = await api.post(
      api.checkItemStock,
      data: {
        'cl': cluster,
        'bc': branch,
        'store_code': storeCode,
        'store_id': storeId,
        'details': details,
      },
      options: Options(
        validateStatus:
            (status) => status != null && (status < 400 || status == 422),
      ),
    );

    if (response is Map<String, dynamic>) {
      return StockCheckResult.fromJson(response);
    }

    throw Exception('Unexpected response format from stock check API.');
  }
}
