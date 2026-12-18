import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_sales_app/business_logic/models/cart_item.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/ui/screens/main/add_product_screen.dart';

class _FakeItemNotifier extends StateNotifier<ItemState>
    implements ItemNotifier {
  _FakeItemNotifier(super.state);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeSalesNotifier extends StateNotifier<SalesState>
    implements SalesNotifier {
  _FakeSalesNotifier(super.state);

  @override
  SalesCartItem? getCartItem(int indexNo) => null;

  @override
  bool isItemInCart(int indexNo) => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Item _makeItem(int id, String name) {
  return Item(
    indexNo: id,
    code: 'ITM00$id',
    name: name,
    minPrice: 100,
    maxPrice: 120,
    batchNo: 'B1',
    storeCode: 'ST01',
    taxRate: 0,
    cluster: 'CL01',
    branch: 'BR01',
    qty: 50,
    availableQty: 50,
  );
}

void main() {
  testWidgets(
    'AddProductsScreen does not throw ref-after-dispose when searching rapidly',
    (tester) async {
      final items = [
        _makeItem(1, 'Aklan Thermo Flask'),
        _makeItem(2, 'Aklan Grinder 550W'),
        _makeItem(3, 'Kettle Steel 2L'),
      ];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            itemProvider.overrideWith(
              (_) => _FakeItemNotifier(ItemState(localItems: items)),
            ),
            salesProvider.overrideWith(
              (_) => _FakeSalesNotifier(const SalesState()),
            ),
          ],
          child: const MaterialApp(
            home: AddProductsScreen(
              customerId: '',
              customerName: '',
              isEmbeddedInShell: true,
            ),
          ),
        ),
      );
      await tester.pump();

      // Rapidly filter out items before/across post-frame callbacks
      final searchField = find.byType(TextField).first;
      await tester.enterText(searchField, 'Kettle');
      await tester.pump();
      await tester.enterText(searchField, 'Grinder');
      await tester.pump();
      await tester.enterText(searchField, '');
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Aklan Thermo Flask'), findsOneWidget);
      expect(find.text('Kettle Steel 2L'), findsOneWidget);
    },
  );
}
