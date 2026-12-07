import 'package:drift/drift.dart';

class Company extends Table {
  IntColumn get id => integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  TextColumn get code => text()();
  TextColumn get name => text()();
}
