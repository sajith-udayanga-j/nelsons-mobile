import 'package:drift/drift.dart';

class TReturnSum extends Table {
  IntColumn get indexNo => integer().autoIncrement()();
  TextColumn get returnNo => text()();
  TextColumn get returnDate => text()();
  RealColumn get totAmount => real()();
  TextColumn get customerCode => text()();
  TextColumn get status => text().withDefault(const Constant('Active'))();
  BoolColumn get isUpload => boolean().withDefault(const Constant(false))();
  TextColumn get operator => text()();
  TextColumn get cl => text().nullable()();
  TextColumn get bc => text().nullable()();
  TextColumn get latitude => text().nullable()();
  TextColumn get longitude => text().nullable()();
  TextColumn get storeCode => text().nullable()();

  @override
  String get tableName => 't_ret_sum';
}

