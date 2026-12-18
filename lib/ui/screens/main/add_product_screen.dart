import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/models/item.dart';
import 'package:mobile_sales_app/business_logic/models/return_type.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_drawer.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

enum _ItemSortOption { none, priceLowToHigh, priceHighToLow, nameAsc }

final quantityProvider = StateProvider.family<int, int>(
  (ref, itemIndexNo) => 0,
);
final returnQuantityProvider = StateProvider.family<int, int>(
  (ref, itemIndexNo) => 0,
);
final selectedReturnTypeProvider = StateProvider.family<ReturnTypeModel, int>(
  (ref, itemIndexNo) => ReturnTypeModel.defaultReturnType,
);

class AddProductsScreen extends ConsumerStatefulWidget {
  final String customerName;
  final String customerId;
  final bool isEmbeddedInShell;

  const AddProductsScreen({
    super.key,
    required this.customerName,
    required this.customerId,
    this.isEmbeddedInShell = false,
  });

  @override
  ConsumerState<AddProductsScreen> createState() => _AddProductsScreenState();
}

class _AddProductsScreenState extends ConsumerState<AddProductsScreen> {
  final TextEditingController _searchController = TextEditingController();
  late String _selectedCustomerId;
  late String _selectedCustomerName;
  _ItemSortOption _sortOption = _ItemSortOption.none;

