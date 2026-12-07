// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_dao.dart';

// ignore_for_file: type=lint
mixin _$CollectionDaoMixin on DatabaseAccessor<AppDatabase> {
  $ArrearsListTable get arrearsList => attachedDatabase.arrearsList;
  $ReceiptTable get receipt => attachedDatabase.receipt;
  $ArrearsListItemTable get arrearsListItem => attachedDatabase.arrearsListItem;
  CollectionDaoManager get managers => CollectionDaoManager(this);
}

class CollectionDaoManager {
  final _$CollectionDaoMixin _db;
  CollectionDaoManager(this._db);
  $$ArrearsListTableTableManager get arrearsList =>
      $$ArrearsListTableTableManager(_db.attachedDatabase, _db.arrearsList);
  $$ReceiptTableTableManager get receipt =>
      $$ReceiptTableTableManager(_db.attachedDatabase, _db.receipt);
  $$ArrearsListItemTableTableManager get arrearsListItem =>
      $$ArrearsListItemTableTableManager(
        _db.attachedDatabase,
        _db.arrearsListItem,
      );
}
