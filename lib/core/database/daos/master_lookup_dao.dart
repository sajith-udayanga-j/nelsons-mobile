import 'package:drift/drift.dart';
import 'package:mobile_sales_app/business_logic/models/bank_data.dart';
import 'package:mobile_sales_app/business_logic/models/root.dart' as model;
import 'package:mobile_sales_app/business_logic/models/store.dart' as store_model;
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/database/tables/bank_details.dart';
import 'package:mobile_sales_app/core/database/tables/root_table.dart';
import 'package:mobile_sales_app/core/database/tables/store.dart' as db_store;

part 'master_lookup_dao.g.dart';

@DriftAccessor(tables: [BankDetails, RootTable, db_store.Store])
class MasterLookupDao extends DatabaseAccessor<AppDatabase>
    with _$MasterLookupDaoMixin {
  MasterLookupDao(super.db);

  Future<void> insertBankDetails(List<Bankdata> bankData) async {
    await transaction(() async {
      await delete(bankDetails).go();
      await batch((batch) {
        batch.insertAll(
          bankDetails,
          bankData
              .map(
                (b) => BankDetailsCompanion(
                  code: Value(b.code),
                  name: Value(b.name),
                  branchCode: Value(b.branchCode),
                  branchName: Value(b.branchName),
                ),
              )
              .toList(),
        );
      });
    });
  }

  Future<void> insertRoots(List<model.Root> roots) async {
    await batch((batch) {
      batch.insertAll(
        rootTable,
        roots
            .map(
              (r) => RootTableCompanion(
                code: Value(r.code),
                description: Value(r.description),
              ),
            )
            .toList(),
        mode: InsertMode.insertOrReplace,
      );
    });
  }

  Future<List<RootTableData>> getRoots() => select(rootTable).get();

  Future<int> getRootsCount() async {
    final query = selectOnly(rootTable)..addColumns([rootTable.code.count()]);
    final result = await query.getSingle();
    return result.read(rootTable.code.count()) ?? 0;
  }

  Future<void> insertStores(List<store_model.Store> stores) async {
    await batch((batch) {
      batch.insertAll(
        store,
        stores
            .map(
              (item) => StoreCompanion(
                code: Value(item.code),
                description: Value(item.description),
              ),
            )
            .toList(),
        mode: InsertMode.insertOrReplace,
      );
    });
  }

  Future<List<StoreData>> getStores() => select(store).get();
}

extension StoreDbExtension on AppDatabase {
  Future<void> insertStores(List<store_model.Store> stores) =>
      masterLookupDao.insertStores(stores);

  Future<List<StoreData>> getStores() => masterLookupDao.getStores();
}
