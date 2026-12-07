// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_reason_dao.dart';

// ignore_for_file: type=lint
mixin _$ReturnReasonDaoMixin on DatabaseAccessor<AppDatabase> {
  $ReturnReasonTableTable get returnReasonTable =>
      attachedDatabase.returnReasonTable;
  ReturnReasonDaoManager get managers => ReturnReasonDaoManager(this);
}

class ReturnReasonDaoManager {
  final _$ReturnReasonDaoMixin _db;
  ReturnReasonDaoManager(this._db);
  $$ReturnReasonTableTableTableManager get returnReasonTable =>
      $$ReturnReasonTableTableTableManager(
        _db.attachedDatabase,
        _db.returnReasonTable,
      );
}
