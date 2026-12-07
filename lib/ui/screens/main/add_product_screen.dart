import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/business_logic/models/return_type.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

// Create a search provider for managing search state
final searchQueryProvider = StateProvider<String>((ref) => '');

// Product tile form state providers
final quantityProvider = StateProvider.family<int, int>((ref, itemIndexNo) => 0);
final returnQuantityProvider = StateProvider.family<int, int>((ref, itemIndexNo) => 0);
final selectedReturnTypeProvider = StateProvider.family<ReturnTypeModel, int>(
  (ref, itemIndexNo) => ReturnTypeModel.defaultReturnType,
);

class AddProductsScreen extends ConsumerStatefulWidget {
  final String customerName;
  final String customerId;

  const AddProductsScreen({
    super.key,
    required this.customerName,
    required this.customerId,
  });

  @override
  ConsumerState<AddProductsScreen> createState() => _AddProductsScreenState();
}

class _AddProductsScreenState extends ConsumerState<AddProductsScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);

    // Load items when screen initializes if not already loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final itemState = ref.read(itemProvider);
      if (itemState.localItems.isEmpty && !itemState.isLoading) {
        ref.read(itemProvider.notifier).loadLocalItems();
      }
      
      // Initialize cart data for this customer to restore any saved cart
      ref.read(salesProvider.notifier).initializeForCustomer(widget.customerId);
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    ref.read(searchQueryProvider.notifier).state =
        _searchController.text.toLowerCase();
  }

  void _loadItemsFromProvider() {
    ref.read(itemProvider.notifier).loadLocalItems();
  }

  @override
  Widget build(BuildContext context) {
    final salesState = ref.watch(salesProvider);
    final itemState = ref.watch(itemProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    // Filter items based on search query
    final filteredItems =
        searchQuery.isEmpty
            ? itemState.localItems
            : itemState.localItems.where((item) {
              return item.name.toLowerCase().contains(searchQuery) ||
                  item.code.toLowerCase().contains(searchQuery);
            }).toList();

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add Products'),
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
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        actions: [
          if (salesState.hasItems)
            IconButton(
              icon: Badge(
                label: Text('${salesState.itemCount}'),
                child: const Icon(Icons.shopping_cart),
              ),
              onPressed: () => context.pop(),
            ),
          // Add refresh button
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadItemsFromProvider,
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
                    searchQuery.isNotEmpty
                        ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            ref.read(searchQueryProvider.notifier).state = '';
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
          if (searchQuery.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Text(
                    'Found ${filteredItems.length} items',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      _searchController.clear();
                      ref.read(searchQueryProvider.notifier).state = '';
                    },
                    child: const Text('Clear Search'),
                  ),
                ],
              ),
            ),

          // Items List
          Expanded(
            child:
                itemState.isLoading
                    ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 16),
                          Text('Loading products...'),
                        ],
                      ),
                    )
                    : itemState.error != null
                    ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: AppTheme.errorRed,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Error loading products',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            itemState.error!,
                            style: TextStyle(
                              fontSize: 14,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: _loadItemsFromProvider,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Retry'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryBlue,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    )
                    : filteredItems.isEmpty
                    ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            searchQuery.isNotEmpty
                                ? Icons.search_off
                                : Icons.inventory_2_outlined,
                            size: 64,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            searchQuery.isNotEmpty
                                ? 'No products found'
                                : itemState.localItems.isEmpty
                                ? 'No products available'
                                : 'Loading products...',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (searchQuery.isNotEmpty)
                            Text(
                              'Try searching with different keywords',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            )
                          else if (itemState.localItems.isEmpty)
                            Column(
                              children: [
                                Text(
                                  'No items downloaded yet',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppTheme.getSecondaryTextColor(
                                      context,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton.icon(
                                  onPressed: _loadItemsFromProvider,
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Refresh Items'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.primaryBlue,
                                    foregroundColor: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    )
                    : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: filteredItems.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = filteredItems[index];
                        return _ProductTile(item: item);
                      },
                    ),
          ),
        ],
      ),
      // Show cart summary at bottom when items are added
      bottomNavigationBar:
          salesState.hasItems
              ? Container(
                padding: const EdgeInsets.all(16),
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
                              'Rs.${salesState.totalAmount.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.check),
                        label: const Text('Done'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.successGreen,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              : null,
    );
  }
}

class _ProductTile extends ConsumerStatefulWidget {
  final Item item;

  const _ProductTile({required this.item});

  @override
  ConsumerState<_ProductTile> createState() => _ProductTileState();
}

class _ProductTileState extends ConsumerState<_ProductTile> {
  late TextEditingController _quantityController;
  late TextEditingController _returnController;
  late FocusNode qtyFocusNode;
  late FocusNode returnFocusNode;

