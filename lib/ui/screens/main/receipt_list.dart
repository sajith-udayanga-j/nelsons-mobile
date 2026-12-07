import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/receipt_provider.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/ui/widgets/app_drawer.dart';
import 'package:mobile_sales_app/ui/widgets/custom_textfield.dart';

class ReceiptListScreen extends ConsumerStatefulWidget {
  const ReceiptListScreen({super.key});

  @override
  ConsumerState<ReceiptListScreen> createState() => _ReceiptListScreenState();
}

class _ReceiptListScreenState extends ConsumerState<ReceiptListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadInitialData();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadInitialData() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(collectionProvider.notifier).loadArrearsData(refresh: true);
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(collectionProvider.notifier).loadMoreArrearsData();
    }
  }

  void _onSearchChanged(String value) {
    ref.read(collectionProvider.notifier).searchArrearsData(value);
  }

  void _onSearchClear() {
    _searchController.clear();
    ref.read(collectionProvider.notifier).clearSearchQuery();
  }

  @override
  Widget build(BuildContext context) {
    final collectionState = ref.watch(collectionProvider);
    final arrearsData = collectionState.arrearsData;

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Collection List'),
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.cardWhite,
        elevation: 0,
        actions: [
          // Filter button
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.filter_list),
                if (collectionState.paymentFilter != PaymentFilter.all)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: _showFilterOptions,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed:
                () => ref
                    .read(collectionProvider.notifier)
                    .loadArrearsData(refresh: true),
          ),
        ],
      ),
      drawer: const AppDrawer(currentRoute: RouteNames.receipt),
      body: Column(
        children: [
          // Search Section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.getCardColor(context),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.getPrimaryTextColor(
                    context,
                  ).withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextfield(
                  controller: _searchController,
                  labelText: 'Search by customer, ref no, NIC, or phone',
                  hintText: 'Enter collection details...',
                  prefixIcon: Icons.search,
                  suffixIcon:
                      _searchController.text.isNotEmpty ? Icons.clear : null,
                  onChanged: _onSearchChanged,
                  onSuffixIconPressed: _onSearchClear,
                ),
              ],
            ),
          ),

          // Results Summary
          if (arrearsData.isNotEmpty || collectionState.searchQuery.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: AppTheme.getSurfaceColor(context),
              child: Text(
                collectionState.searchQuery.isNotEmpty
                    ? '${arrearsData.length} result(s) for "${collectionState.searchQuery}"'
                    : '${arrearsData.length} collection record(s) found',
                style: TextStyle(
                  color: AppTheme.getSecondaryTextColor(context),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

          // Error Display
          if (collectionState.error != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: AppTheme.errorRed.withValues(alpha: 0.1),
              child: Row(
                children: [
                  Icon(Icons.error_outline, color: AppTheme.errorRed),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Error: ${collectionState.error}',
                      style: TextStyle(color: AppTheme.errorRed),
                    ),
                  ),
                  TextButton(
                    onPressed:
                        () =>
                            ref.read(collectionProvider.notifier).clearError(),
                    child: const Text('Dismiss'),
                  ),
                ],
              ),
            ),

          // Collection List
          Expanded(
            child:
                collectionState.isLoading && arrearsData.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : arrearsData.isEmpty && !collectionState.isLoading
                    ? _buildEmptyState(collectionState.searchQuery.isNotEmpty)
                    : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount:
                          arrearsData.length +
                          (collectionState.hasMoreData ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index < arrearsData.length) {
                          final arrears = arrearsData[index];
                          return _buildCollectionCard(arrears);
                        } else {
                          // Loading indicator for pagination
                          return collectionState.isLoadingMore
                              ? const Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                              : const SizedBox.shrink();
                        }
                      },
                    ),
          ),
        ],
      ),
    );
  }

  // Show filter options
  void _showFilterOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true, // Add this to allow custom sizing
      builder:
          (context) => Container(
            margin: const EdgeInsets.all(16),
            constraints: BoxConstraints(
              maxHeight:
                  MediaQuery.of(context).size.height * 0.7, // Limit height
            ),
            decoration: BoxDecoration(
              color: AppTheme.getCardColor(context),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Icon(Icons.filter_list, color: AppTheme.primaryBlue),
                      const SizedBox(width: 12),
                      Text(
                        'Filter Collections',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.getPrimaryTextColor(context),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                ),

                // Filter options with scroll support
                Flexible(
                  child: SingleChildScrollView(
                    child: RadioGroup<PaymentFilter>(
                      groupValue: ref.watch(collectionProvider).paymentFilter,
                      onChanged: (value) {
                        if (value != null) {
                          ref
                              .read(collectionProvider.notifier)
                              .setPaymentFilter(value);
                          Navigator.pop(context);
                        }
                      },
                      child: Column(
                        children:
                            PaymentFilter.values.map((filter) {
                              final isSelected =
                                  ref.watch(collectionProvider).paymentFilter ==
                                  filter;
                              return ListTile(
                                leading: Radio<PaymentFilter>(value: filter),
                                title: Text(
                                  _getFilterDisplayName(filter),
                                  style: TextStyle(
                                    fontWeight:
                                        isSelected
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                    color:
                                        isSelected
                                            ? AppTheme.primaryBlue
                                            : AppTheme.getPrimaryTextColor(
                                              context,
                                            ),
                                  ),
                                ),
                                subtitle: Text(_getFilterDescription(filter)),
                                onTap: () {
                                  ref
                                      .read(collectionProvider.notifier)
                                      .setPaymentFilter(filter);
                                  Navigator.pop(context);
                                },
                              );
                            }).toList(),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
    );
  }

  // Helper methods
  String _getFilterDisplayName(PaymentFilter filter) {
    switch (filter) {
      case PaymentFilter.all:
        return 'All';
      case PaymentFilter.paid:
        return 'Fully Paid';
      case PaymentFilter.notPaid:
        return 'Not Paid';
      case PaymentFilter.partiallyPaid:
        return 'Partially Paid';
    }
  }

  String _getFilterDescription(PaymentFilter filter) {
    switch (filter) {
      case PaymentFilter.all:
        return 'Show all collections';
      case PaymentFilter.paid:
        return 'Show fully paid collections';
      case PaymentFilter.notPaid:
        return 'Show collections with no payments';
      case PaymentFilter.partiallyPaid:
        return 'Show collections with partial payments';
    }
  }

  Widget _buildEmptyState(bool isSearching) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isSearching ? Icons.search_off : Icons.receipt_long_outlined,
            size: 64,
            color: AppTheme.getSecondaryTextColor(context),
          ),
          const SizedBox(height: 16),
          Text(
            isSearching
                ? 'No matching records found'
                : 'No collection records found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppTheme.getPrimaryTextColor(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isSearching
                ? 'Try adjusting your search terms'
                : 'Try downloading collection data first',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ),
          if (!isSearching) ...[
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => context.push(RouteNames.home),
              icon: const Icon(Icons.download),
              label: const Text('Start New Day'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: Colors.white,
              ),
            ),
          ] else ...[
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _onSearchClear,
              icon: const Icon(Icons.clear),
              label: const Text('Clear Search'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCollectionCard(ArrearsListData arrears) {
    final outstanding = double.tryParse(arrears.balance ?? '0') ?? 0.0;

    return Consumer(
      builder: (context, ref, child) {
        final paymentSummaryAsync = ref.watch(
          paymentSummaryProvider(arrears.mobRef),
        );

        return paymentSummaryAsync.when(
          data: (paymentSummary) {
            final totalPaid = paymentSummary['totalPaid'] as double;
            final paymentCount = paymentSummary['paymentCount'] as int;
            final lastPaymentDate =
                paymentSummary['lastPaymentDate'] as String?;
            final remainingAmount = outstanding - totalPaid;
            final isFullyPaid = remainingAmount <= 0;

            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: AppTheme.getBusinessCardDecoration(context),
              child: InkWell(
                onTap: () => _showCollectionOptions(arrears, paymentSummary),
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // No avatar, just a spacer for alignment if needed
                          // Customer Info
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  arrears.customerName ?? 'Unknown Customer',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.getPrimaryTextColor(
                                      context,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Text(
                                      'Ref: ${arrears.agrNo ?? 'N/A'}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.getSecondaryTextColor(
                                          context,
                                        ),
                                      ),
                                    ),
                                    if (paymentCount > 0) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.primaryBlue
                                              .withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          '$paymentCount payment${paymentCount > 1 ? 's' : ''}',
                                          style: TextStyle(
                                            fontSize: 8,
                                            fontWeight: FontWeight.w500,
                                            color: AppTheme.primaryBlue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                          // Payment status badge on the right
                          if (paymentCount > 0)
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color:
                                    isFullyPaid
                                        ? AppTheme.successGreen
                                        : AppTheme.warningAmber,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: Icon(
                                isFullyPaid ? Icons.check : Icons.payments,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          const SizedBox(width: 12),
                          // Remaining Amount Badge (keep as is)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  isFullyPaid
                                      ? AppTheme.successGreen
                                      : remainingAmount > 0
                                      ? AppTheme.errorRed
                                      : AppTheme.warningAmber,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isFullyPaid
                                  ? 'PAID'
                                  : 'Rs.${remainingAmount.abs().toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 5),

                      // Payment Summary Section (only show if payments exist)
                      if (paymentCount > 0) ...[
                        Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryBlue.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppTheme.primaryBlue.withValues(
                                alpha: 0.2,
                              ),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Total Paid:',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: AppTheme.getSecondaryTextColor(
                                        context,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Rs.${totalPaid.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.primaryBlue,
                                    ),
                                  ),
                                ],
                              ),
                              if (lastPaymentDate != null) ...[
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Last Payment:',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.getTertiaryTextColor(
                                          context,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      lastPaymentDate,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.getTertiaryTextColor(
                                          context,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 5),
                      ],

                      // Customer Details (existing code)
                      if (arrears.customerId != null &&
                          arrears.customerId!.isNotEmpty)
                        _buildInfoItem(
                          Icons.person,
                          'Customer ID',
                          arrears.customerId!,
                        ),

                      if (arrears.tp != null && arrears.tp!.isNotEmpty) ...[
                        // const SizedBox(height: 8),
                        _buildInfoItem(Icons.phone, 'Phone', arrears.tp!),
                      ],

                      if (arrears.address != null &&
                          arrears.address!.isNotEmpty) ...[
                        // const SizedBox(height: 8),
                        _buildInfoItem(
                          Icons.location_on,
                          'Address',
                          arrears.address!,
                        ),
                      ],

                      // Outstanding Balance Card
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: AppTheme.getSurfaceColor(context),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppTheme.getBorderColor(context),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Original Amount:',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.getSecondaryTextColor(
                                      context,
                                    ),
                                  ),
                                ),
                                Text(
                                  'Rs.${outstanding.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: AppTheme.getPrimaryTextColor(
                                      context,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (paymentCount > 0) ...[
                              const SizedBox(height: 2),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Remaining Balance:',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.getSecondaryTextColor(
                                        context,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    isFullyPaid
                                        ? 'FULLY PAID'
                                        : 'Rs.${remainingAmount.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color:
                                          isFullyPaid
                                              ? AppTheme.successGreen
                                              : remainingAmount > 0
                                              ? AppTheme.errorRed
                                              : AppTheme.warningAmber,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),

                      // Add Items Button (if items exist)
                      Consumer(
                        builder: (context, ref, child) {
                          final itemsAsync = ref.watch(
                            arrearsListItemsProvider(arrears.mobRef),
                          );
                          return itemsAsync.when(
                            data: (items) {
                              if (items.isEmpty) return const SizedBox.shrink();

                              return Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: OutlinedButton.icon(
                                  onPressed: () {
                                    AppDialogs.showItemsTable(
                                      context: context,
                                      title:
                                          'Items for ${arrears.customerName ?? 'Customer'}',
                                      items: items,
                                    );
                                  },
                                  icon: const Icon(Icons.list_alt, size: 16),
                                  label: Text(
                                    'View ${items.length} item${items.length != 1 ? 's' : ''}',
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppTheme.primaryBlue,
                                    side: BorderSide(
                                      color: AppTheme.primaryBlue.withValues(
                                        alpha: 0.3,
                                      ),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                ),
                              );
                            },
                            loading: () => const SizedBox.shrink(),
                            error: (_, _) => const SizedBox.shrink(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
          loading: () => _buildLoadingCard(arrears),
          error: (error, stack) => _buildErrorCard(arrears, outstanding),
        );
      },
    );
  }

  Widget _buildLoadingCard(ArrearsListData arrears) {
    final outstanding = double.tryParse(arrears.balance ?? '0') ?? 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: AppTheme.getBusinessCardDecoration(context),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppTheme.getSecondaryTextColor(
                  context,
                ).withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    arrears.customerName ?? 'Unknown Customer',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                  Text(
                    'Loading payment info...',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.getSecondaryTextColor(
                  context,
                ).withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Rs.${outstanding.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorCard(ArrearsListData arrears, double outstanding) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: AppTheme.getBusinessCardDecoration(context),
      child: InkWell(
        onTap: () => _showCollectionOptions(arrears, null),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primaryBlue, AppTheme.primaryBlueLight],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Center(
                  child: Text(
                    (arrears.customerName?.isNotEmpty ?? false)
                        ? arrears.customerName!.substring(0, 1).toUpperCase()
                        : 'C',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      arrears.customerName ?? 'Unknown Customer',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    Text(
                      'Ref: ${arrears.agrNo ?? 'N/A'}',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color:
                      outstanding > 0
                          ? AppTheme.errorRed
                          : AppTheme.successGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Rs.${outstanding.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(
    IconData icon,
    String label,
    String value, {
    Color? textColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: AppTheme.getTertiaryTextColor(context)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 12,
              color: textColor ?? AppTheme.getTertiaryTextColor(context),
            ),
          ),
        ),
      ],
    );
  }

  void _showCollectionOptions(
    ArrearsListData arrears,
    Map<String, dynamic>? paymentSummary,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: false, // Prevent dismissing by tapping outside
      enableDrag: false, // Prevent dismissing by dragging
      builder:
          (context) =>
              _buildCollectionOptionsBottomSheet(arrears, paymentSummary),
    );
  }

  Widget _buildCollectionOptionsBottomSheet(
    ArrearsListData arrears,
    Map<String, dynamic>? paymentSummary,
  ) {
    final outstanding = double.tryParse(arrears.balance ?? '0') ?? 0.0;
    final totalPaid = paymentSummary?['totalPaid'] as double? ?? 0.0;
    final remainingAmount = outstanding - totalPaid;

    return Container(
      margin: const EdgeInsets.all(16),
      constraints: BoxConstraints(
        maxHeight:
            MediaQuery.of(context).size.height *
            0.85, // Limit height to 85% of screen
      ),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar with close button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Spacer(),
                // Handle bar
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.getBorderColor(context),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const Spacer(),
                // Close button
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.close,
                    color: AppTheme.getSecondaryTextColor(context),
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: AppTheme.getBorderColor(
                      context,
                    ).withValues(alpha: 0.1),
                    padding: const EdgeInsets.all(8),
                  ),
                ),
              ],
            ),
          ),

          // Scrollable content
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header with payment status
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        Text(
                          'Collection Details',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),

                        // Payment Status Cards
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryBlue.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppTheme.primaryBlue,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'Total Paid',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.getSecondaryTextColor(
                                          context,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Rs.${totalPaid.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.primaryBlue,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color:
                                      remainingAmount <= 0
                                          ? AppTheme.successGreen.withValues(
                                            alpha: 0.1,
                                          )
                                          : AppTheme.errorRed.withValues(
                                            alpha: 0.1,
                                          ),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color:
                                        remainingAmount <= 0
                                            ? AppTheme.successGreen
                                            : AppTheme.errorRed,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'Remaining',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.getSecondaryTextColor(
                                          context,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      remainingAmount <= 0
                                          ? 'PAID'
                                          : 'Rs.${remainingAmount.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color:
                                            remainingAmount <= 0
                                                ? AppTheme.successGreen
                                                : AppTheme.errorRed,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Payment History Section (with proper scrolling)
                  if (paymentSummary != null &&
                      (paymentSummary['payments'] as List).isNotEmpty) ...[
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.getSurfaceColor(context),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.history,
                                size: 18,
                                color: AppTheme.primaryBlue,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Payment History',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.getPrimaryTextColor(context),
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryBlue.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${(paymentSummary['payments'] as List).length} payments',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: AppTheme.primaryBlue,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Payment history list with constrained height
                          Container(
                            constraints: const BoxConstraints(
                              maxHeight:
                                  200, // Fixed height for payment history
                            ),
                            child: ListView.separated(
                              shrinkWrap: true,
                              itemCount:
                                  (paymentSummary['payments'] as List).length,
                              separatorBuilder:
                                  (context, index) => const SizedBox(height: 8),
                              itemBuilder: (context, index) {
                                final payment =
                                    (paymentSummary['payments'] as List)[index];
                                return Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppTheme.getCardColor(context),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: AppTheme.getBorderColor(context),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          color: _getPayTypeColor(
                                            payment['payType'],
                                          ).withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: Icon(
                                          _getPayTypeIcon(payment['payType']),
                                          size: 16,
                                          color: _getPayTypeColor(
                                            payment['payType'],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Receipt #${payment['receiptNo']}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                color:
                                                    AppTheme.getPrimaryTextColor(
                                                      context,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              '${payment['date']} ${payment['time'] ?? ''}',
                                              style: TextStyle(
                                                fontSize: 10,
                                                color:
                                                    AppTheme.getSecondaryTextColor(
                                                      context,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            'Rs.${(payment['paidAmount'] as double).toStringAsFixed(2)}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: AppTheme.successGreen,
                                            ),
                                          ),
                                          Text(
                                            payment['payType'] as String,
                                            style: TextStyle(
                                              fontSize: 8,
                                              color: _getPayTypeColor(
                                                payment['payType'],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Customer Details Section
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.getSurfaceColor(context),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.getBorderColor(context),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Customer Information',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildDetailItem(
                          'Customer Name',
                          arrears.customerName ?? 'N/A',
                          Icons.person,
                        ),
                        const SizedBox(height: 10),
                        if (arrears.nic != null && arrears.nic!.isNotEmpty) ...[
                          // const SizedBox(height: 12),
                          _buildDetailItem(
                            'NIC',
                            arrears.nic!,
                            Icons.credit_card,
                          ),
                        ],
                        if (arrears.tp != null && arrears.tp!.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          _buildDetailItem('Phone', arrears.tp!, Icons.phone),
                        ],
                        if (arrears.address != null &&
                            arrears.address!.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          _buildDetailItem(
                            'Address',
                            arrears.address!,
                            Icons.location_on,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Fixed Action Buttons at the bottom
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.getCardColor(context),
              border: Border(
                top: BorderSide(
                  color: AppTheme.getBorderColor(context),
                  width: 1,
                ),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  // Close Button
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                      label: const Text('Close'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.getSecondaryTextColor(
                          context,
                        ),
                        side: BorderSide(
                          color: AppTheme.getBorderColor(context),
                          width: 1.5,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Payment Button (show for any remaining amount or allow additional payments)
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        // Navigate to receipt payment screen with remaining amount
                        context.push(
                          RouteNames.receiptPaymentWithParams(
                            arrears.customerId ?? '',
                            arrears.customerName ?? '',
                            remainingAmount > 0
                                ? remainingAmount
                                : 0.0, // Allow additional payments even if fully paid
                            arrears
                                .mobRef, // Pass mobRef for receipt identification
                          ),
                        );
                      },
                      icon: Icon(
                        remainingAmount <= 0 ? Icons.add_card : Icons.payment,
                      ),
                      label: Text(
                        remainingAmount <= 0 ? 'Add Payment' : 'Make Payment',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to build detail items with icons
  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: AppTheme.primaryBlue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: AppTheme.primaryBlue),
        ),
        const SizedBox(width: 12),

        // Label and Value
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.getSecondaryTextColor(context),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.getPrimaryTextColor(context),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Helper methods for payment type styling
  Color _getPayTypeColor(String payType) {
    switch (payType.toUpperCase()) {
      case 'CASH':
        return AppTheme.successGreen;
      case 'CHEQUE':
        return AppTheme.primaryBlue;
      case 'MIXED':
        return AppTheme.warningAmber;
      default:
        return AppTheme.getSecondaryTextColor(context);
    }
  }

  IconData _getPayTypeIcon(String payType) {
    switch (payType.toUpperCase()) {
      case 'CASH':
        return Icons.money;
      case 'CHEQUE':
        return Icons.receipt;
      case 'MIXED':
        return Icons.payment;
      default:
        return Icons.payment;
    }
  }
}
