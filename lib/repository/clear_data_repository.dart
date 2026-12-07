import 'package:mobile_sales_app/core/database/app_database.dart';

class ClearDataRepository {
  final AppDatabase database;
  ClearDataRepository(this.database);

  Future<void> clearAllData() async {
    // Clear all tables
    await database.delete(database.tSLSum).go();
    await database.delete(database.tSLSalesDetail).go();
    await database.delete(database.itemTable).go();
    await database.delete(database.itemFree).go();
    await database.delete(database.arrearsList).go();
    await database.delete(database.arrearsListItem).go();
    await database.delete(database.bankDetails).go();
    await database.delete(database.customer).go();
    await database.delete(database.itemMovement).go();
    await database.delete(database.receipt).go();
    await database.delete(database.receiptHistory).go();
    await database.delete(database.userLogin).go();
    await database.delete(database.userProfile).go();
    await database.delete(database.operator).go();
    await database.delete(database.chequeDetails).go();
    await database.delete(database.rootTable).go();
    await database.delete(database.store).go();
    await database.delete(database.company).go();
    await database.delete(database.returnReasonTable).go();
    await database.delete(database.customerVisitTable).go();
    await database.delete(database.locationDataTable).go();
    await database.delete(database.tReturnSum).go();
    await database.delete(database.tReturnDetail).go();
    await database.delete(database.tSLSumTemp).go();
    await database.delete(database.tSLSalesDetailTemp).go();
  }
}
