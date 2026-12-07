import 'package:drift/drift.dart';

class Receipt extends Table {
  IntColumn get receiptNo =>
      integer().autoIncrement()(); // PK, AUTOINCREMENT, UNIQUE
  TextColumn get date => text().nullable()();
  IntColumn get nno => integer().nullable()();
  TextColumn get time => text().nullable()();
  IntColumn get sesCode => integer().nullable()();
  TextColumn get agreementNo => text().nullable()();
  TextColumn get customerId => text().nullable()();
  RealColumn get amount => real().nullable()();
  RealColumn get paidAmount => real().nullable()();
  TextColumn get payType => text().nullable()();
  RealColumn get chequeAmount => real().nullable()();
  RealColumn get cashAmount => real().nullable()();
  TextColumn get latitude => text().nullable()();
  TextColumn get longitude => text().nullable()();
  TextColumn get status => text().nullable()();
  BoolColumn get isUpload => boolean().withDefault(const Constant(false))();

  @override
  String get tableName => 'receipt';
}
