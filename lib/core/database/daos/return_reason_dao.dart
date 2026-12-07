import 'package:drift/drift.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/database/tables/return_reason.dart';

part 'return_reason_dao.g.dart';

@DriftAccessor(tables: [ReturnReasonTable])
class ReturnReasonDao extends DatabaseAccessor<AppDatabase>
    with _$ReturnReasonDaoMixin {
  ReturnReasonDao(super.db);

  Future<List<ReturnReasonTableData>> getAllReturnReasons() {
    return select(returnReasonTable).get();
  }

  Future<ReturnReasonTableData?> getReturnReasonById(int id) {
    return (select(returnReasonTable)..where((row) => row.id.equals(id)))
        .getSingleOrNull();
  }

  Future<void> syncReturnReasons(List<ReturnReasonTableCompanion> reasons) async {
    await transaction(() async {
      await delete(returnReasonTable).go();
      await batch((batch) {
        batch.insertAll(returnReasonTable, reasons);
      });
    });
  }

  Future<int> insertReturnReason(ReturnReasonTableCompanion reason) {
    return into(returnReasonTable).insertOnConflictUpdate(reason);
  }

  Future<int> deleteAllReturnReasons() {
    return delete(returnReasonTable).go();
  }
}
