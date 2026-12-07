import 'package:drift/drift.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/database/tables/customer.dart';
import 'package:mobile_sales_app/core/database/tables/customer_visit_table.dart';
import 'package:mobile_sales_app/business_logic/models/customer.dart' as model;

part 'customer_dao.g.dart';

@DriftAccessor(tables: [Customer, CustomerVisitTable])
class CustomerDao extends DatabaseAccessor<AppDatabase>
    with _$CustomerDaoMixin {
  CustomerDao(super.db);

  final Logger _logger = Logger();

  Future<void> insertCustomers(List<model.CustomerModel> models) async {
    await batch((batch) {
      batch.insertAll(
        customer,
        models
            .map(
              (c) => CustomerCompanion(
                code: Value(c.code),
                nic: Value(c.nic),
                name: Value(c.name),
                address: Value(c.address),
                telephone: Value(c.telephone),
                isMobileCus: Value(c.isMobileCustomer),
                isTax: Value(c.isTax),
                taxRegNo: Value(c.taxRegNo),
              ),
            )
            .toList(),
        mode: InsertMode.insertOrReplace,
      );
    });
  }

  Future<List<CustomerData>> getCustomers({
    int limit = 20,
    int offset = 0,
    String? searchQuery,
  }) async {
    var query = select(customer);

    if (searchQuery != null && searchQuery.isNotEmpty) {
      query =
          query..where(
            (tbl) =>
                tbl.name.contains(searchQuery) |
                tbl.code.contains(searchQuery) |
                tbl.telephone.contains(searchQuery),
          );
    }

    query = query..limit(limit, offset: offset);
    return query.get();
  }

  Future<int> getCustomerCount({String? searchQuery}) async {
    var query = selectOnly(customer)..addColumns([customer.code.count()]);

    if (searchQuery != null && searchQuery.isNotEmpty) {
      query =
          query..where(
            customer.name.contains(searchQuery) |
                customer.code.contains(searchQuery) |
                customer.telephone.contains(searchQuery),
          );
    }

    final result = await query.getSingle();
    return result.read(customer.code.count()) ?? 0;
  }

  Future<CustomerData?> getCustomerByCode(String code) async {
    return (select(customer)
      ..where((tbl) => tbl.code.equals(code))).getSingleOrNull();
  }

  Future<List<CustomerWithVisitCount>> getCustomersWithVisitCounts({
    int limit = 20,
    int offset = 0,
    String? searchQuery,
  }) async {
    final customers = await getCustomers(
      limit: limit,
      offset: offset,
      searchQuery: searchQuery,
    );

    if (customers.isEmpty) {
      return [];
    }

    final customerCodes = customers.map((c) => c.code).toList();
    final visitCountMap = await _fetchVisitCounts(customerCodes);

    return customers.map((c) {
      final visitCount = visitCountMap[c.code] ?? 0;
      return CustomerWithVisitCount(
        customer: c,
        visitCount: visitCount,
        hasVisits: visitCount > 0,
      );
    }).toList();
  }

  Future<List<CustomerWithVisitInfo>> getCustomersWithLatestVisitInfo({
    int limit = 20,
    int offset = 0,
    String? searchQuery,
  }) async {
    final customers = await getCustomers(
      limit: limit,
      offset: offset,
      searchQuery: searchQuery,
    );

    if (customers.isEmpty) {
      return [];
    }

    final customerCodes = customers.map((c) => c.code).toList();
    final visitCountMap = await _fetchVisitCounts(customerCodes);
    final latestVisitMap = await _fetchLatestVisits(customerCodes);

    return customers.map((c) {
      final visitCount = visitCountMap[c.code] ?? 0;
      final latestVisit = latestVisitMap[c.code];

      DateTime? latestVisitTime;
      if (latestVisit != null) {
        final rawDateTime =
            '${latestVisit['visitDate']}T${latestVisit['visitTime']}';
        latestVisitTime = DateTime.tryParse(rawDateTime);
        if (latestVisitTime == null) {
          _logger.w('Invalid visit timestamp for customer ${c.code}: $rawDateTime');
        }
      }

      return CustomerWithVisitInfo(
        customer: c,
        visitCount: visitCount,
        hasVisits: visitCount > 0,
        latestVisitTime: latestVisitTime,
        latestVisitReason: latestVisit?['reason'],
      );
    }).toList();
  }

  Future<Map<String, int>> _fetchVisitCounts(List<String> customerCodes) async {
    final visitCountMap = <String, int>{};
    const chunkSize = 500;
    for (var i = 0; i < customerCodes.length; i += chunkSize) {
      final end = (i + chunkSize < customerCodes.length)
          ? i + chunkSize
          : customerCodes.length;
      final chunk = customerCodes.sublist(i, end);

      final visitCountsQuery =
          selectOnly(customerVisitTable)
            ..addColumns([
              customerVisitTable.customerCode,
              customerVisitTable.id.count(),
            ])
            ..where(customerVisitTable.customerCode.isIn(chunk))
            ..groupBy([customerVisitTable.customerCode]);

      final visitCountResults = await visitCountsQuery.get();
      for (final result in visitCountResults) {
        final code = result.read(customerVisitTable.customerCode) ?? '';
        final count = result.read(customerVisitTable.id.count()) ?? 0;
        visitCountMap[code] = count;
      }
    }
    return visitCountMap;
  }

  Future<Map<String, Map<String, dynamic>>> _fetchLatestVisits(
    List<String> customerCodes,
  ) async {
    final latestVisitMap = <String, Map<String, dynamic>>{};
    const chunkSize = 500;
    for (var i = 0; i < customerCodes.length; i += chunkSize) {
      final end = (i + chunkSize < customerCodes.length)
          ? i + chunkSize
          : customerCodes.length;
      final chunk = customerCodes.sublist(i, end);

      final latestVisitsQuery = '''
        SELECT cv1.customer_code, cv1.visit_date, cv1.visit_time, cv1.reason
        FROM customer_visit_table cv1
        INNER JOIN (
          SELECT customer_code, MAX(id) as max_id
          FROM customer_visit_table
          WHERE customer_code IN (${chunk.map((_) => '?').join(',')})
          GROUP BY customer_code
        ) cv2 ON cv1.customer_code = cv2.customer_code AND cv1.id = cv2.max_id
      ''';

      final latestVisitResults =
          await customSelect(
            latestVisitsQuery,
            variables: chunk.map((code) => Variable<String>(code)).toList(),
          ).get();

      for (final result in latestVisitResults) {
        final code = result.read<String>('customer_code');
        latestVisitMap[code] = {
          'visitDate': result.read<String>('visit_date'),
          'visitTime': result.read<String>('visit_time'),
          'reason': result.read<String>('reason'),
        };
      }
    }
    return latestVisitMap;
  }
}
