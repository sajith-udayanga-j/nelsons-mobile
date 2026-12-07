import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/repository/sale_order_repository.dart';

final saleOrderRepositoryProvider = Provider<SaleOrderRepository>((ref) {
  return SaleOrderRepository(ref.read(appDatabaseProvider));
});
