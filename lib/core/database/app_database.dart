import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:mobile_sales_app/business_logic/models/bank_data.dart';
import 'package:mobile_sales_app/business_logic/models/customer.dart' as model;
import 'package:mobile_sales_app/business_logic/models/item.dart' as model;
import 'package:mobile_sales_app/business_logic/models/item_free.dart';
import 'package:mobile_sales_app/business_logic/models/main_category.dart';
import 'package:mobile_sales_app/business_logic/models/receipt.dart';
import 'package:mobile_sales_app/business_logic/models/root.dart' as model;
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/database/daos/arrears_dao.dart';
import 'package:mobile_sales_app/core/database/daos/collection_dao.dart';
import 'package:mobile_sales_app/core/database/daos/company_dao.dart';
import 'package:mobile_sales_app/core/database/daos/customer_dao.dart';
import 'package:mobile_sales_app/core/database/daos/dashboard_dao.dart';
import 'package:mobile_sales_app/core/database/daos/item_dao.dart';
import 'package:mobile_sales_app/core/database/daos/master_lookup_dao.dart';
import 'package:mobile_sales_app/core/database/daos/return_reason_dao.dart';
import 'package:mobile_sales_app/core/database/daos/user_login_dao.dart';
import 'package:mobile_sales_app/core/database/tables/arrears_list.dart';
import 'package:mobile_sales_app/core/database/tables/arrears_list_item.dart';
import 'package:mobile_sales_app/core/database/tables/bank_details.dart';
import 'package:mobile_sales_app/core/database/tables/cheque_details.dart';
import 'package:mobile_sales_app/core/database/tables/company_table.dart';
import 'package:mobile_sales_app/core/database/tables/customer.dart';
import 'package:mobile_sales_app/core/database/tables/customer_visit_table.dart';
import 'package:mobile_sales_app/core/database/tables/item_free.dart';
import 'package:mobile_sales_app/core/database/tables/item_movement.dart';
import 'package:mobile_sales_app/core/database/tables/item_table.dart';
import 'package:mobile_sales_app/core/database/tables/location_data_table.dart';
import 'package:mobile_sales_app/core/database/tables/main_category_table.dart';
import 'package:mobile_sales_app/core/database/tables/operator.dart';
import 'package:mobile_sales_app/core/database/tables/receipt.dart';
import 'package:mobile_sales_app/core/database/tables/receipt_history.dart';
import 'package:mobile_sales_app/core/database/tables/return_detail.dart';
import 'package:mobile_sales_app/core/database/tables/return_reason.dart';
import 'package:mobile_sales_app/core/database/tables/return_sum.dart';
import 'package:mobile_sales_app/core/database/tables/root_table.dart';
import 'package:mobile_sales_app/core/database/tables/sl_sales_detail.dart';
import 'package:mobile_sales_app/core/database/tables/sl_sales_detail_temp.dart';
import 'package:mobile_sales_app/core/database/tables/sl_sum.dart';
import 'package:mobile_sales_app/core/database/tables/sl_sum_temp.dart';
import 'package:mobile_sales_app/core/database/tables/store.dart' as db_store;
import 'package:mobile_sales_app/core/database/tables/user_login.dart';
import 'package:mobile_sales_app/core/database/tables/user_profile.dart';
import 'package:path_provider/path_provider.dart';

export 'package:mobile_sales_app/core/database/daos/master_lookup_dao.dart'
    show StoreDbExtension;

part 'app_database.g.dart';

class DashboardMetrics {
  final List<double> dailySales;
  final List<double> dailyCollections;
  final double totalSales;
  final double totalCollections;
  final int orderCount;
  final int customerCount;

  const DashboardMetrics({
    required this.dailySales,
    required this.dailyCollections,
    required this.totalSales,
    required this.totalCollections,
    required this.orderCount,
    required this.customerCount,
  });
}

/// Helper class to hold customer with visit count.
class CustomerWithVisitCount {
  final CustomerData customer;
  final int visitCount;
  final bool hasVisits;

  CustomerWithVisitCount({
    required this.customer,
    required this.visitCount,
    required this.hasVisits,
  });
}

/// Helper class to hold customer with complete visit info.
class CustomerWithVisitInfo {
  final CustomerData customer;
  final int visitCount;
  final bool hasVisits;
  final DateTime? latestVisitTime;
  final String? latestVisitReason;

  CustomerWithVisitInfo({
    required this.customer,
    required this.visitCount,
    required this.hasVisits,
    this.latestVisitTime,
    this.latestVisitReason,
  });
}

/// Helper class to hold item with calculated available quantity.
class ItemWithAvailableQty {
  final ItemTableData item;
  final int availableQty;

