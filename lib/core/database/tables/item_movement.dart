import 'package:drift/drift.dart';

class ItemMovement extends Table {
  IntColumn get indexNo => integer().autoIncrement()(); // PK
  TextColumn get code => text()();
  TextColumn get batch => text()();
  RealColumn get qin => real()();
  RealColumn get qout => real()();
  TextColumn get status => text()();
}

