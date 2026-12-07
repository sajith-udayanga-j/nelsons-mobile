// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_lookup_dao.dart';

// ignore_for_file: type=lint
mixin _$MasterLookupDaoMixin on DatabaseAccessor<AppDatabase> {
  $BankDetailsTable get bankDetails => attachedDatabase.bankDetails;
  $RootTableTable get rootTable => attachedDatabase.rootTable;
  $StoreTable get store => attachedDatabase.store;
  MasterLookupDaoManager get managers => MasterLookupDaoManager(this);
}

class MasterLookupDaoManager {
  final _$MasterLookupDaoMixin _db;
  MasterLookupDaoManager(this._db);
  $$BankDetailsTableTableManager get bankDetails =>
      $$BankDetailsTableTableManager(_db.attachedDatabase, _db.bankDetails);
  $$RootTableTableTableManager get rootTable =>
      $$RootTableTableTableManager(_db.attachedDatabase, _db.rootTable);
  $$StoreTableTableManager get store =>
      $$StoreTableTableManager(_db.attachedDatabase, _db.store);
}
