import 'package:drift/drift.dart';

class TReturnDetail extends Table {
  IntColumn get indexNo => integer().autoIncrement()();
  TextColumn get returnNo => text()();
  TextColumn get itemCode => text()();
  TextColumn get storeCode => text().nullable()();
  TextColumn get description => text().nullable()();
  RealColumn get salesPrice => real().nullable()();
  RealColumn get qty => real().nullable()();
  TextColumn get status => text().nullable()();
  BoolColumn get isUpload => boolean().withDefault(const Constant(false))();
  TextColumn get returnReason => text().nullable()();

  @override
  String get tableName => 't_ret_det';
}

