// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'arrears_dao.dart';

// ignore_for_file: type=lint
mixin _$ArrearsDaoMixin on DatabaseAccessor<AppDatabase> {
  $ArrearsListTable get arrearsList => attachedDatabase.arrearsList;
  $ReceiptTable get receipt => attachedDatabase.receipt;
  ArrearsDaoManager get managers => ArrearsDaoManager(this);
}

class ArrearsDaoManager {
  final _$ArrearsDaoMixin _db;
  ArrearsDaoManager(this._db);
  $$ArrearsListTableTableManager get arrearsList =>
      $$ArrearsListTableTableManager(_db.attachedDatabase, _db.arrearsList);
  $$ReceiptTableTableManager get receipt =>
      $$ReceiptTableTableManager(_db.attachedDatabase, _db.receipt);
}
