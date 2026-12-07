import 'package:drift/drift.dart';

class LocationDataTable extends Table {
  IntColumn get id => integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get accuracy => real()();
  TextColumn get timestamp => text()();
  TextColumn get branch => text().nullable()();
  TextColumn get cluster => text().nullable()();
  TextColumn get route => text().nullable()();
  TextColumn get username => text().nullable()();
  TextColumn get userId => text().nullable()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