  @override
  void initState() {
    super.initState();
    _selectedCustomerId = widget.customerId;
    _selectedCustomerName = widget.customerName;
    _searchController.addListener(_onSearchChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final itemState = ref.read(itemProvider);
      if (itemState.localItems.isEmpty && !itemState.isLoading) {
        ref.read(itemProvider.notifier).loadLocalItems();
      }
      if (_selectedCustomerId.isNotEmpty) {
        ref
            .read(salesProvider.notifier)
            .initializeForCustomer(_selectedCustomerId);
      } else {
        _pickCustomer();
      }
    });
  }

  Future<void> _openCart() async {
    FocusScope.of(context).unfocus();
    String customerId = _selectedCustomerId;
    String customerName = _selectedCustomerName;

    if (customerId.isEmpty) {
      final picked = await _pickCustomer();
      if (!mounted || picked == null) return;
      customerId = picked.code;
      customerName = picked.name;
    }

    if (!mounted) return;
    context.push(RouteNames.cartWithParams(customerId, customerName));
  }

  Future<CustomerData?> _pickCustomer() async {
    FocusScope.of(context).unfocus();
    ref.read(masterDataProvider.notifier).loadLocalCustomersWithVisitInfo();

    final selected = await showModalBottomSheet<CustomerData>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) =>
          _CustomerPickerSheet(selectedCustomerId: _selectedCustomerId),
    );

    if (selected != null && mounted) {
      setState(() {
        _selectedCustomerId = selected.code;
        _selectedCustomerName = selected.name;
      });
    }
    return selected;
  }

  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim();
    ref.read(searchQueryProvider.notifier).state = query.toLowerCase();
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      ref
          .read(itemProvider.notifier)
          .loadLocalItems(searchQuery: query.isEmpty ? null : query);
    });
  }

  void _loadItemsFromProvider() {
    final query = _searchController.text.trim();
    ref
        .read(itemProvider.notifier)
        .loadLocalItems(searchQuery: query.isEmpty ? null : query);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(salesProvider.select((s) => s.sessionVersion), (
      prev,
      next,
    ) {
      if (prev != null && next != prev && mounted) {
        setState(() {
          _selectedCustomerId = widget.customerId;
          _selectedCustomerName = widget.customerName;
        });
        _searchController.clear();
        ref.read(searchQueryProvider.notifier).state = '';
      }
    });

    final salesState = ref.watch(salesProvider);
    final itemState = ref.watch(itemProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    final primary = AppTheme.getPrimaryColor(context);
    final primaryAction = AppTheme.getPrimaryActionColor(context);
    final accent = AppTheme.getAccentColor(context);

    final rawItems = itemState.localItems;
    final filteredItems = _sortOption == _ItemSortOption.none
        ? rawItems
        : (List<Item>.from(rawItems)..sort((a, b) {
            switch (_sortOption) {
              case _ItemSortOption.priceLowToHigh:
                return a.maxPrice.compareTo(b.maxPrice);
              case _ItemSortOption.priceHighToLow:
                return b.maxPrice.compareTo(a.maxPrice);
              case _ItemSortOption.nameAsc:
                return a.name.toLowerCase().compareTo(b.name.toLowerCase());
              case _ItemSortOption.none:
                return 0;
            }
          }));

    return Scaffold(
      appBar: AppBar(
        titleSpacing: widget.isEmbeddedInShell ? 4 : 8,
        leading: widget.isEmbeddedInShell
            ? null
            : IconButton(
                icon: const Icon(Icons.close_rounded),
                onPressed: () => context.pop(),
              ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.isEmbeddedInShell ? 'Sales Order' : 'Add Products'),
            if (_selectedCustomerName.isNotEmpty)
              Text(
                _selectedCustomerName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.getSecondaryTextColor(context),
                ),
              ),
          ],
        ),
        actions: [
          if (salesState.hasItems)
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: IconButton(
                tooltip: 'View Cart',
                onPressed: _openCart,
                icon: Badge(
                  backgroundColor: accent,
                  label: Text(
                    '${salesState.itemCount}',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  child: const Icon(Icons.shopping_bag_outlined),
                ),
              ),
            ),
          PopupMenuButton<_ItemSortOption>(
            tooltip: 'Sort items',
            initialValue: _sortOption,
            icon: Icon(
              Icons.sort_rounded,
              color: _sortOption != _ItemSortOption.none
                  ? primary
                  : AppTheme.getSecondaryTextColor(context),
            ),
            onSelected: (option) {
              setState(() => _sortOption = option);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: _ItemSortOption.none,
                child: Text('Default'),
              ),
              PopupMenuItem(
                value: _ItemSortOption.priceLowToHigh,
                child: Text('Price: Low to High'),
              ),
              PopupMenuItem(
                value: _ItemSortOption.priceHighToLow,
                child: Text('Price: High to Low'),
              ),
              PopupMenuItem(
                value: _ItemSortOption.nameAsc,
                child: Text('Name: A - Z'),
              ),
            ],
          ),
          IconButton(
            tooltip: 'Refresh items',
            icon: Icon(
              Icons.refresh_rounded,
              color: AppTheme.getSecondaryTextColor(context),
            ),
            onPressed: _loadItemsFromProvider,
          ),
          const SizedBox(width: 4),
        ],
      ),
      drawer: widget.isEmbeddedInShell
          ? const AppDrawer(currentRoute: RouteNames.customer)
          : null,
      body: Column(
        children: [
          // Top control surface: Customer selector + soft search field
          Container(
            color: AppTheme.getCardColor(context),
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            child: Column(
              children: [
                Material(
                  color: AppTheme.getSurfaceColor(context),
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  child: InkWell(
                    onTap: _pickCustomer,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: AppTheme.getTonalIconDecoration(
                              context,
                              _selectedCustomerId.isEmpty ? accent : primary,
                              radius: AppTheme.radiusSm,
                            ),
                            child: Icon(
                              _selectedCustomerId.isEmpty
                                  ? Icons.person_add_alt_1_rounded
                                  : Icons.storefront_rounded,
                              size: 18,
                              color: _selectedCustomerId.isEmpty
                                  ? accent
                                  : primary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _selectedCustomerId.isEmpty
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Select Customer',
                                        style: TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                          color: accent,
                                        ),
                                      ),
                                      Text(
                                        'Optional until checkout',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: AppTheme.getSecondaryTextColor(
                                            context,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _selectedCustomerName,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppTheme.getPrimaryTextColor(
                                            context,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        _selectedCustomerId,
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: AppTheme.getSecondaryTextColor(
                                            context,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                          Text(
                            _selectedCustomerId.isEmpty ? 'Choose' : 'Change',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: primary,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 18,
                            color: primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _searchController,
                  style: TextStyle(
                    fontSize: 14.5,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search products by name or code',
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      size: 20,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                    suffixIcon: searchQuery.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.close_rounded,
                              size: 18,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                            onPressed: () {
                              _searchController.clear();
                              ref.read(searchQueryProvider.notifier).state = '';
                            },
                          )
                        : null,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          if (searchQuery.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 12, 2),
              child: Row(
                children: [
                  Text(
                    '${filteredItems.length} ${filteredItems.length == 1 ? 'result' : 'results'}',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      _searchController.clear();
                      ref.read(searchQueryProvider.notifier).state = '';
                    },
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                    ),
                    child: const Text('Clear'),
                  ),
                ],
              ),
            ),

          if (itemState.categories.isNotEmpty)
            Container(
              height: 46,
              padding: const EdgeInsets.only(bottom: 6),
              decoration: BoxDecoration(
                color: AppTheme.getCardColor(context),
                border: Border(
                  bottom: BorderSide(color: AppTheme.getBorderColor(context)),
                ),
              ),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: itemState.categories.length + 1,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final isAll = index == 0;
                  final category = isAll
                      ? null
                      : itemState.categories[index - 1];
                  final selected = isAll
                      ? itemState.selectedCategoryId == null
                      : itemState.selectedCategoryId == category!.id;
                  return ChoiceChip(
                    label: Text(
                      isAll ? 'All' : category!.description,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: selected
                            ? Colors.white
                            : AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    selected: selected,
                    selectedColor: primary,
                    backgroundColor: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest
                        .withValues(alpha: 0.45),
                    side: BorderSide.none,
                    visualDensity: VisualDensity.compact,
                    onSelected: (_) {
                      final q = _searchController.text.trim();
                      ref
                          .read(itemProvider.notifier)
                          .loadLocalItems(
                            searchQuery: q.isEmpty ? null : q,
                            mainCategoryId: isAll ? null : category!.id,
                            clearCategory: isAll,
                          );
                    },
                  );
                },
              ),
            ),

          Expanded(
            child: itemState.isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 28,
                          height: 28,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: primary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Loading catalog...',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                  )
                : itemState.error != null
                ? _buildMessageState(
                    context,
                    icon: Icons.error_outline_rounded,
                    iconColor: AppTheme.getErrorColor(context),
                    title: 'Unable to load products',
                    subtitle: itemState.error!,
                    actionLabel: 'Retry',
                    onAction: _loadItemsFromProvider,
                  )
                : filteredItems.isEmpty
                ? _buildMessageState(
                    context,
                    icon: searchQuery.isNotEmpty
                        ? Icons.search_off_rounded
                        : Icons.inventory_2_outlined,
                    iconColor: AppTheme.getSecondaryTextColor(context),
                    title: searchQuery.isNotEmpty
                        ? 'No matching products'
                        : 'No products available',
                    subtitle: searchQuery.isNotEmpty
                        ? 'Try a different product name or item code.'
                        : 'Refresh to load your local product catalog.',
                    actionLabel: searchQuery.isEmpty ? 'Refresh Items' : null,
                    onAction: searchQuery.isEmpty
                        ? _loadItemsFromProvider
                        : null,
                  )
                : NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      if (notification is ScrollUpdateNotification &&
                          notification.metrics.pixels >=
                              notification.metrics.maxScrollExtent - 600 &&
                          itemState.hasMoreItems &&
                          !itemState.isLoadingMore) {
                        final query = _searchController.text.trim();
                        ref
                            .read(itemProvider.notifier)
                            .loadMoreItems(
                              searchQuery: query.isEmpty ? null : query,
                            );
                      }
                      return false;
                    },
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
                      itemCount:
                          filteredItems.length +
                          (itemState.hasMoreItems ? 1 : 0),
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        if (index == filteredItems.length) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                ),
                              ),
                            ),
                          );
                        }
                        final item = filteredItems[index];
                        return _ProductTile(
                          key: ValueKey(
                            '${item.indexNo}_${salesState.sessionVersion}',
                          ),
                          item: item,
                          itemNumber: index + 1,
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
      bottomNavigationBar: salesState.hasItems
          ? Container(
              decoration: BoxDecoration(
                color: AppTheme.getCardColor(context),
                border: Border(
                  top: BorderSide(color: AppTheme.getBorderColor(context)),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${salesState.itemCount} ${salesState.itemCount == 1 ? 'item' : 'items'} selected',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Rs.${salesState.totalAmount.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.4,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: _openCart,
                        icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                        iconAlignment: IconAlignment.end,
                        label: const Text('View Cart'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryAction,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          : null,
    );
  }

  Widget _buildMessageState(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 32, color: iconColor),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                color: AppTheme.getSecondaryTextColor(context),
                height: 1.4,
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: onAction,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text(actionLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CustomerPickerSheet extends ConsumerStatefulWidget {
  final String selectedCustomerId;

  const _CustomerPickerSheet({required this.selectedCustomerId});

  @override
  ConsumerState<_CustomerPickerSheet> createState() =>
      _CustomerPickerSheetState();
}

class _CustomerPickerSheetState extends ConsumerState<_CustomerPickerSheet> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final masterState = ref.watch(masterDataProvider);
    final customers = masterState.localCustomersWithVisitInfo;
    final primary = AppTheme.getPrimaryColor(context);
    final primaryAction = AppTheme.getPrimaryActionColor(context);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusSheet),
        ),
      ),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        minChildSize: 0.45,
        maxChildSize: 0.94,
        builder: (_, scrollController) {
          return Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.getBorderColor(context),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 10, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Select Customer',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close_rounded,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search by name, code, or phone',
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                              ref
                                  .read(masterDataProvider.notifier)
                                  .searchCustomersWithVisitInfo('');
                            },
                          )
                        : null,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),
                  onChanged: (q) {
                    setState(() {});
                    ref
                        .read(masterDataProvider.notifier)
                        .searchCustomersWithVisitInfo(q);
                  },
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: masterState.isLoading && customers.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : customers.isEmpty
                    ? Center(
                        child: Text(
                          'No customers found',
                          style: TextStyle(
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      )
                    : Material(
                        type: MaterialType.transparency,
                        child: NotificationListener<ScrollNotification>(
                          onNotification: (notification) {
                            if (notification is ScrollUpdateNotification &&
                                notification.metrics.pixels >=
                                    notification.metrics.maxScrollExtent -
                                        600 &&
                                masterState.hasMoreCustomers &&
                                !masterState.isLoadingMore) {
                              final q = _searchController.text.trim();
                              ref
                                  .read(masterDataProvider.notifier)
                                  .loadMoreCustomersWithVisitInfo(
                                    searchQuery: q.isEmpty ? null : q,
                                  );
                            }
                            return false;
                          },
                          child: ListView.builder(
                            controller: scrollController,
                            cacheExtent: 600,
                            itemExtent: 68,
                            padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
                            itemCount:
                                customers.length +
                                (masterState.hasMoreCustomers ? 1 : 0),
                            itemBuilder: (_, index) {
                              if (index == customers.length) {
                                return const Center(
                                  child: SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.2,
                                    ),
                                  ),
                                );
                              }
                              final c = customers[index].customer;
                              final isCurrent =
                                  c.code == widget.selectedCustomerId;
                              return ListTile(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppTheme.radiusMd,
                                  ),
                                ),
                                selected: isCurrent,
                                selectedTileColor: primary.withValues(
                                  alpha: 0.08,
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                leading: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: isCurrent
                                      ? BoxDecoration(
                                          color: primaryAction,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        )
                                      : AppTheme.getTonalIconDecoration(
                                          context,
                                          primary,
                                        ),
                                  child: Center(
                                    child: Text(
                                      '${index + 1}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: isCurrent
                                            ? Colors.white
                                            : primary,
                                      ),
                                    ),
                                  ),
                                ),
                                title: Text(
                                  c.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.getPrimaryTextColor(
                                      context,
                                    ),
                                  ),
                                ),
                                subtitle: Text(
                                  [
                                    c.code,
                                    if (c.telephone != null &&
                                        c.telephone!.isNotEmpty)
                                      c.telephone!,
                                  ].join(' · '),
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: AppTheme.getSecondaryTextColor(
                                      context,
                                    ),
                                  ),
                                ),
                                trailing: isCurrent
                                    ? Icon(
                                        Icons.check_circle_rounded,
                                        color: primary,
                                        size: 20,
                                      )
                                    : null,
                                onTap: () => Navigator.of(context).pop(c),
                              );
                            },
                          ),
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ProductTile extends ConsumerStatefulWidget {
  final Item item;
  final int itemNumber;

  const _ProductTile({super.key, required this.item, required this.itemNumber});

  @override
  ConsumerState<_ProductTile> createState() => _ProductTileState();
}

