import 'package:drift/drift.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/database/tables/arrears_list.dart';
import 'package:mobile_sales_app/core/database/tables/receipt.dart';

part 'arrears_dao.g.dart';

@DriftAccessor(tables: [ArrearsList, Receipt])
class ArrearsDao extends DatabaseAccessor<AppDatabase> with _$ArrearsDaoMixin {
  ArrearsDao(super.db);

  ({String whereSql, List<Variable<Object>> variables}) _buildWhereClause({
    String? searchQuery,
    PaymentFilter paymentFilter = PaymentFilter.all,
  }) {
    final conditions = <String>[];
    final variables = <Variable<Object>>[];

    if (searchQuery != null && searchQuery.isNotEmpty) {
      final likePattern = '%$searchQuery%';
      conditions.add(
        '(a.customer_name LIKE ? OR a.agr_no LIKE ? OR a.customer_id LIKE ? OR a.nic LIKE ? OR a.tp LIKE ?)',
      );
      for (var i = 0; i < 5; i++) {
        variables.add(Variable<String>(likePattern));
      }
    }

    switch (paymentFilter) {
      case PaymentFilter.pending:
        conditions.add(
          '(CAST(COALESCE(NULLIF(a.balance, \'\'), \'0\') AS REAL) - COALESCE(r.total_paid, 0.0)) > 0',
        );
        break;
      case PaymentFilter.paid:
        conditions.add(
          '(CAST(COALESCE(NULLIF(a.balance, \'\'), \'0\') AS REAL) - COALESCE(r.total_paid, 0.0)) <= 0',
        );
        break;
      case PaymentFilter.notPaid:
        conditions.add('COALESCE(r.receipt_count, 0) = 0');
        break;
      case PaymentFilter.partiallyPaid:
        conditions.add(
          'COALESCE(r.receipt_count, 0) > 0 AND (CAST(COALESCE(NULLIF(a.balance, \'\'), \'0\') AS REAL) - COALESCE(r.total_paid, 0.0)) > 0',
        );
        break;
      case PaymentFilter.all:
        break;
    }

    final whereSql =
        conditions.isEmpty ? '' : 'WHERE ${conditions.join(' AND ')}';
    return (whereSql: whereSql, variables: variables);
  }

  /// Queries arrears with SQL-level payment filtering and accurate pagination.
  Future<List<ArrearsListData>> getArrearsList({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
    PaymentFilter paymentFilter = PaymentFilter.all,
  }) async {
    final filter = _buildWhereClause(
      searchQuery: searchQuery,
      paymentFilter: paymentFilter,
    );

    final sql = '''
      SELECT a.*
      FROM arrears_list a
      LEFT JOIN (
        SELECT
          agreement_no,
          SUM(COALESCE(paid_amount, 0.0)) AS total_paid,
          COUNT(*) AS receipt_count
        FROM receipt
        GROUP BY agreement_no
      ) r ON r.agreement_no = a.mob_ref
      ${filter.whereSql}
      ORDER BY a.customer_name ASC
      LIMIT ? OFFSET ?
    ''';

    final rows =
        await customSelect(
          sql,
          variables: [
            ...filter.variables,
            Variable<int>(limit),
            Variable<int>(offset),
          ],
          readsFrom: {arrearsList, receipt},
        ).get();

    return rows.map((row) => arrearsList.map(row.data)).toList();
  }

  Future<int> getArrearsCount({
    String? searchQuery,
    PaymentFilter paymentFilter = PaymentFilter.all,
  }) async {
    final filter = _buildWhereClause(
      searchQuery: searchQuery,
      paymentFilter: paymentFilter,
    );

    final sql = '''
      SELECT COUNT(*) AS cnt
      FROM arrears_list a
      LEFT JOIN (
        SELECT
          agreement_no,
          SUM(COALESCE(paid_amount, 0.0)) AS total_paid,
          COUNT(*) AS receipt_count
        FROM receipt
        GROUP BY agreement_no
      ) r ON r.agreement_no = a.mob_ref
      ${filter.whereSql}
    ''';

    final row =
        await customSelect(
          sql,
          variables: filter.variables,
          readsFrom: {arrearsList, receipt},
        ).getSingle();

    return row.read<int>('cnt');
  }
}
