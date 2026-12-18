import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class SalesScreen extends ConsumerStatefulWidget {
  final String customerId;
  final String customerName;

  const SalesScreen({
    super.key,
    required this.customerId,
    required this.customerName,
  });

  @override
  ConsumerState<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends ConsumerState<SalesScreen> {
  @override
  void initState() {
    super.initState();
    _loadInitialItems();
  }

  void _loadInitialItems() {
    Logger().d('Loading initial sales items for customer ${widget.customerId}');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(itemProvider.notifier).loadInitialSalesItems();
    });
  }

  Future<bool> _handleBackNavigation() async {
    final salesState = ref.read(salesProvider);

    // If cart is empty, allow navigation without dialog
    if (!salesState.hasItems) {
      ref.read(salesProvider.notifier).clearAllSalesData();
      return true;
    }

    // Show confirmation dialog if cart has items
    final shouldLeave = await AppDialogs.showConfirm(
      context: context,
      title: 'Cancel Sale?',
      message:
          'You have ${salesState.itemCount} items in your cart. Are you sure you want to cancel this sale? All items and discounts will be cleared.',
      confirmText: 'Yes, Cancel Sale',
      cancelText: 'Continue Sale',
    );

    if (shouldLeave == true) {
      ref.read(salesProvider.notifier).clearAllSalesData();
      return true;
    }

    return false;
  }

  void _showAddProductSheet() async {
    // Load all items first
    await ref.read(itemProvider.notifier).loadAllItems();
    final allItems = ref.read(itemProvider).localItems;

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => _AddProductsScreen(
              items: allItems,
              onItemAdded: (item) {
                ref.read(salesProvider.notifier).addItemToCart(item);
              },
            ),
        fullscreenDialog: true,
      ),
    );
  }

  void _goToCart() {
    context.push(
      RouteNames.cartWithParams(widget.customerId, widget.customerName),
    );
  }

  @override
  Widget build(BuildContext context) {
    final itemState = ref.watch(itemProvider);
    final salesState = ref.watch(salesProvider);

    // Listen to sales state changes for snackbars
    ref.listen<SalesState>(salesProvider, (previous, next) {
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error!),
            backgroundColor: AppTheme.errorRed,
          ),
        );
        ref.read(salesProvider.notifier).clearError();
      }
    });

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final shouldPop = await _handleBackNavigation();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.getBackgroundColor(context),
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Sales'),
              Text(
                widget.customerName,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.cardWhite.withValues(alpha: 0.8),
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
          backgroundColor: AppTheme.primaryBlue,
          foregroundColor: AppTheme.cardWhite,
          elevation: 0,
        ),
        body: Column(
          children: [
            // Add More Products Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.add),
                  label: const Text('Add More Products'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentOrange,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _showAddProductSheet,
                ),
              ),
            ),

            // Top 5 Items Section Header
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            //   child: Row(
            //     children: [
            //       Icon(
            //         Icons.trending_up,
            //         color: AppTheme.primaryBlue,
            //         size: 20,
            //       ),
            //       const SizedBox(width: 8),
            //       Text(
            //         'Top Selling Items',
            //         style: TextStyle(
            //           fontSize: 16,
            //           fontWeight: FontWeight.bold,
            //           color: AppTheme.getPrimaryTextColor(context),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),

            // Top 5 Items List
            Expanded(
              child:
                  itemState.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : itemState.localItems.isEmpty
                      ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.inventory_2_outlined,
                              size: 64,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No items available',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Download items from the Downloads screen',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                      )
                      : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount:
                            itemState.localItems
                                .take(5)
                                .length, // Only show first 5 items
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = itemState.localItems[index];
                          return _buildProductListTile(item, salesState);
                        },
                      ),
            ),
          ],
        ),
        bottomNavigationBar: _buildCartSummaryBar(salesState),
      ),
    );
  }

  Widget _buildProductListTile(Item item, SalesState salesState) {
    final cartItem = ref.read(salesProvider.notifier).getCartItem(item.indexNo);
    final quantityInCart = cartItem?.quantity ?? 0;

    return Container(
      decoration: AppTheme.getBusinessCardDecoration(context),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: AppTheme.getPrimaryTextColor(context),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Code: ${item.code}',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.getTertiaryTextColor(context),
                        ),
                      ),
                      Text(
                        'Price: Rs.${item.maxPrice.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                      Text(
                        'Available: ${item.qty}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      // Quantity controls
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.getSurfaceColor(context),
                          borderRadius: BorderRadius.circular(8),
                          border:
                              quantityInCart == item.qty
                                  ? Border.all(
                                    color: AppTheme.errorRed,
                                    width: 1,
                                  )
                                  : null,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Decrease button
                            IconButton(
                              onPressed:
                                  quantityInCart > 0
                                      ? () {
                                        if (quantityInCart == 1) {
                                          ref
                                              .read(salesProvider.notifier)
                                              .removeItemFromCart(item.indexNo);
                                        } else {
                                          ref
                                              .read(salesProvider.notifier)
                                              .updateItemQuantity(
                                                item.indexNo,
                                                quantityInCart - 1,
                                              );
                                        }
                                      }
                                      : null,
                              icon: Icon(
                                quantityInCart == 1
                                    ? Icons.delete_outline
                                    : Icons.remove,
                                size: 18,
                              ),
                              color:
                                  quantityInCart > 0
                                      ? AppTheme.errorRed
                                      : AppTheme.getSecondaryTextColor(context),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 32,
                                minHeight: 32,
                              ),
                            ),
                            // Quantity display
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: Text(
                                quantityInCart.toString(),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.getPrimaryTextColor(context),
                                ),
                              ),
                            ),
                            // Increase button
                            IconButton(
                              onPressed:
                                  quantityInCart < item.qty
                                      ? () {
                                        if (quantityInCart == 0) {
                                          ref
                                              .read(salesProvider.notifier)
                                              .addItemToCart(item);
                                        } else {
                                          ref
                                              .read(salesProvider.notifier)
                                              .updateItemQuantity(
                                                item.indexNo,
                                                quantityInCart + 1,
                                              );
                                        }
                                      }
                                      : null, // Just disable the button, no action
                              icon: const Icon(Icons.add, size: 18),
                              color:
                                  quantityInCart < item.qty
                                      ? AppTheme.successGreen
                                      : AppTheme.getSecondaryTextColor(context),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 32,
                                minHeight: 32,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Max quantity indicator
                      if (quantityInCart == item.qty) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Max Qty',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppTheme.errorRed,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCartSummaryBar(SalesState salesState) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: 12 + MediaQuery.of(context).viewPadding.bottom,
      ),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Cart summary
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${salesState.itemCount} items in cart',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                  Text(
                    '${salesState.totalQuantity} total quantity',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                ],
              ),
            ),

            // View Cart button
            ElevatedButton.icon(
              onPressed: salesState.hasItems ? _goToCart : null,
              icon: const Icon(Icons.shopping_cart),
              label: const Text('View Cart'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Full-screen Add Products Screen with search
class _AddProductsScreen extends ConsumerStatefulWidget {
  final List<Item> items;
  final Function(Item) onItemAdded;

  const _AddProductsScreen({required this.items, required this.onItemAdded});

  @override
  ConsumerState<_AddProductsScreen> createState() => _AddProductsScreenState();
}

class _AddProductsScreenState extends ConsumerState<_AddProductsScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Item> _filteredItems = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _filteredItems = widget.items;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.toLowerCase();
      _filteredItems =
          widget.items.where((item) {
            return item.name.toLowerCase().contains(_searchQuery) ||
                item.code.toLowerCase().contains(_searchQuery);
          }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final salesState = ref.watch(salesProvider);

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Add Products'),
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.cardWhite,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (salesState.hasItems)
            IconButton(
              icon: Badge(
                label: Text('${salesState.itemCount}'),
                child: const Icon(Icons.shopping_cart),
              ),
              onPressed: () {
                Navigator.pop(context);
                // Navigate to cart - you may want to add this functionality
              },
            ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: AppTheme.getCardColor(context),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products by name or code...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon:
                    _searchQuery.isNotEmpty
                        ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                          },
                        )
                        : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: AppTheme.getBorderColor(context),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: AppTheme.getBorderColor(context),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppTheme.primaryBlue, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),

          // Search Results Info
          if (_searchQuery.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Text(
                    'Found ${_filteredItems.length} items',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                  if (_searchQuery.isNotEmpty)
                    TextButton(
                      onPressed: () {
                        _searchController.clear();
                      },
                      child: const Text('Clear Search'),
                    ),
                ],
              ),
            ),

          // Items List
          Expanded(
            child:
                _filteredItems.isEmpty
                    ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _searchQuery.isNotEmpty
                                ? Icons.search_off
                                : Icons.inventory_2_outlined,
                            size: 64,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _searchQuery.isNotEmpty
                                ? 'No products found'
                                : 'No products available',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                          if (_searchQuery.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              'Try searching with different keywords',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ],
                      ),
                    )
                    : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: _filteredItems.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = _filteredItems[index];
                        return _buildProductTile(item, salesState);
                      },
                    ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductTile(Item item, SalesState salesState) {
    final cartItem = ref.read(salesProvider.notifier).getCartItem(item.indexNo);
    final quantityInCart = cartItem?.quantity ?? 0;

    return Container(
      decoration: AppTheme.getBusinessCardDecoration(context),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: AppTheme.getPrimaryTextColor(context),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Code: ${item.code}',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.getTertiaryTextColor(context),
                        ),
                      ),
                      Text(
                        'Price: Rs.${item.maxPrice.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                      if (item.qty > 0)
                        Text(
                          'Available: ${item.qty}',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                    ],
                  ),
                  Column(
                    children: [
                      // Quantity controls
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.getSurfaceColor(context),
                          borderRadius: BorderRadius.circular(8),
                          border:
                              quantityInCart == item.qty
                                  ? Border.all(
                                    color: AppTheme.errorRed,
                                    width: 1,
                                  )
                                  : null,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Decrease button
                            IconButton(
                              onPressed:
                                  quantityInCart > 0
                                      ? () {
                                        if (quantityInCart == 1) {
                                          ref
                                              .read(salesProvider.notifier)
                                              .removeItemFromCart(item.indexNo);
                                        } else {
                                          ref
                                              .read(salesProvider.notifier)
                                              .updateItemQuantity(
                                                item.indexNo,
                                                quantityInCart - 1,
                                              );
                                        }
                                      }
                                      : null,
                              icon: Icon(
                                quantityInCart == 1
                                    ? Icons.delete_outline
                                    : Icons.remove,
                                size: 18,
                              ),
                              color:
                                  quantityInCart > 0
                                      ? AppTheme.errorRed
                                      : AppTheme.getSecondaryTextColor(context),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 32,
                                minHeight: 32,
                              ),
                            ),
                            // Quantity display
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: Text(
                                quantityInCart.toString(),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.getPrimaryTextColor(context),
                                ),
                              ),
                            ),
                            // Increase button
                            IconButton(
                              onPressed:
                                  quantityInCart < item.qty
                                      ? () {
                                        if (quantityInCart == 0) {
                                          ref
                                              .read(salesProvider.notifier)
                                              .addItemToCart(item);
                                        } else {
                                          ref
                                              .read(salesProvider.notifier)
                                              .updateItemQuantity(
                                                item.indexNo,
                                                quantityInCart + 1,
                                              );
                                        }
                                      }
                                      : null, // Just disable the button
                              icon: const Icon(Icons.add, size: 18),
                              color:
                                  quantityInCart < item.qty
                                      ? AppTheme.successGreen
                                      : AppTheme.getSecondaryTextColor(context),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 32,
                                minHeight: 32,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Max quantity indicator
                      if (quantityInCart == item.qty) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Max Qty',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppTheme.errorRed,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