class _ProductTileState extends ConsumerState<_ProductTile> {
  late TextEditingController _quantityController;
  late TextEditingController _returnController;
  late FocusNode qtyFocusNode;
  late FocusNode returnFocusNode;
  bool _suppressSync = false;
  double? _pendingPrice;

  @override
  void initState() {
    super.initState();
    qtyFocusNode = FocusNode();
    returnFocusNode = FocusNode();

    final cartItem = ref
        .read(salesProvider.notifier)
        .getCartItem(widget.item.indexNo);

    final initialQty = cartItem?.quantity ?? 0;
    final initialReturn = cartItem?.returnQuantity ?? 0;

    _quantityController = TextEditingController(
      text: initialQty > 0 ? initialQty.toString() : '',
    );
    _returnController = TextEditingController(
      text: initialReturn > 0 ? initialReturn.toString() : '',
    );

    _quantityController.addListener(_onQuantityChanged);
    _returnController.addListener(_onReturnChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(quantityProvider(widget.item.indexNo).notifier).state =
          initialQty;
      ref.read(returnQuantityProvider(widget.item.indexNo).notifier).state =
          initialReturn;

      if (cartItem?.returnReason != null) {
        final existingReturnType = ReturnTypeModel.getByDisplayName(
          cartItem!.returnReason!,
        );
        if (existingReturnType != null) {
          ref
                  .read(
                    selectedReturnTypeProvider(widget.item.indexNo).notifier,
                  )
                  .state =
              existingReturnType;
        }
      }
    });
  }

  void _onQuantityChanged() {
    if (!mounted) return;
    final quantity = int.tryParse(_quantityController.text) ?? 0;
    ref.read(quantityProvider(widget.item.indexNo).notifier).state = quantity;

    if (quantity == 0) {
      _returnController.clear();
      ref.read(returnQuantityProvider(widget.item.indexNo).notifier).state = 0;
    }

    if (!_suppressSync) {
      ref
          .read(salesProvider.notifier)
          .setItemQuantityLive(
            widget.item,
            quantity,
            customPrice: _pendingPrice,
          );
    }
  }

  void _stepQuantity(int delta) {
    final current = int.tryParse(_quantityController.text) ?? 0;
    final next = (current + delta).clamp(0, 999999);
    if (next == current) return;
    _suppressSync = true;
    _quantityController.text = next > 0 ? next.toString() : '';
    _quantityController.selection = TextSelection.collapsed(
      offset: _quantityController.text.length,
    );
    _suppressSync = false;
    ref.read(quantityProvider(widget.item.indexNo).notifier).state = next;
    if (next == 0) {
      _returnController.clear();
      ref.read(returnQuantityProvider(widget.item.indexNo).notifier).state = 0;
    }
    ref
        .read(salesProvider.notifier)
        .setItemQuantityLive(widget.item, next, customPrice: _pendingPrice);
  }

  Future<void> _showPriceEditDialog(double currentPrice) async {
    final controller = TextEditingController(
      text: currentPrice.toStringAsFixed(2),
    );
    String? errorText;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Modify Unit Price',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.item.name,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Permitted: Rs.${widget.item.minPrice.toStringAsFixed(2)} – Rs.${widget.item.maxPrice.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.getTertiaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: controller,
                      autofocus: true,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d{0,2}'),
                        ),
                      ],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                      decoration: InputDecoration(
                        labelText: 'Unit Price',
                        prefixText: 'Rs. ',
                        errorText: errorText,
                      ),
                      onChanged: (_) {
                        if (errorText != null) {
                          setDialogState(() => errorText = null);
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            controller.text = widget.item.maxPrice
                                .toStringAsFixed(2);
                            setDialogState(() => errorText = null);
                          },
                          child: const Text('Reset'),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          style: TextButton.styleFrom(
                            foregroundColor: AppTheme.getSecondaryTextColor(
                              context,
                            ),
                          ),
                          child: const Text('Cancel'),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () async {
                            final parsed = double.tryParse(
                              controller.text.trim(),
                            );
                            if (parsed == null) {
                              setDialogState(
                                () => errorText = 'Enter a valid price',
                              );
                              return;
                            }
                            final validationError =
                                SalesNotifier.validateItemPrice(
                                  widget.item,
                                  parsed,
                                );
                            if (validationError != null) {
                              setDialogState(() => errorText = validationError);
                              return;
                            }

                            final rounded = (parsed * 100).round() / 100;
                            final inCart = ref
                                .read(salesProvider.notifier)
                                .isItemInCart(widget.item.indexNo);

                            if (inCart) {
                              await ref
                                  .read(salesProvider.notifier)
                                  .updateItemPrice(
                                    widget.item.indexNo,
                                    rounded,
                                  );
                            }
                            if (mounted) {
                              setState(() => _pendingPrice = rounded);
                            }
                            if (dialogContext.mounted) {
                              Navigator.of(dialogContext).pop();
                            }
                          },
                          child: const Text('Apply'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _onReturnChanged() {
    if (!mounted) return;
    final returnQty = int.tryParse(_returnController.text) ?? 0;
    ref.read(returnQuantityProvider(widget.item.indexNo).notifier).state =
        returnQty;
    final saleQty = int.tryParse(_quantityController.text) ?? 0;
    if (saleQty > 0 && returnQty <= saleQty) {
      final selectedReturnType = ref.read(
        selectedReturnTypeProvider(widget.item.indexNo),
      );
      ref
          .read(salesProvider.notifier)
          .updateItemReturnQuantity(
            widget.item.indexNo,
            returnQty,
            returnReason: returnQty > 0 ? selectedReturnType.displayName : null,
          );
    }
  }

  int get currentQuantity => ref.watch(quantityProvider(widget.item.indexNo));
  int get currentReturn =>
      ref.watch(returnQuantityProvider(widget.item.indexNo));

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

  @override
  Widget build(BuildContext context) {
    final salesState = ref.watch(salesProvider);
    final cartItem = salesState.cartItems
        .where((item) => item.item.indexNo == widget.item.indexNo)
        .firstOrNull;

    if (cartItem?.returnReason != null) {
      final cartReturnType = ReturnTypeModel.getByDisplayName(
        cartItem!.returnReason!,
      );
      final currentReturnType = ref.watch(
        selectedReturnTypeProvider(widget.item.indexNo),
      );
      if (cartReturnType != null &&
          cartReturnType.code != currentReturnType.code) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref
                  .read(
                    selectedReturnTypeProvider(widget.item.indexNo).notifier,
                  )
                  .state =
              cartReturnType;
        });
      }
    }

    final primary = AppTheme.getPrimaryColor(context);
    final warning = AppTheme.getWarningColor(context);
    final error = AppTheme.getErrorColor(context);

    final activePrice =
        cartItem?.sellPrice ?? _pendingPrice ?? widget.item.maxPrice;
    final isPriceModified = (activePrice - widget.item.maxPrice).abs() > 0.009;
    // Stock is validated against backend API at checkout, so allow 0-stock ordering locally.
    const isOutOfStock = false;
    final inCart = cartItem != null;
    const exceedsStock = false;
    final priceColor = isPriceModified ? warning : primary;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.all(14),
      decoration: AppTheme.getCardDecoration(
        context,
        isSelected: inCart,
        isError: exceedsStock,
      ),
      child: Opacity(
        opacity: isOutOfStock ? 0.62 : 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(right: 8, top: 1),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '${widget.itemNumber}',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: primary,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              widget.item.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14.5,
                                height: 1.3,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      // Stock count hidden; validated via backend stock check API on checkout.
                      Text(
                        widget.item.code,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Material(
                  color: priceColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                  child: InkWell(
                    onTap: isOutOfStock
                        ? null
                        : () => _showPriceEditDialog(activePrice),
                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Rs.${activePrice.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: priceColor,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.edit_outlined,
                            size: 13,
                            color: priceColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.getSurfaceColor(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: exceedsStock
                          ? error
                          : AppTheme.getBorderColor(context),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _StepperAction(
                        icon: Icons.remove_rounded,
                        enabled: !isOutOfStock && currentQuantity > 0,
                        onTap: () => _stepQuantity(-1),
                      ),
                      SizedBox(
                        width: 72,
                        child: TextField(
                          controller: _quantityController,
                          focusNode: qtyFocusNode,
                          enabled: !isOutOfStock,
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(6),
                          ],
                          onEditingComplete: () =>
                              FocusScope.of(context).unfocus(),
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                          decoration: const InputDecoration(
                            hintText: '0',
                            filled: false,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(vertical: 8),
                          ),
                        ),
                      ),
                      _StepperAction(
                        icon: Icons.add_rounded,
                        enabled: currentQuantity < 999999,
                        isPrimary: true,
                        onTap: () => _stepQuantity(1),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (currentQuantity > 0)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Line total',
                        style: TextStyle(
                          fontSize: 10.5,
                          color: AppTheme.getTertiaryTextColor(context),
                        ),
                      ),
                      Text(
                        'Rs.${(activePrice * currentQuantity).toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.2,
                          color: isPriceModified
                              ? warning
                              : AppTheme.getPrimaryTextColor(context),
                        ),
                      ),
                    ],
                  )
                else if (widget.item.minPrice > 0 &&
                    widget.item.minPrice < widget.item.maxPrice)
                  Text(
                    'Min Rs.${widget.item.minPrice.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: AppTheme.getTertiaryTextColor(context),
                    ),
                  ),
              ],
            ),

            if (exceedsStock) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.error_outline_rounded, size: 15, color: error),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Exceeds available stock (${widget.item.availableQty}). Reduce quantity.',
                      style: TextStyle(
                        fontSize: 12,
                        color: error,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StepperAction extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final bool isPrimary;
  final VoidCallback onTap;

  const _StepperAction({
    required this.icon,
    required this.enabled,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    final fg = !enabled
        ? AppTheme.getDisabledTextColor(context)
        : isPrimary
        ? AppTheme.getPrimaryColor(context)
        : AppTheme.getPrimaryTextColor(context);

    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(AppTheme.radiusSm),
      child: SizedBox(
        width: 38,
        height: 38,
        child: Icon(icon, size: 18, color: fg),
      ),
    );
  }
}
