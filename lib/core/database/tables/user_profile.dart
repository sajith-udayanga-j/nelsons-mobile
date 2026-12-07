import 'package:drift/drift.dart';

class UserProfile extends Table {
  TextColumn get macAddress => text()(); // PK
  TextColumn get userName => text()();
  TextColumn get nicNo => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get mobileNo => text().nullable()();

  @override
  Set<Column> get primaryKey => {macAddress};
}

