import 'package:drift/drift.dart';

class ItemTable extends Table {
  IntColumn get indexNo => integer().autoIncrement()(); // PK
  TextColumn get code => text()();
  TextColumn get name => text()();
  TextColumn get model => text().nullable()();
  RealColumn get minPrice => real().nullable()();
  RealColumn get maxPrice => real().nullable()();
  TextColumn get batchNo => text().nullable()();
  TextColumn get storeCode => text().nullable()();
  RealColumn get taxRate => real().nullable()();
  TextColumn get cl => text().nullable()();
  TextColumn get bc => text().nullable()();
  IntColumn get qty => integer().withDefault(const Constant(0))();

  @override
  String get tableName => 'item'; // Keep the same database table name
}

