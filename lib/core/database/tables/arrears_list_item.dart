import 'package:drift/drift.dart';

class ArrearsListItem extends Table {
  IntColumn get indexNo =>
      integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  TextColumn get mobRef => text()();
  TextColumn get itemName => text()();
}

