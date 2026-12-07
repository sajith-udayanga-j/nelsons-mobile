import 'package:drift/drift.dart';

class ItemFree extends Table {
  IntColumn get indexNo => integer().autoIncrement()(); // PK
  TextColumn get code => text()();
  TextColumn get description => text()();
  RealColumn get qty => real()();
  IntColumn get noOfItemsFree => integer()();
}

