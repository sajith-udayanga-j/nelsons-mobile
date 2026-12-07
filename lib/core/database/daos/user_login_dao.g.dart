// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_login_dao.dart';

// ignore_for_file: type=lint
mixin _$UserLoginDaoMixin on DatabaseAccessor<AppDatabase> {
  $UserLoginTable get userLogin => attachedDatabase.userLogin;
  UserLoginDaoManager get managers => UserLoginDaoManager(this);
}

class UserLoginDaoManager {
  final _$UserLoginDaoMixin _db;
  UserLoginDaoManager(this._db);
  $$UserLoginTableTableManager get userLogin =>
      $$UserLoginTableTableManager(_db.attachedDatabase, _db.userLogin);
}
