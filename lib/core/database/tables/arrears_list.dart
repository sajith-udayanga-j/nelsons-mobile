import 'package:drift/drift.dart';

class ArrearsList extends Table {
  IntColumn get indexNo =>
      integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  // TextColumn get allItem => text().nullable()();
  TextColumn get mobRef => text()();
  TextColumn get nno => text().nullable()();
  TextColumn get agrNo => text().nullable()();
  TextColumn get customerId => text().nullable()();
  TextColumn get customerName => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get nic => text().nullable()();
  TextColumn get tp => text().nullable()();
  TextColumn get totPaid => text().nullable()();
  TextColumn get totBal => text().nullable()();
  TextColumn get balance => text().nullable()();
  TextColumn get storeId => text().nullable()();
  TextColumn get installment => text().nullable()();
  TextColumn get otherChargers => text().nullable()();
  TextColumn get penalty => text().nullable()();
  TextColumn get root => text().nullable()();

  @override
  String get tableName => 'arrears_list';
}

