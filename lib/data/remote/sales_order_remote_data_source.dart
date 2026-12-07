import 'package:mobile_sales_app/business_logic/models/sale_order_request.dart';
import 'package:mobile_sales_app/core/services/api_service.dart';

abstract interface class SalesOrderRemoteDataSource {
  Future<void> saveOrder(SaleOrderRequest request);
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
}
