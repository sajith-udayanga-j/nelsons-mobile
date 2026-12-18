import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
// import 'package:logger/web.dart';
import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/visit_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_drawer.dart';
import 'package:mobile_sales_app/ui/widgets/custom_textfield.dart';

class CustomerSelection extends ConsumerStatefulWidget {
  const CustomerSelection({super.key});

  @override
  ConsumerState<CustomerSelection> createState() => _CustomerSelectionState();
}

class _CustomerSelectionState extends ConsumerState<CustomerSelection> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadInitialCustomers();
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadInitialCustomers() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Use the new optimized method
      ref.read(masterDataProvider.notifier).loadLocalCustomersWithVisitInfo();
    });
  }

  void _onSearchChanged() {
    final query = _searchController.text;
    if (mounted) {
      setState(() {});
    }
    // Use the new optimized search method
    ref.read(masterDataProvider.notifier).searchCustomersWithVisitInfo(query);
  }

  void _clearSearch() {
    if (_searchController.text.isEmpty) return;
    _searchController.clear();
    FocusScope.of(context).unfocus();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final query =
          _searchController.text.isEmpty ? null : _searchController.text;
      // Use the new optimized load more method
      ref
          .read(masterDataProvider.notifier)
          .loadMoreCustomersWithVisitInfo(searchQuery: query);
    }
  }

  @override
  Widget build(BuildContext context) {
    final masterDataState = ref.watch(masterDataProvider);
    // Use the new optimized customer list
    final customersWithVisitInfo = masterDataState.localCustomersWithVisitInfo;

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Select Customer'),
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.cardWhite,
        elevation: 0,
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.add),
        //     onPressed: () {
        //       context.push(RouteNames.addNewCustomer);
        //     },
        //     tooltip: 'Add New Customer',
        //   ),
        // ],
      ),
      drawer: const AppDrawer(
        currentRoute: RouteNames.customer,
        // userName: 'John Doe',
        // userRole: 'Sales Manager',
      ),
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
                // Text(
                //   'Search Customers',
                //   style: TextStyle(
                //     fontSize: 16,
                //     fontWeight: FontWeight.w600,
                //     color: AppTheme.getPrimaryTextColor(context),
                //   ),
                // ),
                // const SizedBox(height: 12),
                CustomTextfield(
                  controller: _searchController,
                  labelText: 'Search by name, code, or phone',
                  hintText: 'Enter customer details...',
                  prefixIcon: Icons.search,
                  suffixIcon:
                      _searchController.text.isNotEmpty ? Icons.clear : null,
                  onSuffixIconPressed: _clearSearch,
                ),
              ],
            ),
          ),

          // Results Summary
          if (customersWithVisitInfo.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: AppTheme.getSurfaceColor(context),
              child: Text(
                '${customersWithVisitInfo.length} customer(s) found',
                style: TextStyle(
                  color: AppTheme.getSecondaryTextColor(context),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

          // Customer List (OPTIMIZED)
          Expanded(
            child:
                masterDataState.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : customersWithVisitInfo.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount:
                          customersWithVisitInfo.length +
                          (masterDataState.hasMoreCustomers ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index < customersWithVisitInfo.length) {
                          final customerWithVisitInfo =
                              customersWithVisitInfo[index];
                          return _buildOptimizedCustomerCard(
                            customerWithVisitInfo,
                          );
                        } else {
                          // Loading indicator for pagination
                          return masterDataState.isLoadingMore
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline,
            size: 64,
            color: AppTheme.getSecondaryTextColor(context),
          ),
          const SizedBox(height: 16),
          Text(
            'No customers found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppTheme.getPrimaryTextColor(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search terms',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ),
        ],
      ),
    );
  }

  // NEW: Optimized customer card that doesn't need FutureBuilder
  Widget _buildOptimizedCustomerCard(
    CustomerWithVisitInfo customerWithVisitInfo,
  ) {
    final customer = customerWithVisitInfo.customer;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: AppTheme.getBusinessCardDecoration(context),
      child: InkWell(
        onTap: () {
          _clearSearch();
          context.push(
            RouteNames.addProductsWithParams(customer.code, customer.name),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row
                  Row(
                    children: [
                      // Customer Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              customer.name,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                            Text(
                              customer.code,
                              style: TextStyle(
                                fontSize: 14,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Status Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: AppTheme.statusBadgeDecoration(
                          AppTheme.successGreen,
                        ),
                        child: Text(
                          customer.isMobileCus ? 'MOBILE' : 'REGULAR',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.successGreen,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        tooltip: 'Collection Receipts',
                        visualDensity: VisualDensity.compact,
                        icon: Icon(
                          Icons.receipt_long_outlined,
                          size: 20,
                          color: AppTheme.successGreen,
                        ),
                        onPressed: () {
                          _clearSearch();
                          ref
                              .read(collectionProvider.notifier)
                              .focusCustomerPendingReceipts(customer.code);
                          context.go(RouteNames.receipt);
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),

                  // Customer Details
                  if (customer.telephone != null &&
                      customer.telephone!.isNotEmpty)
                    _buildInfoItem(Icons.phone, 'Phone', customer.telephone!),

                  if (customer.address != null && customer.address!.isNotEmpty)
                    _buildInfoItem(
                      Icons.location_on,
                      'Address',
                      customer.address!,
                    ),

                  if (customer.nic != null && customer.nic!.isNotEmpty)
                    _buildInfoItem(Icons.credit_card, 'NIC', customer.nic!),

                  if (customer.isTax)
                    _buildInfoItem(
                      Icons.receipt,
                      'Tax Reg No',
                      customer.taxRegNo ?? 'N/A',
                    ),
                ],
              ),
            ),

            // Visit Badge (OPTIMIZED - No FutureBuilder needed!)
            _buildOptimizedVisitBadge(customerWithVisitInfo),

            // Incomplete invoice badge
            _buildIncompleteInvoiceBadge(customer),
          ],
        ),
      ),
    );
  }

  // NEW: Optimized visit badge using pre-loaded data
  Widget _buildOptimizedVisitBadge(
    CustomerWithVisitInfo customerWithVisitInfo,
  ) {
    if (!customerWithVisitInfo.hasVisits) {
      return const SizedBox.shrink();
    }

    final visitCount = customerWithVisitInfo.visitCount;
    final latestVisitTime = customerWithVisitInfo.latestVisitTime;

    String latestVisitTimeText = 'N/A';
    if (latestVisitTime != null) {
      latestVisitTimeText = _getTimeAgo(latestVisitTime);
    }

    return Positioned(
      top: 12,
      right: 60,
      child: Tooltip(
        message: 'Visit records: $visitCount\nLast visit: $latestVisitTimeText',
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: AppTheme.accentOrange,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppTheme.accentOrange.withValues(alpha: 0.3),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_on, size: 12, color: Colors.white),
              const SizedBox(width: 4),
              Text(
                '$visitCount',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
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

  Widget _buildIncompleteInvoiceBadge(CustomerData customer) {
    return Consumer(
      builder: (context, ref, child) {
        return FutureBuilder<Map<String, dynamic>?>(
          future: ref
              .read(salesProvider.notifier)
              .getCustomerIncompleteInvoice(customer.code),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox.shrink();
            }

            final incompleteInvoice = snapshot.data;
            if (incompleteInvoice != null) {
              final itemCount = incompleteInvoice['itemCount'] as int;
              final finalAmount = incompleteInvoice['finalAmount'] as double;
              final savedTime = incompleteInvoice['savedTime'] as DateTime;
              final timeAgo = _getTimeAgo(savedTime);

              return Positioned(
                top: 12,
                right: 12,
                child: GestureDetector(
                  onTap:
                      () => _showIncompleteInvoiceDetails(
                        customer,
                        incompleteInvoice,
                      ),
                  child: Tooltip(
                    message:
                        'Pending cart: $itemCount item${itemCount == 1 ? '' : 's'}\nTotal: Rs.${finalAmount.toStringAsFixed(2)}\nSaved: $timeAgo',
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.accentOrange,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.accentOrange.withValues(alpha: 0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.shopping_cart,
                            size: 12,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$itemCount',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        );
      },
    );
  }

  // String _getTimeAgo(DateTime savedTime) {
  //   final now = DateTime.now();
  //   final difference = now.difference(savedTime);

  //   if (difference.inMinutes < 1) {
  //     return 'Just now';
  //   } else if (difference.inHours < 1) {
  //     return '${difference.inMinutes}m ago';
  //   } else if (difference.inDays < 1) {
  //     return '${difference.inHours}h ago';
  //   } else {
  //     return '${difference.inDays}d ago';
  //   }
  // }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      final weeks = difference.inDays ~/ 7;
      return '${weeks}w ago';
    }
  }

  void _showIncompleteInvoiceDetails(
    CustomerData customer,
    Map<String, dynamic> incompleteInvoice,
  ) {
    final itemCount = incompleteInvoice['itemCount'] as int;
    final totalQuantity = incompleteInvoice['totalQuantity'] as int;
    final totalAmount = incompleteInvoice['totalAmount'] as double;
    final finalAmount = incompleteInvoice['finalAmount'] as double;
    final discount = incompleteInvoice['discount'] as double;
    final savedTime = incompleteInvoice['savedTime'] as DateTime;

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('Pending Invoice'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Customer: ${customer.name}'),
                const SizedBox(height: 8),
                Text('Items: $itemCount ($totalQuantity qty)'),
                Text('Subtotal: Rs.${totalAmount.toStringAsFixed(2)}'),
                if (discount > 0)
                  Text('Discount: Rs.${discount.toStringAsFixed(2)}'),
                Text('Total: Rs.${finalAmount.toStringAsFixed(2)}'),
                const SizedBox(height: 8),
                Text('Saved: ${_getTimeAgo(savedTime)}'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Close'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.push(
                    RouteNames.cartWithParams(customer.code, customer.name),
                  );
                },
                child: Text('Continue Sale'),
              ),
            ],
          ),
    );
  }

  void _showCustomerOptions(CustomerData customer) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _buildCustomerOptionsBottomSheet(customer),
    );
  }

  Widget _buildCustomerOptionsBottomSheet(CustomerData customer) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.getSecondaryTextColor(
                      context,
                    ).withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Customer info
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.primaryBlue,
                          AppTheme.primaryBlueLight,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Center(
                      child: Text(
                        customer.name.isNotEmpty
                            ? customer.name.substring(0, 1).toUpperCase()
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
                          customer.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                        Text(
                          customer.code,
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

              const SizedBox(height: 24),

              // Action buttons
              _buildActionButton(
                icon: Icons.shopping_cart,
                title: 'Start Sale',
                subtitle: 'Begin new sales transaction',
                color: AppTheme.primaryBlue,
                onTap: () {
                  _clearSearch();
                  Navigator.pop(context);
                  context.push(
                    RouteNames.cartWithParams(customer.code, customer.name),
                  );
                },
              ),

              // const SizedBox(height: 12),

              // _buildActionButton(
              //   icon: Icons.schedule,
              //   title: 'Mark Visit',
              //   subtitle: 'Record customer visit with reason',
              //   color: AppTheme.accentOrange,
              //   onTap: () {
              //     Navigator.pop(context);
              //     _showVisitDialog(customer);
              //   },
              // ),
              const SizedBox(height: 12),

              _buildActionButton(
                icon: Icons.receipt,
                title: 'Collection',
                subtitle: 'Process payment collection',
                color: AppTheme.successGreen,
                onTap: () {
                  _clearSearch();
                  Navigator.pop(context);
                  ref
                      .read(collectionProvider.notifier)
                      .focusCustomerPendingReceipts(customer.code);
                  // Use the same receipts destination as the shell navigation.
                  context.go(RouteNames.receipt);
                },
              ),

              const SizedBox(height: 12),

              // _buildActionButton(
              //   icon: Icons.account_balance_wallet,
              //   title: 'View Statement',
              //   subtitle: 'Check balances, ageing & history',
              //   color: AppTheme.primaryBlueDark,
              //   onTap: () {
              //     Navigator.pop(context);
              //     context.push(
              //       RouteNames.customerStatementWithParams(
              //         customer.code,
              //         customer.name,
              //       ),
              //     );
              //   },
              // ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: color.withValues(alpha: 0.2)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ],
        ),
      ),
    );
  }
}
