// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_dao.dart';

// ignore_for_file: type=lint
mixin _$CustomerDaoMixin on DatabaseAccessor<AppDatabase> {
  $CustomerTable get customer => attachedDatabase.customer;
  $CustomerVisitTableTable get customerVisitTable =>
      attachedDatabase.customerVisitTable;
  CustomerDaoManager get managers => CustomerDaoManager(this);
}

class CustomerDaoManager {
  final _$CustomerDaoMixin _db;
  CustomerDaoManager(this._db);
  $$CustomerTableTableManager get customer =>
      $$CustomerTableTableManager(_db.attachedDatabase, _db.customer);
  $$CustomerVisitTableTableTableManager get customerVisitTable =>
      $$CustomerVisitTableTableTableManager(
        _db.attachedDatabase,
        _db.customerVisitTable,
      );
}
