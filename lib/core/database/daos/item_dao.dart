import 'package:drift/drift.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart' as model;
import 'package:mobile_sales_app/business_logic/models/item_free.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/database/tables/item_free.dart';
import 'package:mobile_sales_app/core/database/tables/item_movement.dart';
import 'package:mobile_sales_app/core/database/tables/item_table.dart';

part 'item_dao.g.dart';

@DriftAccessor(tables: [ItemTable, ItemMovement, ItemFree])
class ItemDao extends DatabaseAccessor<AppDatabase> with _$ItemDaoMixin {
  ItemDao(super.db);

  Future<void> insertItems(List<model.Item> items) async {
    // Deduplicate incoming items by itemId (fallback to code), keeping the latest row.
    final dedupedMap = <String, model.Item>{};
    for (final item in items) {
      final key = item.itemId != null ? 'id:${item.itemId}' : 'code:${item.code}';
      dedupedMap[key] = item;
    }
    final uniqueItems = dedupedMap.values.toList();

    await transaction(() async {
      const chunkSize = 500;
      final codes = uniqueItems.map((e) => e.code).toSet().toList();
      if (codes.isNotEmpty) {
        for (var i = 0; i < codes.length; i += chunkSize) {
          final end =
              (i + chunkSize < codes.length) ? i + chunkSize : codes.length;
          await (delete(itemTable)
            ..where((tbl) => tbl.code.isIn(codes.sublist(i, end)))).go();
        }
      }

      final itemIds =
          uniqueItems.map((e) => e.itemId).whereType<int>().toSet().toList();
      if (itemIds.isNotEmpty) {
        for (var i = 0; i < itemIds.length; i += chunkSize) {
          final end =
              (i + chunkSize < itemIds.length) ? i + chunkSize : itemIds.length;
          await (delete(itemTable)
            ..where((tbl) => tbl.itemId.isIn(itemIds.sublist(i, end)))).go();
        }
      }

      await batch((batch) {
        batch.insertAll(
          itemTable,
          uniqueItems
              .map(
                (i) => ItemTableCompanion(
                  itemId: Value(i.itemId),
                  code: Value(i.code),
                  name: Value(i.name),
                  model: Value(i.model),
                  minPrice: Value(i.minPrice),
                  maxPrice: Value(i.maxPrice),
                  batchNo: Value(i.batchNo),
                  storeCode: Value(i.storeCode),
                  taxRate: Value(i.taxRate),
                  cl: Value(i.cluster),
                  bc: Value(i.branch),
                  qty: Value(i.qty),
                  mainCategoryId: Value(i.mainCategoryId),
                  mainCategoryCode: Value(i.mainCategoryCode),
                ),
              )
              .toList(),
          mode: InsertMode.insertOrReplace,
        );
      });
    });
  }

  Future<List<ItemTableData>> getItems({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
    int? mainCategoryId,
  }) async {
    var query = select(itemTable);

    if (searchQuery != null && searchQuery.isNotEmpty) {
      query =
          query..where(
            (tbl) =>
                tbl.name.contains(searchQuery) |
                tbl.code.contains(searchQuery) |
                tbl.model.contains(searchQuery),
          );
    }
    if (mainCategoryId != null) {
      query = query..where((tbl) => tbl.mainCategoryId.equals(mainCategoryId));
    }

    query = query..limit(limit, offset: offset);
    return query.get();
  }

  Future<int> getItemsCount({String? searchQuery, int? mainCategoryId}) async {
    var query = selectOnly(itemTable)..addColumns([itemTable.code.count()]);

    if (searchQuery != null && searchQuery.isNotEmpty) {
      query =
          query..where(
            itemTable.name.contains(searchQuery) |
                itemTable.code.contains(searchQuery) |
                itemTable.model.contains(searchQuery),
          );
    }
    if (mainCategoryId != null) {
      query =
          query..where(itemTable.mainCategoryId.equals(mainCategoryId));
    }

    final result = await query.getSingle();
    return result.read(itemTable.code.count()) ?? 0;
  }

  Future<void> clearItems() async {
    await delete(itemTable).go();
  }

  Future<ItemTableData?> getItemByCode(String code) async {
    return (select(itemTable)
      ..where((tbl) => tbl.code.equals(code))).getSingleOrNull();
  }

  /// Fetches items along with their net available quantity in 2 queries total
  /// (eliminating the previous N+1 per-item movement query loop).
  Future<List<ItemWithAvailableQty>> getItemsWithAvailableQty({
    int limit = 50,
    int offset = 0,
    String? searchQuery,
    int? mainCategoryId,
  }) async {
    final items = await getItems(
      limit: limit,
      offset: offset,
      searchQuery: searchQuery,
      mainCategoryId: mainCategoryId,
    );

    if (items.isEmpty) {
      return [];
    }

    final codes = items.map((e) => e.code).toSet().toList();
    final netMovementMap = <String, double>{};

    const chunkSize = 500;
    for (var i = 0; i < codes.length; i += chunkSize) {
      final end = (i + chunkSize < codes.length) ? i + chunkSize : codes.length;
      final chunk = codes.sublist(i, end);

      final movementRows =
          await (selectOnly(itemMovement)
                ..addColumns([
                  itemMovement.code,
                  itemMovement.qin.sum(),
                  itemMovement.qout.sum(),
                ])
                ..where(itemMovement.code.isIn(chunk))
                ..groupBy([itemMovement.code]))
              .get();

      for (final row in movementRows) {
        final code = row.read(itemMovement.code) ?? '';
        final qin = row.read(itemMovement.qin.sum()) ?? 0.0;
        final qout = row.read(itemMovement.qout.sum()) ?? 0.0;
        netMovementMap[code] = qin - qout;
      }
    }

    return items.map((item) {
      final netMovement = netMovementMap[item.code] ?? 0.0;
      final calculatedQty = item.qty.toDouble() + netMovement;
      final availableQty = calculatedQty < 0 ? 0 : calculatedQty.round();
      return ItemWithAvailableQty(item: item, availableQty: availableQty);
    }).toList();
  }

  Future<ItemWithAvailableQty?> getItemWithAvailableQtyByCode(
    String code,
  ) async {
    final item = await getItemByCode(code);
    if (item == null) return null;

    final movementResult =
        await (selectOnly(itemMovement)
              ..addColumns([itemMovement.qin.sum(), itemMovement.qout.sum()])
              ..where(itemMovement.code.equals(code)))
            .getSingleOrNull();

    final qinSum = movementResult?.read(itemMovement.qin.sum()) ?? 0.0;
    final qoutSum = movementResult?.read(itemMovement.qout.sum()) ?? 0.0;
    final calculatedQty = item.qty.toDouble() + (qinSum - qoutSum);
    final availableQty = calculatedQty < 0 ? 0 : calculatedQty.round();

    return ItemWithAvailableQty(item: item, availableQty: availableQty);
  }

  Future<int> getItemsWithAvailableQtyCount({String? searchQuery}) {
    return getItemsCount(searchQuery: searchQuery);
  }

  Future<void> insertItemFreeList(List<ItemFreeModel> freeItems) async {
    await batch((batch) {
      batch.insertAll(
        itemFree,
        freeItems
            .map(
              (f) => ItemFreeCompanion(
                code: Value(f.code),
                description: Value(f.description),
                qty: Value(f.qty),
                noOfItemsFree: Value(f.noOfItemsFree),
              ),
            )
            .toList(),
        mode: InsertMode.insertOrReplace,
      );
    });
  }

  Future<void> clearItemFree() async {
    await delete(itemFree).go();
  }
}
