import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/providers/customer_statement_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_drawer.dart';

class CustomerBalancesScreen extends ConsumerStatefulWidget {
  const CustomerBalancesScreen({super.key});

  @override
  ConsumerState<CustomerBalancesScreen> createState() => _CustomerBalancesScreenState();
}

class _CustomerBalancesScreenState extends ConsumerState<CustomerBalancesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final balancesAsync = ref.watch(customerBalancesProvider);

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Customer Balances'),
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.cardWhite,
        elevation: 0,
      ),
      drawer: const AppDrawer(currentRoute: RouteNames.customerBalances),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.getCardColor(context),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.getPrimaryTextColor(context).withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search customers...',
                prefixIcon: Icon(Icons.search, color: AppTheme.getSecondaryTextColor(context)),
                filled: true,
                fillColor: AppTheme.getBackgroundColor(context),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() => _searchQuery = value.toLowerCase());
              },
            ),
          ),

          // Total Overview
          balancesAsync.maybeWhen(
            data: (balances) {
              if (balances.isEmpty) return const SizedBox.shrink();
              
              double totalOverall = 0;
              for (var b in balances) {
                totalOverall += b.totalOutstanding;
              }

              return Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Market Outstanding',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    Text(
                      'Rs.${totalOverall.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                  ],
                ),
              );
            },
            orElse: () => const SizedBox.shrink(),
          ),

          // List
          Expanded(
            child: balancesAsync.when(
              data: (balances) {
                final filtered = balances.where((b) {
                  return b.customerName.toLowerCase().contains(_searchQuery) ||
                         b.customerId.toLowerCase().contains(_searchQuery);
                }).toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.account_balance_wallet_outlined,
                          size: 64,
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No balances found',
                          style: TextStyle(
                            fontSize: 18,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final item = filtered[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: AppTheme.getBusinessCardDecoration(context),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.primaryBlue.withValues(alpha: 0.1),
                          child: Text(
                            item.customerName.isNotEmpty ? item.customerName[0].toUpperCase() : 'C',
                            style: const TextStyle(
                              color: AppTheme.primaryBlue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(
                          item.customerName,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                        subtitle: Text(
                          item.customerId,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Rs.${item.totalOutstanding.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: item.totalOutstanding > 0 ? AppTheme.errorRed : AppTheme.successGreen,
                              ),
                            ),
                            if (item.totalOutstanding > 0)
                              const Text(
                                'Pending',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: AppTheme.errorRed,
                                ),
                              ),
                          ],
                        ),
                        onTap: () {
                          context.push(RouteNames.customerStatementWithParams(item.customerId, item.customerName));
                        },
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(child: Text('Error: $error')),
            ),
          ),
        ],
      ),
    );
  }
}
