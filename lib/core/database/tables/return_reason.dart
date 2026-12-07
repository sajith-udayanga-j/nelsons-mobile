import 'package:drift/drift.dart';

class ReturnReasonTable extends Table {
  IntColumn get id => integer()();
  TextColumn get code => text()();
  TextColumn get description => text()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  String get tableName => 'return_reasons';
}
