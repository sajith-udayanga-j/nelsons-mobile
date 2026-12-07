import 'package:drift/drift.dart';

class TSLSum extends Table {
  IntColumn get indexNo => integer().autoIncrement()(); // PK
  TextColumn get slNo => text()();
  // DateTimeColumn get slDate => dateTime()();
  TextColumn get slDate => text()();
  TextColumn get invNo => text()();
  RealColumn get totAmount => real()();
  RealColumn get netAmount => real()();
  RealColumn get returnTotal => real().nullable()();
  RealColumn get cashAmount => real().nullable()();
  RealColumn get chqAmount => real().nullable()();
  RealColumn get creditAmount => real().nullable()();
  TextColumn get discountType => text().nullable()();
  RealColumn get discountAmount => real().nullable()();
  TextColumn get customerCode => text()();
  TextColumn get status => text().withDefault(const Constant('Active'))();
  BoolColumn get isUpload => boolean().withDefault(const Constant(false))();
  TextColumn get operator => text()();
  TextColumn get cl => text().nullable()();
  TextColumn get bc => text().nullable()();
  TextColumn get latitude => text().nullable()();
  TextColumn get longitude => text().nullable()();
  TextColumn get storeCode => text()();
  TextColumn get refNo => text().nullable()();

  @override
  String get tableName => 't_sl_sum';
}

