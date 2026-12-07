import 'package:drift/drift.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/database/tables/user_login.dart';

part 'user_login_dao.g.dart';

@DriftAccessor(tables: [UserLogin])
class UserLoginDao extends DatabaseAccessor<AppDatabase>
    with _$UserLoginDaoMixin {
  UserLoginDao(super.db);

  Future<void> saveUserLogin({
    required String username,
    required String macAddress,
    required Map<String, dynamic> userDetails,
    int? userId,
    String clusterCode = '',
    String branchCode = '',
  }) async {
    String valueFromDetails(String key, String fallback) {
      final value = userDetails[key];
      if (value == null) return fallback;
      final text = value.toString();
      return text.isEmpty ? fallback : text;
    }

    await transaction(() async {
      await (delete(userLogin)
        ..where((tbl) => tbl.username.equals(username))).go();

      await into(userLogin).insert(
        UserLoginCompanion(
          userId: Value(userId),
          macAddress: Value(macAddress),
          code: Value(valueFromDetails('emp_code', username)),
          username: Value(username),
          cluster: Value(valueFromDetails('cl', clusterCode)),
          branch: Value(valueFromDetails('bc', branchCode)),
          status: const Value('active'),
        ),
      );
    });
  }

  Future<UserLoginData?> getCurrentUserLogin(String username) {
    return (select(userLogin)
      ..where((tbl) => tbl.username.equals(username))).getSingleOrNull();
  }

  Future<void> clearUserLogin(String username) {
    return (delete(userLogin)
      ..where((tbl) => tbl.username.equals(username))).go();
  }
}
