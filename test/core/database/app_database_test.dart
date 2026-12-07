import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart' as model;
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('UserLoginDao', () {
    test('saveUserLogin replaces existing login atomically', () async {
      await db.saveUserLogin(
        username: 'john',
        macAddress: 'AA:BB:CC',
        userDetails: {'emp_code': 'E01', 'cl': 'C1', 'bc': 'B1'},
        userId: 1,
      );
      await db.saveUserLogin(
        username: 'john',
        macAddress: 'DD:EE:FF',
        userDetails: {'emp_code': 'E02', 'cl': 'C2', 'bc': 'B2'},
        userId: 2,
      );

      final rows = await db.select(db.userLogin).get();
      expect(rows.length, 1);
      expect(rows.first.macAddress, 'DD:EE:FF');
      expect(rows.first.userId, 2);
    });
  });

  group('ItemDao', () {
    test('insertItems does not duplicate rows on repeated sync', () async {
      final item = model.Item(
        indexNo: 1,
        code: 'ITM001',
        name: 'Widget A',
        model: 'M1',
        minPrice: 100,
        maxPrice: 120,
        batchNo: 'B1',
        storeCode: 'S1',
        taxRate: 0,
        cluster: 'C1',
        branch: 'BR1',
        qty: 10,
      );

      await db.insertItems([item]);
      await db.insertItems([item]);

      final count = await db.getItemsCount();
      expect(count, 1);
    });

    test('getItemsWithAvailableQty computes net stock accurately', () async {
      await db.insertItems([
        model.Item(
          indexNo: 2,
          code: 'ITM002',
          name: 'Widget B',
          model: 'M2',
          minPrice: 50,
          maxPrice: 60,
          batchNo: 'B1',
          storeCode: 'S1',
          taxRate: 0,
          cluster: 'C1',
          branch: 'BR1',
          qty: 20,
        ),
      ]);

      await db.into(db.itemMovement).insert(
        ItemMovementCompanion.insert(
          code: 'ITM002',
          batch: 'B1',
          qin: 5,
          qout: 8,
          status: 'IN',
        ),
      );

      final items = await db.getItemsWithAvailableQty();
      expect(items.length, 1);
      expect(items.first.availableQty, 17);
    });
  });

  group('ArrearsDao', () {
    test('filters by payment status in SQL with accurate pagination', () async {
      await db.insertArrearsData([
        {
          'nno': 'AGR1',
          'cus_id': 'C1',
          'c_name': 'Alice',
          'balance': '100',
        },
        {
          'nno': 'AGR2',
          'cus_id': 'C2',
          'c_name': 'Bob',
          'balance': '200',
        },
        {
          'nno': 'AGR3',
          'cus_id': 'C3',
          'c_name': 'Charlie',
          'balance': '300',
        },
      ]);

      // AGR1 fully paid
      await db.into(db.receipt).insert(
        ReceiptCompanion.insert(
          agreementNo: const Value('AGR1'),
          paidAmount: const Value(100),
        ),
      );
      // AGR2 partially paid
      await db.into(db.receipt).insert(
        ReceiptCompanion.insert(
          agreementNo: const Value('AGR2'),
          paidAmount: const Value(50),
        ),
      );

      final paid = await db.getArrearsList(paymentFilter: PaymentFilter.paid);
      final partial = await db.getArrearsList(
        paymentFilter: PaymentFilter.partiallyPaid,
      );
      final notPaid = await db.getArrearsList(
        paymentFilter: PaymentFilter.notPaid,
      );

      expect(paid.map((e) => e.mobRef), ['AGR1']);
      expect(partial.map((e) => e.mobRef), ['AGR2']);
      expect(notPaid.map((e) => e.mobRef), ['AGR3']);
      expect(
        await db.getArrearsCount(paymentFilter: PaymentFilter.notPaid),
        1,
      );
    });
  });
}