  ItemWithAvailableQty({required this.item, required this.availableQty});
}

@DriftDatabase(
  tables: [
    Customer,
    ItemTable,
    RootTable,
    db_store.Store,
    Operator,
    UserProfile,
    ItemMovement,
    ItemFree,
    TSLSum,
    TSLSumTemp,
    TSLSalesDetail,
    TSLSalesDetailTemp,
    BankDetails,
    UserLogin,
    ChequeDetails,
    ArrearsList,
    ArrearsListItem,
    Receipt,
    ReceiptHistory,
    CustomerVisitTable,
    LocationDataTable,
    TReturnSum,
    TReturnDetail,
    Company,
    ReturnReasonTable,
    MainCategoryTable,
  ],
  daos: [
    CompanyDao,
    ReturnReasonDao,
    CustomerDao,
    ItemDao,
    ArrearsDao,
    DashboardDao,
    UserLoginDao,
    CollectionDao,
    MasterLookupDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 9;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async => m.createAll(),
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(userLogin, userLogin.userId);
      }
      if (from < 3) {
        await m.createTable(company);
      }
      if (from < 4) {
        await m.addColumn(receipt, receipt.isUpload);
      }
      if (from < 5) {
        await m.createTable(returnReasonTable);
      }
      if (from < 6) {
        await m.addColumn(itemTable, itemTable.itemId);
      }
      if (from < 7) {
        await m.addColumn(tSLSalesDetail, tSLSalesDetail.discount);
        await m.addColumn(tSLSalesDetail, tSLSalesDetail.disAmount);
      }
      if (from < 8) {
        await customStatement('''
          DELETE FROM item
          WHERE item_id IS NOT NULL
            AND index_no NOT IN (
              SELECT MAX(index_no) FROM item WHERE item_id IS NOT NULL GROUP BY item_id
            )
        ''');
        await customStatement(
          'CREATE UNIQUE INDEX IF NOT EXISTS idx_item_item_id_unique ON item(item_id)',
        );
      }
      if (from < 9) {
        await m.addColumn(itemTable, itemTable.mainCategoryId);
        await m.addColumn(itemTable, itemTable.mainCategoryCode);
        await m.createTable(mainCategoryTable);
      }
    },
  );

  Future<void> replaceMainCategories(List<MainCategory> categories) async {
    await transaction(() async {
      await delete(mainCategoryTable).go();
      if (categories.isEmpty) return;
      await batch((b) {
        b.insertAll(
          mainCategoryTable,
          categories
              .map(
                (c) => MainCategoryTableCompanion(
                  id: Value(c.id),
                  code: Value(c.code),
                  description: Value(c.description),
                  departmentId: Value(c.departmentId),
                ),
              )
              .toList(),
          mode: InsertMode.insertOrReplace,
        );
      });
    });
  }

  Future<List<MainCategory>> getMainCategories() async {
    final rows =
        await (select(mainCategoryTable)
          ..orderBy([(t) => OrderingTerm.asc(t.description)])).get();
    return rows
        .map(
          (r) => MainCategory(
            id: r.id,
            code: r.code,
            description: r.description,
            departmentId: r.departmentId,
          ),
        )
        .toList();
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'sales_app_db',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }
}

// Thin backwards-compatible delegating extensions to DAOs.

extension CustomerDbExtension on AppDatabase {
  Future<void> insertCustomers(List<model.CustomerModel> model) =>
      customerDao.insertCustomers(model);

  Future<List<CustomerData>> getCustomers({
    int limit = 20,
    int offset = 0,
    String? searchQuery,
  }) => customerDao.getCustomers(
    limit: limit,
    offset: offset,
    searchQuery: searchQuery,
  );

  Future<int> getCustomerCount({String? searchQuery}) =>
      customerDao.getCustomerCount(searchQuery: searchQuery);

  Future<CustomerData?> getCustomerByCode(String code) =>
      customerDao.getCustomerByCode(code);

  Future<List<CustomerWithVisitCount>> getCustomersWithVisitCounts({
    int limit = 20,
    int offset = 0,
    String? searchQuery,
  }) => customerDao.getCustomersWithVisitCounts(
    limit: limit,
    offset: offset,
    searchQuery: searchQuery,
  );

  Future<List<CustomerWithVisitInfo>> getCustomersWithLatestVisitInfo({
    int limit = 20,
    int offset = 0,
    String? searchQuery,
  }) => customerDao.getCustomersWithLatestVisitInfo(
    limit: limit,
    offset: offset,
    searchQuery: searchQuery,
  );
}

extension BankDetailsDbExtension on AppDatabase {
  Future<void> insertBankDetails(List<Bankdata> bankData) =>
      masterLookupDao.insertBankDetails(bankData);
}

