import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import 'package:mobile_sales_app/business_logic/models/receipt.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/database/tables/arrears_list.dart';
import 'package:mobile_sales_app/core/database/tables/arrears_list_item.dart';
import 'package:mobile_sales_app/core/database/tables/receipt.dart';

part 'collection_dao.g.dart';

@DriftAccessor(tables: [ArrearsList, Receipt, ArrearsListItem])
class CollectionDao extends DatabaseAccessor<AppDatabase>
    with _$CollectionDaoMixin {
  CollectionDao(super.db);

  Future<void> insertArrearsData(List<Map<String, dynamic>> arrearsData) async {
    await transaction(() async {
      final mobRefs =
          arrearsData
              .map((d) => d['nno']?.toString() ?? '')
              .where((ref) => ref.isNotEmpty)
              .toSet()
              .toList();
      if (mobRefs.isNotEmpty) {
        const chunkSize = 500;
        for (var i = 0; i < mobRefs.length; i += chunkSize) {
          final end =
              (i + chunkSize < mobRefs.length) ? i + chunkSize : mobRefs.length;
          await (delete(arrearsList)
            ..where((tbl) => tbl.mobRef.isIn(mobRefs.sublist(i, end)))).go();
        }
      }

      await batch((batch) {
        batch.insertAll(
          arrearsList,
          arrearsData.map((data) {
            final nno = data['nno']?.toString() ?? '';
            return ArrearsListCompanion(
              mobRef: Value(nno),
              nno: Value(nno),
              agrNo: Value(nno),
              customerId: Value(data['cus_id']?.toString() ?? ''),
              customerName: Value(data['c_name']?.toString() ?? ''),
              address: Value(data['c_address']?.toString() ?? ''),
              nic: Value(data['nic']?.toString() ?? ''),
              tp: Value(data['tp']?.toString() ?? ''),
              totPaid: Value(data['paid_amount']?.toString() ?? '0'),
              totBal: const Value('0'),
              balance: Value(data['balance']?.toString() ?? '0'),
              storeId: Value(data['store']?.toString() ?? ''),
              installment: const Value('0'),
              otherChargers: Value(data['other_charge']?.toString() ?? '0'),
              penalty: const Value('0'),
              root: Value(data['root']?.toString() ?? '0'),
            );
          }).toList(),
        );
      });
    });
  }

  Future<void> insertReceipts(List<ReceiptModel> receipts) async {
    final now = DateTime.now();
    final dateStr = DateFormat('yyyy-MM-dd').format(now);
    final timeStr = DateFormat('HH:mm:ss').format(now);

    await transaction(() async {
      final agreementNos =
          receipts.map((r) => r.id).where((id) => id.isNotEmpty).toSet().toList();
      if (agreementNos.isNotEmpty) {
        const chunkSize = 500;
        for (var i = 0; i < agreementNos.length; i += chunkSize) {
          final end =
              (i + chunkSize < agreementNos.length)
                  ? i + chunkSize
                  : agreementNos.length;
          await (delete(receipt)
            ..where(
              (tbl) => tbl.agreementNo.isIn(agreementNos.sublist(i, end)),
            )).go();
        }
      }

      await batch((batch) {
        batch.insertAll(
          receipt,
          receipts
              .map(
                (r) => ReceiptCompanion(
                  date: Value(dateStr),
                  nno: Value(int.tryParse(r.id) ?? 0),
                  time: Value(timeStr),
                  sesCode: const Value(0),
                  agreementNo: Value(r.id),
                  customerId: Value(r.customerName),
                  amount: Value(r.amount),
                  paidAmount: Value(r.isPaid ? r.amount : 0.0),
                  payType: Value(r.isPaid ? 'PAID' : 'UNPAID'),
                  latitude: const Value(''),
                  longitude: const Value(''),
                  status: Value(r.isPaid ? 'PAID' : 'UNPAID'),
                ),
              )
              .toList(),
        );
      });
    });
  }

  Future<List<ReceiptData>> getReceipts({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
  }) {
    var query = select(receipt);

    if (searchQuery != null && searchQuery.isNotEmpty) {
      query =
          query..where(
            (tbl) =>
                tbl.customerId.contains(searchQuery) |
                tbl.agreementNo.contains(searchQuery),
          );
    }

    query = query..limit(limit, offset: offset);
    return query.get();
  }

  Future<int> getReceiptsCount({String? searchQuery}) async {
    var query = selectOnly(receipt)..addColumns([receipt.receiptNo.count()]);

    if (searchQuery != null && searchQuery.isNotEmpty) {
      query =
          query..where(
            receipt.customerId.contains(searchQuery) |
                receipt.agreementNo.contains(searchQuery),
          );
    }

    final result = await query.getSingle();
    return result.read(receipt.receiptNo.count()) ?? 0;
  }

  Future<void> clearArrearsData() => delete(arrearsList).go();
  Future<void> clearReceipts() => delete(receipt).go();
  Future<void> clearArrearsListItems() => delete(arrearsListItem).go();

  Future<void> insertArrearsListItems(List<Map<String, dynamic>> items) async {
    await transaction(() async {
      final mobRefs =
          items
              .map((d) => d['mob_ref']?.toString() ?? '')
              .where((ref) => ref.isNotEmpty)
              .toSet()
              .toList();
      if (mobRefs.isNotEmpty) {
        const chunkSize = 500;
        for (var i = 0; i < mobRefs.length; i += chunkSize) {
          final end =
              (i + chunkSize < mobRefs.length) ? i + chunkSize : mobRefs.length;
          await (delete(arrearsListItem)
            ..where((tbl) => tbl.mobRef.isIn(mobRefs.sublist(i, end)))).go();
        }
      }

      await batch((batch) {
        batch.insertAll(
          arrearsListItem,
          items
              .map(
                (data) => ArrearsListItemCompanion(
                  mobRef: Value(data['mob_ref']?.toString() ?? ''),
                  itemName: Value(data['item_name']?.toString() ?? ''),
                ),
              )
              .toList(),
        );
      });
    });
  }

  Future<List<ArrearsListItemData>> getArrearsListItems(String mobRef) {
    return (select(arrearsListItem)
      ..where((tbl) => tbl.mobRef.equals(mobRef))).get();
  }

  Future<List<ArrearsListItemData>> getAllArrearsListItems() {
    return select(arrearsListItem).get();
  }
}
