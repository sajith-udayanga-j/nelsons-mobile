// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_dao.dart';

// ignore_for_file: type=lint
mixin _$ItemDaoMixin on DatabaseAccessor<AppDatabase> {
  $ItemTableTable get itemTable => attachedDatabase.itemTable;
  $ItemMovementTable get itemMovement => attachedDatabase.itemMovement;
  $ItemFreeTable get itemFree => attachedDatabase.itemFree;
  ItemDaoManager get managers => ItemDaoManager(this);
}

class ItemDaoManager {
  final _$ItemDaoMixin _db;
  ItemDaoManager(this._db);
  $$ItemTableTableTableManager get itemTable =>
      $$ItemTableTableTableManager(_db.attachedDatabase, _db.itemTable);
  $$ItemMovementTableTableManager get itemMovement =>
      $$ItemMovementTableTableManager(_db.attachedDatabase, _db.itemMovement);
  $$ItemFreeTableTableManager get itemFree =>
      $$ItemFreeTableTableManager(_db.attachedDatabase, _db.itemFree);
}