extension UserLoginDbExtension on AppDatabase {
  Future<void> saveUserLogin({
    required String username,
    required String macAddress,
    required Map<String, dynamic> userDetails,
    int? userId,
    String clusterCode = '',
    String branchCode = '',
  }) => userLoginDao.saveUserLogin(
    username: username,
    macAddress: macAddress,
    userDetails: userDetails,
    userId: userId,
    clusterCode: clusterCode,
    branchCode: branchCode,
  );

  Future<UserLoginData?> getCurrentUserLogin(String username) =>
      userLoginDao.getCurrentUserLogin(username);

  Future<UserLoginData?> getUserLogin(String username) =>
      userLoginDao.getCurrentUserLogin(username);

  Future<void> clearUserLogin(String username) =>
      userLoginDao.clearUserLogin(username);
}

extension DashboardDbExtension on AppDatabase {
  Future<DashboardMetrics> getDashboardMetrics() =>
      dashboardDao.getDashboardMetrics();
}

extension ItemDbExtension on AppDatabase {
  Future<void> insertItems(List<model.Item> items) =>
      itemDao.insertItems(items);

  Future<List<ItemTableData>> getItems({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
  }) => itemDao.getItems(
    limit: limit,
    offset: offset,
    searchQuery: searchQuery,
  );

  Future<int> getItemsCount({String? searchQuery}) =>
      itemDao.getItemsCount(searchQuery: searchQuery);

  Future<void> clearItems() => itemDao.clearItems();

  Future<ItemTableData?> getItemByCode(String code) =>
      itemDao.getItemByCode(code);

  Future<List<ItemWithAvailableQty>> getItemsWithAvailableQty({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
    int? mainCategoryId,
  }) => itemDao.getItemsWithAvailableQty(
    limit: limit,
    offset: offset,
    searchQuery: searchQuery,
    mainCategoryId: mainCategoryId,
  );

  Future<ItemWithAvailableQty?> getItemWithAvailableQtyByCode(String code) =>
      itemDao.getItemWithAvailableQtyByCode(code);

  Future<int> getItemsWithAvailableQtyCount({String? searchQuery}) =>
      itemDao.getItemsWithAvailableQtyCount(searchQuery: searchQuery);
}

extension ItemFreeDbExtension on AppDatabase {
  Future<void> insertItemFreeList(List<ItemFreeModel> freeItems) =>
      itemDao.insertItemFreeList(freeItems);

  Future<void> clearItemFree() => itemDao.clearItemFree();
}

extension CollectionDbExtension on AppDatabase {
  Future<void> insertArrearsData(List<Map<String, dynamic>> arrearsData) =>
      collectionDao.insertArrearsData(arrearsData);

  Future<void> insertReceipts(List<ReceiptModel> receipts) =>
      collectionDao.insertReceipts(receipts);

  Future<List<ReceiptData>> getReceipts({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
  }) => collectionDao.getReceipts(
    limit: limit,
    offset: offset,
    searchQuery: searchQuery,
  );

  Future<int> getReceiptsCount({String? searchQuery}) =>
      collectionDao.getReceiptsCount(searchQuery: searchQuery);

  Future<void> clearArrearsData() => collectionDao.clearArrearsData();

  Future<void> clearReceipts() => collectionDao.clearReceipts();

  Future<void> clearArrearsListItems() =>
      collectionDao.clearArrearsListItems();

  Future<void> insertArrearsListItems(List<Map<String, dynamic>> items) =>
      collectionDao.insertArrearsListItems(items);

  Future<List<ArrearsListItemData>> getArrearsListItems(String mobRef) =>
      collectionDao.getArrearsListItems(mobRef);

  Future<List<ArrearsListItemData>> getAllArrearsListItems() =>
      collectionDao.getAllArrearsListItems();
}

extension RootDbExtension on AppDatabase {
  Future<void> insertRoots(List<model.Root> roots) =>
      masterLookupDao.insertRoots(roots);

  Future<List<RootTableData>> getRoots() => masterLookupDao.getRoots();

  Future<int> getRootsCount() => masterLookupDao.getRootsCount();
}

extension ArrearsFiltering on AppDatabase {
  Future<List<ArrearsListData>> getArrearsList({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
    PaymentFilter paymentFilter = PaymentFilter.all,
  }) => arrearsDao.getArrearsList(
    limit: limit,
    offset: offset,
    searchQuery: searchQuery,
    paymentFilter: paymentFilter,
  );

  Future<int> getArrearsCount({
    String? searchQuery,
    PaymentFilter paymentFilter = PaymentFilter.all,
  }) => arrearsDao.getArrearsCount(
    searchQuery: searchQuery,
    paymentFilter: paymentFilter,
  );
}
