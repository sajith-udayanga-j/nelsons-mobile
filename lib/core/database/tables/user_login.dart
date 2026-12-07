import 'package:drift/drift.dart';

class UserLogin extends Table {
  IntColumn get indexNo =>
      integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  IntColumn get userId => integer().nullable()();
  TextColumn get macAddress => text()();
  TextColumn get code => text()();
  TextColumn get username => text()();
  TextColumn get cluster => text().nullable()();
  TextColumn get branch => text().nullable()();
  TextColumn get status => text().nullable()();

  @override
  String get tableName => 'user_login';
}
