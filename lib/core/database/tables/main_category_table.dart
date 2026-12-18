import 'package:drift/drift.dart';

class MainCategoryTable extends Table {
  IntColumn get id => integer()();
  TextColumn get code => text()();
  TextColumn get description => text()();
  IntColumn get departmentId => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  String get tableName => 'm_main_category';
}
