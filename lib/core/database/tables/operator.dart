import 'package:drift/drift.dart';

class Operator extends Table {
  TextColumn get macAddress => text()(); // PK
  TextColumn get opCode => text()();
  TextColumn get opName => text()();

  @override
  Set<Column> get primaryKey => {macAddress};

  @override
  String get tableName => 'operatorDb';
}

