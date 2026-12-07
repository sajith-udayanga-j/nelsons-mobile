import 'package:mobile_sales_app/business_logic/models/sale_receipt_request.dart';
import 'package:mobile_sales_app/core/services/api_service.dart';

abstract interface class SalesReceiptRemoteDataSource {
  Future<void> saveReceipt(SaleReceiptRequest request);
}

class ApiSalesReceiptRemoteDataSource implements SalesReceiptRemoteDataSource {
  final ApiService _apiService;

  ApiSalesReceiptRemoteDataSource({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  @override
  Future<void> saveReceipt(SaleReceiptRequest request) async {
    final response = await _apiService.post(
      _apiService.saveSaleReceipts,
      data: request.toJson(),
    );
    if (response is Map && response['status'] != null) {
      final status = int.tryParse(response['status'].toString());
      if (status != null && status != 200) {
        throw Exception(response['message'] ?? 'Receipt upload failed');
      }
    }
  }
}