  @override
  void initState() {
    super.initState();
    
    qtyFocusNode = FocusNode();
    returnFocusNode = FocusNode();
    
    // Initialize controllers immediately to prevent late initialization errors
    final cartItem = ref
        .read(salesProvider.notifier)
        .getCartItem(widget.item.indexNo);

    // Initialize controllers with cart item values if available
    final initialQty = cartItem?.quantity ?? 0;
    final initialReturn = cartItem?.returnQuantity ?? 0;
    
    _quantityController = TextEditingController(
      text: initialQty > 0 ? initialQty.toString() : '',
    );
    _returnController = TextEditingController(
      text: initialReturn > 0 ? initialReturn.toString() : '',
    );
    
    // Listen to controller changes and update providers
    _quantityController.addListener(_onQuantityChanged);
    _returnController.addListener(_onReturnChanged);
    
    // Initialize providers after controllers are ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Set initial provider values
      ref.read(quantityProvider(widget.item.indexNo).notifier).state = initialQty;
      ref.read(returnQuantityProvider(widget.item.indexNo).notifier).state = initialReturn;
      
      // Initialize return type from existing cart item if available
      if (cartItem?.returnReason != null) {
        final existingReturnType = ReturnTypeModel.getByDisplayName(
          cartItem!.returnReason!,
        );
        if (existingReturnType != null) {
          ref.read(selectedReturnTypeProvider(widget.item.indexNo).notifier).state = existingReturnType;
        }
      }
    });
  }

  void _onQuantityChanged() {
    final quantity = int.tryParse(_quantityController.text) ?? 0;
    ref.read(quantityProvider(widget.item.indexNo).notifier).state = quantity;
    
    // Clear return quantity if sale quantity is 0
    if (quantity == 0) {
      _returnController.clear();
      ref.read(returnQuantityProvider(widget.item.indexNo).notifier).state = 0;
    }
  }
  
  void _onReturnChanged() {
    final returnQty = int.tryParse(_returnController.text) ?? 0;
    ref.read(returnQuantityProvider(widget.item.indexNo).notifier).state = returnQty;
  }

  void _showReturnTypeMenu() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: AppTheme.getCardColor(context),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.getSecondaryTextColor(context),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Title
              Row(
                children: [
                  Icon(
                    Icons.assignment_return,
                    color: AppTheme.primaryBlue,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select Return Type',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                        Text(
                          'Choose the reason for return:',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Return types list
              ...ReturnTypeModel.defaultTypes.map(
                (type) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color:
                        ref.watch(selectedReturnTypeProvider(widget.item.indexNo)).code == type.code
                            ? AppTheme.primaryBlue.withValues(alpha: 0.1)
                            : AppTheme.getSurfaceColor(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color:
                          ref.watch(selectedReturnTypeProvider(widget.item.indexNo)).code == type.code
                              ? AppTheme.primaryBlue
                              : AppTheme.getBorderColor(context),
                      width: ref.watch(selectedReturnTypeProvider(widget.item.indexNo)).code == type.code ? 2 : 1,
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Radio<ReturnTypeModel>(
                      value: type,
                      groupValue: ref.watch(selectedReturnTypeProvider(widget.item.indexNo)),
                      onChanged: (ReturnTypeModel? value) {
                        if (value != null) {
                          ref.read(selectedReturnTypeProvider(widget.item.indexNo).notifier).state = value;
                          Navigator.pop(context);
                        }
                      },
                      activeColor: AppTheme.primaryBlue,
                    ),
                    title: Text(
                      type.displayName,
                      style: TextStyle(
                        color: AppTheme.getPrimaryTextColor(context),
                        fontWeight:
                            ref.watch(selectedReturnTypeProvider(widget.item.indexNo)).code == type.code
                                ? FontWeight.w600
                                : FontWeight.normal,
                      ),
                    ),
                    subtitle: Text(
                      type.description,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                    onTap: () {
                      ref.read(selectedReturnTypeProvider(widget.item.indexNo).notifier).state = type;
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        // Optionally trigger update if item is already in cart
                        if (isInCart && currentReturn > 0) {
                          final selectedReturnType = ref.read(selectedReturnTypeProvider(widget.item.indexNo));
                          ref
                              .read(salesProvider.notifier)
                              .updateItemReturnQuantity(
                                widget.item.indexNo,
                                currentReturn,
                                returnReason: selectedReturnType.displayName,
                              );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Select ${ref.watch(selectedReturnTypeProvider(widget.item.indexNo)).displayName}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // Updated getters to use Riverpod providers
  int get currentQuantity => ref.watch(quantityProvider(widget.item.indexNo));
  int get currentReturn => ref.watch(returnQuantityProvider(widget.item.indexNo));

  bool get hasValidInput {
    // Don't allow return-only items
    if (currentQuantity == 0 && currentReturn > 0) return false;
    
    // Validate return doesn't exceed sale quantity
    if (currentReturn > currentQuantity) return false;
    
    // Block if quantity exceeds available stock
    if (currentQuantity > widget.item.availableQty) return false;
    
    // Must have sale quantity to be valid
    return currentQuantity > 0 && currentQuantity <= widget.item.availableQty;
  }  bool get isInCart =>
      ref.read(salesProvider.notifier).isItemInCart(widget.item.indexNo);

  @override
  void dispose() {
    _quantityController.removeListener(_onQuantityChanged);
    _returnController.removeListener(_onReturnChanged);
    _quantityController.dispose();
    _returnController.dispose();
    qtyFocusNode.dispose();
    returnFocusNode.dispose();
    super.dispose();
  }

  void _addToCart() async {
    final quantity = currentQuantity;
    final returnQty = currentReturn;

    if (quantity == 0 && returnQty == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Enter quantity or return value'),
          backgroundColor: AppTheme.errorRed,
        ),
      );
      return;
    }

    // NEW: Validate return quantity doesn't exceed sale quantity
    if (returnQty > quantity) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Return quantity (${returnQty}) cannot exceed sale quantity (${quantity})',
          ),
          backgroundColor: AppTheme.errorRed,
        ),
      );
      return;
    }

    // NEW: Don't allow return-only items (returns without sales)
    if (quantity == 0 && returnQty > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Cannot add returns without sale quantity. Please add sale quantity first.',
          ),
          backgroundColor: AppTheme.errorRed,
        ),
      );
      return;
    }

    try {
      // Add/update item in cart
      if (isInCart) {
        await ref
            .read(salesProvider.notifier)
            .updateItemQuantity(widget.item.indexNo, quantity);

        // Update return quantity with validation
        final selectedReturnType = ref.read(selectedReturnTypeProvider(widget.item.indexNo));
        final success = ref
            .read(salesProvider.notifier)
            .updateItemReturnQuantity(
              widget.item.indexNo,
              returnQty,
              returnReason:
                  returnQty > 0 ? selectedReturnType.displayName : null,
            );

        if (!success) {
          // Show error from sales provider
          final error = ref.read(salesProvider).error;
          if (error != null && mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error),
                backgroundColor: AppTheme.errorRed,
              ),
            );
            ref.read(salesProvider.notifier).clearError();
          }
          return;
        }
      } else {
        await ref.read(salesProvider.notifier).addItemToCart(widget.item);
        await ref
            .read(salesProvider.notifier)
            .updateItemQuantity(widget.item.indexNo, quantity);

        if (returnQty > 0) {
          final selectedReturnType = ref.read(selectedReturnTypeProvider(widget.item.indexNo));
          final success = ref
              .read(salesProvider.notifier)
              .updateItemReturnQuantity(
                widget.item.indexNo,
                returnQty,
                returnReason: selectedReturnType.displayName,
              );

          if (!success) {
            final error = ref.read(salesProvider).error;
            if (error != null && mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(error),
                  backgroundColor: AppTheme.errorRed,
                ),
              );
              ref.read(salesProvider.notifier).clearError();
            }
            return;
          }
        }
      }

      // Show success message
      if (!mounted) return;
      final selectedReturnType = ref.read(selectedReturnTypeProvider(widget.item.indexNo));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            returnQty > 0
                ? 'Added with $returnQty returns (${selectedReturnType.displayName})'
                : 'Added to cart successfully',
          ),
          backgroundColor: AppTheme.successGreen,
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: AppTheme.errorRed,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final salesState = ref.watch(salesProvider);
    final cartItem =
        salesState.cartItems
            .where((item) => item.item.indexNo == widget.item.indexNo)
            .firstOrNull;

    // Update selected return type if cart item changes
    if (cartItem?.returnReason != null) {
      final cartReturnType = ReturnTypeModel.getByDisplayName(
        cartItem!.returnReason!,
      );
      final currentReturnType = ref.watch(selectedReturnTypeProvider(widget.item.indexNo));
      if (cartReturnType != null &&
          cartReturnType.code != currentReturnType.code) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(selectedReturnTypeProvider(widget.item.indexNo).notifier).state = cartReturnType;
        });
      }
    }

    return Container(
      decoration: AppTheme.getBusinessCardDecoration(context),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.item.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    Text(
                      'Code: ${widget.item.code}',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.getTertiaryTextColor(context),
                      ),
                    ),
                    Text(
                      'Price: Rs.${widget.item.maxPrice.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    // Updated to show availableQty instead of qty
                    Row(
                      children: [
                        Text(
                          'Available: ${widget.item.availableQty}',
                          style: TextStyle(
                            fontSize: 12,
                            color:
                                widget.item.availableQty > 0
                                    ? AppTheme.getSecondaryTextColor(context)
                                    : AppTheme.errorRed,
                            fontWeight:
                                widget.item.availableQty > 0
                                    ? FontWeight.normal
                                    : FontWeight.w600,
                          ),
                        ),
                        // Show original qty for reference if different
                        if (widget.item.availableQty != widget.item.qty) ...[
                          Text(
                            ' (Original: ${widget.item.qty})',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppTheme.getTertiaryTextColor(context),
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ],
                    ),
                    // Show out of stock warning
                    if (widget.item.availableQty <= 0) ...[
                      const SizedBox(height: 2),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.errorRed.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: AppTheme.errorRed,
                            width: 1,
                          ),
                        ),
                        child: Text(
                          'OUT OF STOCK',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.errorRed,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (cartItem != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.successGreen.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.successGreen, width: 1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.shopping_cart,
                        size: 16,
                        color: AppTheme.successGreen,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'In Cart',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.successGreen,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),

          // Text fields and Add button row
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _quantityController,
                  keyboardType: TextInputType.number,
                  focusNode: qtyFocusNode,
                  // Disable if out of stock
                  enabled: widget.item.availableQty > 0,
                  onEditingComplete: () {
                    FocusScope.of(context).requestFocus(returnFocusNode);
                  },
                  decoration: InputDecoration(
                    labelText: 'Sale Qty',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    // Updated error message to use availableQty
                    errorText:
                        currentQuantity > widget.item.availableQty
                            ? 'Max: ${widget.item.availableQty}'
                            : null,
                    // Visual indicator for out of stock
                    filled: widget.item.availableQty <= 0,
                    fillColor:
                        widget.item.availableQty <= 0
                            ? AppTheme.errorRed.withValues(alpha: 0.05)
                            : null,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _returnController,
                  keyboardType: TextInputType.number,
                  focusNode: returnFocusNode,
                  // Disable return field when no sale quantity entered
                  enabled: currentQuantity > 0,
                  onEditingComplete: () {
                    FocusScope.of(context).unfocus();
                  },
                  decoration: InputDecoration(
                    labelText: 'Ret Qty',
                    hintText: currentQuantity == 0 ? 'Enter sale qty first' : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    // Visual indicator when disabled
                    filled: currentQuantity == 0,
                    fillColor: currentQuantity == 0
                        ? AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.1)
                        : null,
                    // Show error if return exceeds sale quantity
                    errorText: currentReturn > currentQuantity && currentQuantity > 0
                        ? 'Max: ${currentQuantity}'
                        : null,
                  ),
                ),
              ),
              const SizedBox(width: 8),

              // Combined Add button with dropdown for return types
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Main add button
                    ElevatedButton(
                      onPressed:
                          hasValidInput
                              ? () {
                                FocusScope.of(context).unfocus();
                                _addToCart();
                              }
                              : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            isInCart
                                ? AppTheme.primaryBlue
                                : AppTheme.successGreen,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: currentReturn > 0 ? 12 : 16,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              currentReturn > 0
                                  ? const BorderRadius.only(
                                    topLeft: Radius.circular(8),
                                    bottomLeft: Radius.circular(8),
                                  )
                                  : BorderRadius.circular(8),
                        ),
                      ),
                      child: Icon(
                        isInCart ? Icons.edit : Icons.add_shopping_cart,
                        size: 18,
                      ),
                    ),

                    // Return type dropdown button (only show if return quantity > 0)
                    if (currentReturn > 0)
                      ElevatedButton(
                        onPressed: () {
                          FocusScope.of(context).unfocus();
                          _showReturnTypeMenu();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentOrange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 12,
                          ),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(8),
                              bottomRight: Radius.circular(8),
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.settings, size: 14),
                            SizedBox(width: 2),
                            Icon(Icons.arrow_drop_down, size: 16),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),

          // Show selected return type when return quantity > 0
          if (currentReturn > 0) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.warningAmber.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppTheme.warningAmber, width: 1),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.assignment_return,
                    size: 14,
                    color: AppTheme.warningAmber,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Return Type: ${ref.watch(selectedReturnTypeProvider(widget.item.indexNo)).displayName}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.warningAmber,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: _showReturnTypeMenu,
                    child: Icon(
                      Icons.edit,
                      size: 12,
                      color: AppTheme.warningAmber,
                    ),
                  ),
                ],
              ),
            ),
          ],

          // Validation messages
          if (currentQuantity > widget.item.availableQty) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.errorRed.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppTheme.errorRed),
              ),
              child: Row(
                children: [
                  Icon(Icons.error, size: 16, color: AppTheme.errorRed),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Exceeds available stock (${widget.item.availableQty}). Please reduce quantity.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.errorRed,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
