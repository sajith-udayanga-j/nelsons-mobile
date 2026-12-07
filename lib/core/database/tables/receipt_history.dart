import 'package:drift/drift.dart';

class ReceiptHistory extends Table {
  IntColumn get indexNo =>
      integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  TextColumn get receiptNo => text().nullable()();
  TextColumn get date => text().nullable()();
  TextColumn get time => text().nullable()();
  IntColumn get sesCode => integer().nullable()();
  TextColumn get agreementNo => text().nullable()();
  RealColumn get amount => real().nullable()();
  RealColumn get paidAmount => real().nullable()();
  TextColumn get payType => text().nullable()();
  TextColumn get chequeNo => text().nullable()();
  TextColumn get chequeDate => text().nullable()();
  TextColumn get bank => text().nullable()();
  TextColumn get branch => text().nullable()();
  TextColumn get accountNo => text().nullable()();
  TextColumn get latitude => text().nullable()();
  TextColumn get longitude => text().nullable()();
  TextColumn get status => text().nullable()();

  @override
  String get tableName => 'receipt_history';
}

