import 'package:drift/drift.dart';

class RootTable extends Table {
  TextColumn get code => text()(); // PK
  TextColumn get description => text().nullable()();

  @override
  Set<Column> get primaryKey => {code};

  @override
  String get tableName => 'm_root';
}

