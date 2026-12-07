// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_dao.dart';

// ignore_for_file: type=lint
mixin _$DashboardDaoMixin on DatabaseAccessor<AppDatabase> {
  $TSLSumTable get tSLSum => attachedDatabase.tSLSum;
  $ReceiptTable get receipt => attachedDatabase.receipt;
  $CustomerTable get customer => attachedDatabase.customer;
  DashboardDaoManager get managers => DashboardDaoManager(this);
}

class DashboardDaoManager {
  final _$DashboardDaoMixin _db;
  DashboardDaoManager(this._db);
  $$TSLSumTableTableManager get tSLSum =>
      $$TSLSumTableTableManager(_db.attachedDatabase, _db.tSLSum);
  $$ReceiptTableTableManager get receipt =>
      $$ReceiptTableTableManager(_db.attachedDatabase, _db.receipt);
  $$CustomerTableTableManager get customer =>
      $$CustomerTableTableManager(_db.attachedDatabase, _db.customer);
}
