import 'package:drift/drift.dart';

class Customer extends Table {
  TextColumn get code => text()(); // PK
  TextColumn get nic => text().nullable()();
  TextColumn get name => text()();
  TextColumn get address => text().nullable()();
  TextColumn get telephone => text().nullable()();
  BoolColumn get isMobileCus => boolean().withDefault(const Constant(false))();
  BoolColumn get isTax => boolean().withDefault(const Constant(false))();
  TextColumn get taxRegNo => text().nullable()();

  @override
  Set<Column> get primaryKey => {code};
}

