import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/business_logic/models/sale_order_request.dart';
import 'package:mobile_sales_app/business_logic/models/stock_check_result.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/services/number_generator_service.dart';
import 'package:mobile_sales_app/core/utils/currency_rounding.dart';
import 'package:mobile_sales_app/data/remote/sales_order_remote_data_source.dart';
import 'package:drift/drift.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SaleOrderRepository {
  final AppDatabase db;
  final SalesOrderRemoteDataSource remote;

  SaleOrderRepository(this.db, {SalesOrderRemoteDataSource? remote})
    : remote = remote ?? ApiSalesOrderRemoteDataSource();

  /// Checks live backend stock for all positive-quantity items in [salesState].
  Future<StockCheckResult> checkOrderStock({
    required SalesState salesState,
  }) async {
    final details =
        salesState.cartItems
            .where((c) => c.quantity > 0 || c.freeQty > 0)
            .map(
              (c) => {
                'item_id': c.item.itemId ?? c.item.indexNo,
                'code': c.item.code,
                'qty': c.quantity,
                'foc': c.freeQty,
              },
            )
            .toList();

    if (details.isEmpty) {
      return const StockCheckResult(
        available: true,
        message: 'No positive quantities to check.',
      );
    }

    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? '';
    final user = await db.getCurrentUserLogin(username);
    if (user == null) {
      throw Exception('Logged-in user details were not found');
    }

    final stores = await db.getStores();
    if (stores.isEmpty) {
      throw Exception('Store details were not found');
    }
    final store = stores.first;

    return remote.checkItemStock(
      cluster: user.cluster ?? '',
      branch: user.branch ?? '',
      storeCode: store.code,
      storeId: int.tryParse(store.code) ?? 0,
      details: details,
    );
  }

  Future<String> saveOrderLocally({
    required SalesState salesState,
    required String customerCode,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? '';
    final user = await db.getCurrentUserLogin(username);
    if (user == null) throw Exception('Logged-in user details were not found');

    final stores = await db.getStores();
    if (stores.isEmpty) throw Exception('Store details were not found');

    final now = DateTime.now();
    final slNo = await NumberGeneratorService(db).generateSalesNumber();
    final date =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';

    await db.transaction(() async {
      await db
          .into(db.tSLSum)
          .insert(
            TSLSumCompanion(
              slNo: Value(slNo),
              slDate: Value(date),
              invNo: Value(''),
              totAmount: Value(round2(salesState.grossAmount)),
              netAmount: Value(round2(salesState.finalAmount)),
              discountAmount: Value(
                round2(salesState.totalItemDiscount + salesState.overallDiscount),
              ),
              customerCode: Value(customerCode),
              status: const Value('Active'),
              isUpload: const Value(false),
              operator: Value(user.code),
              cl: Value(user.cluster ?? ''),
              bc: Value(user.branch ?? ''),
              storeCode: Value(stores.first.code),
            ),
          );

      await db.batch((batch) {
        batch.insertAll(
          db.tSLSalesDetail,
          salesState.cartItems
              .map(
                (cartItem) => TSLSalesDetailCompanion(
                  slNo: Value(slNo),
                  itemCode: Value(cartItem.item.code),
                  storeCode: Value(stores.first.code),
                  description: Value(cartItem.item.name),
                  batchNo: Value(cartItem.item.batchNo),
                  salesPrice: Value(cartItem.sellPrice),
                  maxPrice: Value(cartItem.item.maxPrice),
                  discount: Value(cartItem.discountPercent),
                  disAmount: Value(cartItem.discountAmount),
                  qty: Value(cartItem.quantity.toDouble()),
                  status: const Value('Active'),
                  isUpload: const Value(false),
                  isReturn: Value(cartItem.returnQuantity > 0),
                  isFree: Value(cartItem.freeQty > 0),
                  freeQty: Value(cartItem.freeQty.toDouble()),
                  returnQty: Value(cartItem.returnQuantity),
                  returnReason: Value(cartItem.returnReason),
                ),
              )
              .toList(),
        );
      });
    });

    return slNo;
  }

  Future<void> uploadOrder({
    required SalesState salesState,
    required String customerCode,
    String? localSalesNo,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? '';
    final user = await db.getCurrentUserLogin(username);
    if (user == null) {
      throw Exception('Logged-in user details were not found');
    }
    final salesmanId = user.userId;
    if (salesmanId == null) {
      throw Exception('Logged-in user ID was not found');
    }

    final customer = await db.getCustomerByCode(customerCode);
    if (customer == null) {
      throw Exception('Customer details were not found');
    }

    final stores = await db.getStores();
    final store = stores.isNotEmpty ? stores.first : null;
    if (store == null) {
      throw Exception('Store details were not found');
    }

    final now = DateTime.now();
    final date =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';

    final request = SaleOrderRequest(
      id: '',
      cluster: user.cluster ?? '',
      branch: user.branch ?? '',
      nno: now.millisecondsSinceEpoch ~/ 1000,
      isCreditSale: true,
      storeCode: store.code,
      storeId: int.tryParse(store.code) ?? 0,
      storeName: store.description,
      customerCode: customer.code,
      customerId: int.tryParse(customer.code) ?? 0,
      customerName: customer.name,
      date: date,
      expectedDate: date,
      salesmanCode: user.code,
      salesmanId: salesmanId,
      salesmanName: user.username,
      grossAmount: round2(salesState.grossAmount),
      discountAmount: round2(
        salesState.totalItemDiscount + salesState.overallDiscount,
      ),
      netAmount: round2(salesState.finalAmount),
      totalCostPrice: 0,
      details:
          salesState.cartItems
              .map(
                (cartItem) => SaleOrderDetailRequest(
                  itemId: cartItem.item.itemId ?? cartItem.item.indexNo,
                  code: cartItem.item.code,
                  itemName: cartItem.item.name,
                  batchNo: int.tryParse(cartItem.item.batchNo) ?? 0,
                  qty: cartItem.quantity,
                  foc: cartItem.freeQty,
                  salePrice: cartItem.sellPrice,
                  discountAmount: cartItem.discountAmount,
                  discountPercent: cartItem.discountPercent,
                ),
              )
              .toList(),
    );

    await remote.saveOrder(request);

    if (localSalesNo != null) {
      await markAsUploaded(localSalesNo);
    }
  }

  Future<void> uploadPendingOrders({
    void Function(String status)? onProgress,
  }) async {
    final pending =
        await (db.select(db.tSLSum)
          ..where((row) => row.isUpload.equals(false))).get();

    for (final summary in pending) {
      try {
        final customer = await db.getCustomerByCode(summary.customerCode);
        final items =
            await (db.select(db.tSLSalesDetail)
              ..where((row) => row.slNo.equals(summary.slNo))).get();
        if (customer == null) {
          throw Exception('Customer ${summary.customerCode} was not found');
        }

        final user = await _currentUser();
        final salesmanId = user.userId;
        if (salesmanId == null) {
          throw Exception('Logged-in user ID was not found');
        }
        final stores = await db.getStores();
        if (stores.isEmpty) throw Exception('Store details were not found');
        final store = stores.first;
        final details = <Map<String, dynamic>>[];
        for (final item in items) {
          final localItem = await db.getItemByCode(item.itemCode);
          details.add({
            'item_id': localItem?.itemId ?? localItem?.indexNo ?? 0,
            'code': item.itemCode,
            'item_name': item.description ?? '',
            'batch_no': int.tryParse(item.batchNo ?? '') ?? 0,
            'qty': item.qty ?? 0,
            'foc': item.freeQty ?? 0,
            'sale_price': item.salesPrice,
            'discount_amount': item.disAmount ?? 0.0,
            'discount_percent': item.discount ?? 0.0,
          });
        }

        final request = SaleOrderRequest(
          id: '',
          cluster: summary.cl ?? user.cluster ?? '',
          branch: summary.bc ?? user.branch ?? '',
          nno: int.tryParse(summary.slNo) ?? 0,
          isCreditSale: true,
          storeCode: store.code,
          storeId: int.tryParse(store.code) ?? 0,
          storeName: store.description,
          customerCode: customer.code,
          customerId: int.tryParse(customer.code) ?? 0,
          customerName: customer.name,
          date: summary.slDate,
          expectedDate: summary.slDate,
          salesmanCode: user.code,
          salesmanId: salesmanId,
          salesmanName: user.username,
          grossAmount: summary.totAmount,
          discountAmount: summary.discountAmount ?? 0,
          netAmount: summary.netAmount,
          totalCostPrice: 0,
          details:
              details
                  .map(
                    (detail) => SaleOrderDetailRequest(
                      itemId: detail['item_id'] as int,
                      code: detail['code'] as String,
                      itemName: detail['item_name'] as String,
                      batchNo: detail['batch_no'] as int,
                      qty: detail['qty'] as num,
                      foc: detail['foc'] as num,
                      salePrice: detail['sale_price'] as double?,
                      discountAmount:
                          (detail['discount_amount'] as num?)?.toDouble() ??
                          0.0,
                      discountPercent:
                          (detail['discount_percent'] as num?)?.toDouble() ??
                          0.0,
                    ),
                  )
                  .toList(),
        );

        await remote.saveOrder(request);
        await markAsUploaded(summary.slNo);
        onProgress?.call('Uploaded order ${summary.slNo}');
      } catch (error) {
        onProgress?.call('Order ${summary.slNo} failed: $error');
      }
    }
  }

  Future<UserLoginData> _currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final user = await db.getCurrentUserLogin(
      prefs.getString('username') ?? '',
    );
    if (user == null) throw Exception('Logged-in user details were not found');
    return user;
  }

  Future<void> markAsUploaded(String slNo) async {
    await (db.update(db.tSLSum)..where(
      (row) => row.slNo.equals(slNo),
    )).write(const TSLSumCompanion(isUpload: Value(true)));
    await (db.update(db.tSLSalesDetail)..where(
      (row) => row.slNo.equals(slNo),
    )).write(const TSLSalesDetailCompanion(isUpload: Value(true)));
  }

  Future<int> getPendingOrdersCount() async {
    final pending = await (db.select(db.tSLSum)
      ..where((row) => row.isUpload.equals(false))).get();
    return pending.length;
  }
}
