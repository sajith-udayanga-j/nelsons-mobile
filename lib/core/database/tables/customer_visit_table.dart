import 'package:drift/drift.dart';

class CustomerVisitTable extends Table {
  IntColumn get id => integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  TextColumn get customerCode => text()();
  TextColumn get customerName => text()();
  TextColumn get visitDate => text()();
  TextColumn get visitTime => text()();
  TextColumn get reason => text().nullable()();
  TextColumn get otherReason => text().nullable()();
  TextColumn get latitude => text().nullable()();
  TextColumn get longitude => text().nullable()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

