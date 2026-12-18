import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_return_provider.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_drawer.dart';
import 'package:mobile_sales_app/ui/widgets/custom_button.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/repository/sales_return_repository.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SalesReturnScreen extends ConsumerStatefulWidget {
  const SalesReturnScreen({super.key});

  @override
  ConsumerState<SalesReturnScreen> createState() => _SalesReturnScreenState();
}

class _SalesReturnScreenState extends ConsumerState<SalesReturnScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(salesReturnProvider.notifier).loadReturnReasons();
    });
  }

  // ── Step indicator ──────────────────────────────────────────────
  Widget _buildStepIndicator(int currentStep) {
    final steps = ['Customer', 'Items', 'Review'];
    return Container(
      color: AppTheme.primaryBlue,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Row(
        children: List.generate(steps.length * 2 - 1, (i) {
          if (i.isOdd) {
            // connector line
            final stepIdx = (i - 1) ~/ 2;
            final isDone = stepIdx < currentStep - 1;
            return Expanded(
              child: Container(
                height: 2,
                color:
                    isDone
                        ? AppTheme.successGreen
                        : Colors.white.withValues(alpha: 0.3),
              ),
            );
          }
          final idx = i ~/ 2;
          final isDone = idx < currentStep;
          final isActive = idx == currentStep;
          return Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      isDone
                          ? AppTheme.successGreen
                          : isActive
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.25),
                ),
                child: Center(
                  child:
                      isDone
                          ? const Icon(
                            Icons.check,
                            size: 14,
                            color: Colors.white,
                          )
                          : Text(
                            '${idx + 1}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color:
                                  isActive
                                      ? AppTheme.primaryBlue
                                      : Colors.white.withValues(alpha: 0.7),
                            ),
                          ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                steps[idx],
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.white.withValues(
                    alpha: isActive || isDone ? 1.0 : 0.6,
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  // ── Customer card ───────────────────────────────────────────────
  Widget _buildCustomerCard(String? customerName, String? customerCode) {
    final bool selected = customerName != null && customerCode != null;
    return GestureDetector(
      onTap: _showCustomerSelectionDialog,
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.getCardColor(context),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color:
                selected
                    ? AppTheme.successGreen.withValues(alpha: 0.5)
                    : AppTheme.getBorderColor(context),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 21,
              backgroundColor:
                  selected
                      ? AppTheme.successGreen.withValues(alpha: 0.12)
                      : AppTheme.primaryBlue.withValues(alpha: 0.1),
              child: Icon(
                Icons.person_outline,
                color: selected ? AppTheme.successGreen : AppTheme.primaryBlue,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selected ? customerName : 'Select customer',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color:
                          selected
                              ? AppTheme.getPrimaryTextColor(context)
                              : AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                  if (selected)
                    Text(
                      customerCode,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                ],
              ),
            ),
            if (selected)
              const Icon(
                Icons.check_circle,
                color: AppTheme.successGreen,
                size: 22,
              )
            else
              Icon(
                Icons.chevron_right,
                color: AppTheme.getSecondaryTextColor(context),
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  // ── Section header ──────────────────────────────────────────────
  Widget _buildSectionHeader(int itemCount) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 12, 6),
      child: Row(
        children: [
          Text(
            'RETURN ITEMS',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTheme.getSecondaryTextColor(context),
              letterSpacing: 0.4,
            ),
          ),
          if (itemCount > 0) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$itemCount',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryBlue,
                ),
              ),
            ),
          ],
          const Spacer(),
          GestureDetector(
            onTap: _showItemSelectionDialog,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add, size: 14, color: Colors.white),
                  SizedBox(width: 4),
                  Text(
                    'Add item',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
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

  // ── Item card ───────────────────────────────────────────────────
  Widget _buildItemCard(
    ReturnCartItem cartItem,
    List<ReturnReasonTableData> returnReasons,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.getBorderColor(context).withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        children: [
          // Top row: icon + name/code/price + delete
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 10, 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppTheme.accentOrange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.inventory_2_outlined,
                    color: AppTheme.accentOrange,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cartItem.item.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        cartItem.item.code,
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Rs ${cartItem.returnPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () {
                    ref
                        .read(salesReturnProvider.notifier)
                        .removeItem(cartItem.item.code);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      Icons.delete_outline,
                      color: AppTheme.errorRed,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom row: qty control + reason dropdown
          Container(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppTheme.getBorderColor(
                    context,
                  ).withValues(alpha: 0.5),
                ),
              ),
            ),
            child: Row(
              children: [
                // Quantity control
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.getBorderColor(context)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _qtyBtn(
                        icon: Icons.remove,
                        onTap:
                            () => ref
                                .read(salesReturnProvider.notifier)
                                .updateQuantity(
                                  cartItem.item.code,
                                  cartItem.quantity - 1,
                                ),
                      ),
                      SizedBox(
                        width: 30,
                        child: Text(
                          '${cartItem.quantity}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      _qtyBtn(
                        icon: Icons.add,
                        onTap:
                            () => ref
                                .read(salesReturnProvider.notifier)
                                .updateQuantity(
                                  cartItem.item.code,
                                  cartItem.quantity + 1,
                                ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),

                // Reason dropdown
                Expanded(
                  child: DropdownButtonFormField<int>(
                    initialValue: returnReasons.any((r) => r.id == cartItem.reasonId)
                        ? cartItem.reasonId
                        : (returnReasons.isNotEmpty ? returnReasons.first.id : null),
                    isExpanded: true,
                    isDense: true,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      filled: true,
                      fillColor: AppTheme.getBackgroundColor(context),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: AppTheme.getBorderColor(context),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: AppTheme.getBorderColor(context),
                        ),
                      ),
                    ),
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                    hint: const Text(
                      'Select reason',
                      style: TextStyle(fontSize: 12),
                    ),
                    items:
                        returnReasons
                            .map(
                              (r) => DropdownMenuItem<int>(
                                value: r.id,
                                child: Text(
                                  r.description.isNotEmpty
                                      ? r.description
                                      : r.code,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(),
                    onChanged: (newReasonId) {
                      if (newReasonId != null) {
                        final selected = returnReasons.firstWhere(
                          (r) => r.id == newReasonId,
                        );
                        ref
                            .read(salesReturnProvider.notifier)
                            .updateReason(
                              cartItem.item.code,
                              reasonId: selected.id,
                              reason:
                                  selected.description.isNotEmpty
                                      ? selected.description
                                      : selected.code,
                            );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyBtn({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        color: AppTheme.getBackgroundColor(context),
        child: Icon(
          icon,
          size: 14,
          color: AppTheme.getPrimaryTextColor(context),
        ),
      ),
    );
  }

  // ── Empty state ─────────────────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.inbox_outlined,
                size: 30,
                color: AppTheme.primaryBlue.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'No items added',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Tap "Add item" to begin',
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.getSecondaryTextColor(
                  context,
                ).withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Bottom summary bar ──────────────────────────────────────────
  Widget _buildBottomBar(SalesReturnState returnState) {
    final int totalUnits = returnState.items.fold<int>(
      0,
      (sum, i) => sum + i.quantity,
    );
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        16,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        border: Border(
          top: BorderSide(color: AppTheme.getBorderColor(context)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${returnState.items.length} item${returnState.items.length != 1 ? 's' : ''} · $totalUnits unit${totalUnits != 1 ? 's' : ''}',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Total return value',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Rs ${returnState.totalAmount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              label: returnState.isLoading ? 'Processing...' : 'Submit return',
              prefixIcon: Icons.check_circle_outline,
              backgroundColor: AppTheme.successGreen,
              onPressed: returnState.isLoading ? null : _processReturn,
            ),
          ),
        ],
      ),
    );
  }

  // ── Dialogs ─────────────────────────────────────────────────────
  void _showCustomerSelectionDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _CustomerSelectionBottomSheet(),
    );
  }

  void _showItemSelectionDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _ItemSelectionBottomSheet(),
    );
  }

  Future<void> _processReturn() async {
    final state = ref.read(salesReturnProvider);
    if (state.customerCode == null) {
      AppDialogs.showError(
        context: context,
        title: 'Error',
        message: 'Please select a customer first.',
      );
      return;
    }
    if (state.items.isEmpty) {
      AppDialogs.showError(
        context: context,
        title: 'Error',
        message: 'Return list is empty.',
      );
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final operator = prefs.getString('username') ?? 'user';
    final success = await ref
        .read(salesReturnProvider.notifier)
        .saveReturn(operator);
    if (success && mounted) {
      AppDialogs.showSuccess(
        context: context,
        title: 'Success',
        message: 'Sales return submitted successfully.',
        onPressed: () {
          context.pop(); // Close dialog
          context.go(RouteNames.home); // Navigate to Home
        },
      );
    } else if (mounted) {
      AppDialogs.showError(
        context: context,
        title: 'Error',
        message: 'Failed to submit return.',
      );
    }
  }

  void _resetForm() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Reset Form?'),
            content: const Text(
              'Are you sure you want to cancel this return and clear all data?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('No'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  ref.read(salesReturnProvider.notifier).reset();
                },
                child: const Text('Yes, Reset'),
              ),
            ],
          ),
    );
  }

  // ── Build ───────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final returnState = ref.watch(salesReturnProvider);
    // Current step: 0=Customer, 1=Items, 2=Review
    final int step =
        returnState.customerCode == null
            ? 0
            : returnState.items.isEmpty
            ? 1
            : 1;

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Sales Return'),
        elevation: 0,
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.cardWhite,
        actions: [
          if (returnState.items.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${returnState.items.length} item${returnState.items.length != 1 ? 's' : ''}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          if (returnState.customerCode != null || returnState.items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Reset Form',
              onPressed: _resetForm,
            ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: const AppDrawer(currentRoute: RouteNames.home),
      body: Column(
        children: [
          // Step indicator (part of blue header area)
          _buildStepIndicator(step),

          // Scrollable body
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Customer card
                  _buildCustomerCard(
                    returnState.customerName,
                    returnState.customerCode,
                  ),

                  // Items section header
                  _buildSectionHeader(returnState.items.length),

                  // Items list or empty state
                  if (returnState.items.isEmpty)
                    _buildEmptyState()
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        children:
                            returnState.items
                                .map(
                                  (item) => _buildItemCard(
                                    item,
                                    returnState.returnReasons,
                                  ),
                                )
                                .toList(),
                      ),
                    ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Bottom summary bar
          _buildBottomBar(returnState),
        ],
      ),
    );
  }
}

// ── Customer Selection Bottom Sheet ────────────────────────────────
class _CustomerSelectionBottomSheet extends ConsumerStatefulWidget {
  const _CustomerSelectionBottomSheet();

  @override
  ConsumerState<_CustomerSelectionBottomSheet> createState() =>
      _CustomerSelectionBottomSheetState();
}

class _CustomerSelectionBottomSheetState
    extends ConsumerState<_CustomerSelectionBottomSheet> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(masterDataProvider.notifier).loadLocalCustomersWithVisitInfo();
    });
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    ref
        .read(masterDataProvider.notifier)
        .searchCustomersWithVisitInfo(_searchController.text);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final query =
          _searchController.text.isEmpty ? null : _searchController.text;
      ref
          .read(masterDataProvider.notifier)
          .loadMoreCustomersWithVisitInfo(searchQuery: query);
    }
  }

  @override
  Widget build(BuildContext context) {
    final masterDataState = ref.watch(masterDataProvider);
    final customers = masterDataState.localCustomersWithVisitInfo;

    return Material(
      color: AppTheme.getBackgroundColor(context),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.85,
        child: Column(
          children: [
            // Handle bar
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 10),
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.getBorderColor(context),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Select Customer',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => context.pop(),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _searchController,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: 'Search by name or code',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      filled: true,
                      fillColor: AppTheme.getBackgroundColor(context),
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
                        borderSide: const BorderSide(
                          color: AppTheme.primaryBlue,
                          width: 1.5,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      isDense: true,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child:
                  masterDataState.isLoading && customers.isEmpty
                      ? const Center(child: CircularProgressIndicator())
                      : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                        itemCount:
                            customers.length +
                            (masterDataState.isLoadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == customers.length) {
                            return const Padding(
                              padding: EdgeInsets.all(16),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                          final customer = customers[index].customer;
                          return Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            elevation: 0,
                            color: AppTheme.getCardColor(context),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(
                                color: AppTheme.getBorderColor(
                                  context,
                                ).withValues(alpha: 0.5),
                              ),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              leading: CircleAvatar(
                                radius: 20,
                                backgroundColor: AppTheme.primaryBlue
                                    .withValues(alpha: 0.1),
                                child: const Icon(
                                  Icons.person_outline,
                                  color: AppTheme.primaryBlue,
                                  size: 20,
                                ),
                              ),
                              title: Text(
                                customer.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                              subtitle: Text(
                                customer.code,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.getSecondaryTextColor(
                                    context,
                                  ),
                                ),
                              ),
                              trailing: Icon(
                                Icons.chevron_right,
                                color: AppTheme.getSecondaryTextColor(context),
                                size: 20,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              onTap: () {
                                ref
                                    .read(salesReturnProvider.notifier)
                                    .setCustomer(customer.code, customer.name);
                                context.pop();
                              },
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemSelectionBottomSheet extends ConsumerStatefulWidget {
  const _ItemSelectionBottomSheet();

  @override
  ConsumerState<_ItemSelectionBottomSheet> createState() =>
      _ItemSelectionBottomSheetState();
}

class _ItemSelectionBottomSheetState
    extends ConsumerState<_ItemSelectionBottomSheet> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(itemProvider.notifier).loadLocalItems();
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        ref
            .read(itemProvider.notifier)
            .loadMoreItems(
              searchQuery: _searchQuery.isEmpty ? null : _searchQuery,
            );
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    setState(() {
      _searchQuery = query;
    });
    ref.read(itemProvider.notifier).searchItems(query);
  }

  @override
  Widget build(BuildContext context) {
    final itemState = ref.watch(itemProvider);

    return Material(
      color: AppTheme.getBackgroundColor(context),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.85,
        child: Column(
          children: [
            // Handle
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 10),
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.getBorderColor(context),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Add Item to Return',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => context.pop(),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            // Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search items...',
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppTheme.primaryBlue,
                  ),
                  filled: true,
                  fillColor: AppTheme.getCardColor(context),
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
                    borderSide: const BorderSide(
                      color: AppTheme.primaryBlue,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                ),
                onChanged: _onSearch,
              ),
            ),
            Expanded(
              child:
                  itemState.isLoading && itemState.localItems.isEmpty
                      ? const Center(child: CircularProgressIndicator())
                      : itemState.localItems.isEmpty
                      ? Center(
                        child: Text(
                          'No items found',
                          style: TextStyle(
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      )
                      : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        itemCount:
                            itemState.localItems.length +
                            (itemState.isLoadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == itemState.localItems.length) {
                            return const Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                          final item = itemState.localItems[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            elevation: 0,
                            color: AppTheme.getCardColor(context),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(
                                color: AppTheme.getBorderColor(
                                  context,
                                ).withValues(alpha: 0.5),
                              ),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              leading: Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: AppTheme.accentOrange.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.inventory_2_outlined,
                                  color: AppTheme.accentOrange,
                                  size: 20,
                                ),
                              ),
                              title: Text(
                                item.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                              subtitle: Text(
                                '${item.code} · Rs ${item.maxPrice.toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.getSecondaryTextColor(
                                    context,
                                  ),
                                ),
                              ),
                              trailing: GestureDetector(
                                onTap: () {
                                  ref
                                      .read(salesReturnProvider.notifier)
                                      .addItem(item, 1);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('${item.name} added'),
                                      duration: const Duration(seconds: 1),
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryBlue.withValues(
                                      alpha: 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    color: AppTheme.primaryBlue,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
