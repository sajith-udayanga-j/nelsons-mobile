import 'package:drift/drift.dart';

class ChequeDetails extends Table {
  IntColumn get indexNo =>
      integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  TextColumn get slNo => text()();
  TextColumn get customerCode => text()();
  TextColumn get bank => text()();
  TextColumn get branch => text()();
  TextColumn get accNo => text()();
  TextColumn get chqNo => text()();
  TextColumn get chqDate => text()();
  RealColumn get amount => real()();
  TextColumn get type => text()();
  BoolColumn get isUpload => boolean().withDefault(const Constant(false))();
}

