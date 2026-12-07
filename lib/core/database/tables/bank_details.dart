import 'package:drift/drift.dart';

class BankDetails extends Table {
  IntColumn get indexNo =>
      integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  TextColumn get code => text()();
  TextColumn get name => text()();
  TextColumn get branchCode => text().nullable()();
  TextColumn get branchName => text().nullable()();
}

