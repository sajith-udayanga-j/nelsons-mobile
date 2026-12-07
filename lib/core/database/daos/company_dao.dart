import 'package:drift/drift.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/database/tables/company_table.dart';

part 'company_dao.g.dart';

@DriftAccessor(tables: [Company])
class CompanyDao extends DatabaseAccessor<AppDatabase>
    with _$CompanyDaoMixin {
  CompanyDao(super.db);

  Future<List<CompanyData>> getAllCompanies() {
    return select(company).get();
  }

  Future<CompanyData?> getCompanyByCode(String code) {
    return (select(company)..where((row) => row.code.equals(code)))
        .getSingleOrNull();
  }

  Future<int> insertCompany({
    required String code,
    required String name,
  }) {
    return into(company).insert(
      CompanyCompanion(
        code: Value(code),
        name: Value(name),
      ),
    );
  }

  Future<bool> updateCompany({
    required int id,
    required String code,
    required String name,
  }) async {
    final updated = await (update(company)..where((row) => row.id.equals(id)))
        .write(
          CompanyCompanion(
            code: Value(code),
            name: Value(name),
          ),
        );
    return updated > 0;
  }

  Future<int> deleteCompany(int id) {
    return (delete(company)..where((row) => row.id.equals(id))).go();
  }
}