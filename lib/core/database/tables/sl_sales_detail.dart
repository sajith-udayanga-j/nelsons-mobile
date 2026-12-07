import 'package:drift/drift.dart';

class TSLSalesDetail extends Table {
  IntColumn get indexNo =>
      integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  TextColumn get slNo => text()();
  TextColumn get itemCode => text()();
  TextColumn get storeCode => text()();
  TextColumn get description => text().nullable()();
  TextColumn get batchNo => text().nullable()();
  RealColumn get salesPrice => real().nullable()();
  RealColumn get maxPrice => real().nullable()();
  // RealColumn get discount => real().nullable()();
  // RealColumn get disAmount => real().nullable()();
  RealColumn get qty => real().nullable()();
  TextColumn get status => text().nullable()();
  BoolColumn get isUpload => boolean().withDefault(const Constant(false))();
  BoolColumn get isReturn => boolean().withDefault(const Constant(false))();
  BoolColumn get isFree => boolean().withDefault(const Constant(false))();
  RealColumn get freeQty => real().nullable()();
  TextColumn get freeItem => text().nullable()();
  IntColumn get returnQty => integer().nullable()();
  TextColumn get returnReason => text().nullable()();

  @override
  String get tableName => 't_sl_det';
}

