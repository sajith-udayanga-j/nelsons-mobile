// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_dao.dart';

// ignore_for_file: type=lint
mixin _$CompanyDaoMixin on DatabaseAccessor<AppDatabase> {
  $CompanyTable get company => attachedDatabase.company;
  CompanyDaoManager get managers => CompanyDaoManager(this);
}

class CompanyDaoManager {
  final _$CompanyDaoMixin _db;
  CompanyDaoManager(this._db);
  $$CompanyTableTableManager get company =>
      $$CompanyTableTableManager(_db.attachedDatabase, _db.company);
}
