import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/cart_item.dart';
import 'package:mobile_sales_app/business_logic/models/return_type.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/return_type_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sale_order_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/core/services/location_service.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class CartScreen extends ConsumerStatefulWidget {
  final String customerName;
  final String customerId;

  const CartScreen({
    super.key,
    required this.customerName,
    required this.customerId,
  });

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    // Initialize cart data for this customer
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_initialized) {
        ref
            .read(salesProvider.notifier)
            .initializeForCustomer(widget.customerId);
        _initialized = true;
      }
    });
  }

  void _showAddProductsScreen(BuildContext context, WidgetRef ref) async {
    // Load all items first
    await ref.read(itemProvider.notifier).loadAllItems();

    if (!context.mounted) return;

    // Use GoRouter navigation instead of Navigator.push
    context.push(
      RouteNames.addProductsWithParams(widget.customerId, widget.customerName),
    );
  }

  Future<void> saveInvoiceAndPayment(
    BuildContext context,
    WidgetRef ref,
    SalesState salesState,
  ) async {
    try {
      final payment = ref.read(paymentProvider);
      final paymentRepo = ref.read(paymentRepositoryProvider);
      final numberService = ref.read(numberGeneratorServiceProvider);

      // Generate invoice and sales numbers
      final numbers = await numberService.generateSalesAndInvoiceNumbers();

      // Update payment provider with numbers
      ref
          .read(paymentProvider.notifier)
          .setInvoiceAndSalesNumbers(
            invoiceNo: numbers['invoiceNo']!,
            salesNo: numbers['salesNo']!,
          );

      final location = await LocationService().getCurrentLocation();

      // Save to database with actual customer ID
      final savedNumbers = await paymentRepo.saveInvoiceAndPayment(
        payment: payment,
        salesState: salesState,
        customerCode: widget.customerId,
        latitude: location?.latitude ?? 0.0,
        longitude: location?.longitude ?? 0.0,
      );

      // Confirm payment and move to main tables
      await paymentRepo.confirmPayment(
        salesNo: savedNumbers['salesNo']!,
        invoiceNo: savedNumbers['invoiceNo']!,
      );

      // Show success message
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Payment completed successfully!',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Invoice: ${savedNumbers['invoiceNo']}',
                  style: const TextStyle(fontSize: 14, color: Colors.white),
                ),
                Text(
                  'Sales: ${savedNumbers['salesNo']}',
                  style: const TextStyle(fontSize: 14, color: Colors.white),
                ),
                Text(
                  'Customer: ${widget.customerName}',
                  style: const TextStyle(fontSize: 14, color: Colors.white),
                ),
                Text(
                  'Amount: Rs.${salesState.finalAmount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            backgroundColor: AppTheme.successGreen,
            duration: const Duration(seconds: 5),
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }

      // Clear cart and payment state
      ref.read(salesProvider.notifier).clearAllSalesData();
      ref.read(paymentProvider.notifier).reset();

      // Navigate back to customer selection screen instead of sales screen
      if (context.mounted) {
        context.go(
          RouteNames.customer,
        ); // Changed from salesWithParams to customer
      }
    } catch (e) {
      Logger().e('Error saving payment: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Payment Failed!',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Error: ${e.toString()}',
                  style: const TextStyle(fontSize: 14, color: Colors.white),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Please try again or contact support.',
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ],
            ),
            backgroundColor: AppTheme.errorRed,
            duration: const Duration(seconds: 5),
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            action: SnackBarAction(
              label: 'Dismiss',
              textColor: Colors.white,
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              },
            ),
          ),
        );
      }
    }
  }

  // void _showPaymentBottomSheet(
  //   BuildContext context,
  //   WidgetRef ref,
  //   String customerName,
  //   SalesState salesState,
  // ) {
  //   // Reset payment state before showing dialog
  //   ref.read(paymentProvider.notifier).reset();

  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     backgroundColor: Colors.transparent,
  //     isDismissible: false, // Prevent dismissing by tapping outside
  //     enableDrag: false, // Prevent dismissing by dragging
  //     builder:
  //         (context) => PaymentBottomSheet(
  //           invoiceAmount: salesState.finalAmount,
  //           customerName: customerName,
  //           onPaymentConfirmed: () async {
  //             Navigator.of(context).pop(); // Close payment sheet
  //             await saveInvoiceAndPayment(context, ref, salesState);
  //           },
  //         ),
  //   );
  // }

  void _showCheckoutBottomSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            decoration: BoxDecoration(
              color: AppTheme.getCardColor(context),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: DraggableScrollableSheet(
              initialChildSize: 0.7,
              minChildSize: 0.5,
              maxChildSize: 0.9,
              expand: false,
              builder:
                  (context, scrollController) => SingleChildScrollView(
                    controller: scrollController,
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: _CartSummary(
                        customerName: widget.customerName,
                        onConfirmOrder: (salesState) async {
                          try {
                            final repository =
                                ref.read(saleOrderRepositoryProvider);
                            final localSalesNo = await repository.saveOrderLocally(
                              salesState: salesState,
                              customerCode: widget.customerId,
                            );
                            await repository.uploadOrder(
                              salesState: salesState,
                              customerCode: widget.customerId,
                              localSalesNo: localSalesNo,
                            );
                          } catch (error) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Order upload failed. Please try again: $error',
                                  ),
                                  backgroundColor: Colors.orange,
                                ),
                              );
                            }
                            return;
                          }

                          if (!context.mounted) return;
                          ref.read(salesProvider.notifier).clearAllSalesData();
                          ref.read(paymentProvider.notifier).reset();
                          Navigator.pop(context); // Close order summary
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Sales order uploaded successfully.',
                              ),
                              backgroundColor: AppTheme.successGreen,
                            ),
                          );
                          context.go(RouteNames.customer);
                        },
                      ),
                    ),
                  ),
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final salesState = ref.watch(salesProvider);

    Future<bool> handleBackNavigation() async {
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

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final shouldPop = await handleBackNavigation();
        if (shouldPop && context.mounted) {
          context.pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.getBackgroundColor(context),
        appBar: AppBar(
          title: Text(
            widget.customerName,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.cardWhite.withValues(alpha: 0.8),
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: AppTheme.primaryBlue,
          foregroundColor: AppTheme.cardWhite,
        ),
        body: Column(
          children: [
            // Cart Content
            Expanded(
              child:
                  salesState.cartItems.isEmpty
                      ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.shopping_cart_outlined,
                              size: 64,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Your cart is empty',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tap "Add Products" to get started',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                      )
                      : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                        itemCount: salesState.cartItems.length,
                        itemBuilder: (context, index) {
                          final cartItem = salesState.cartItems[index];
                          return _CartItemCard(
                            key: ValueKey(cartItem.item.indexNo),
                            cartItem: cartItem,
                          );
                        },
                      ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddProductsScreen(context, ref),
          backgroundColor: AppTheme.primaryBlue,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_shopping_cart),
          label: Text(
            salesState.hasItems ? 'Add More' : 'Add Products',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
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
                              Row(
                                children: [
                                  Text(
                                    'Rs.${salesState.finalAmount.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color:
                                          salesState.wouldBeNegative
                                              ? AppTheme.errorRed
                                              : AppTheme.getPrimaryTextColor(
                                                context,
                                              ),
                                    ),
                                  ),
                                  if (salesState.wouldBeNegative) ...[
                                    const SizedBox(width: 8),
                                    Icon(
                                      Icons.warning,
                                      color: AppTheme.errorRed,
                                      size: 16,
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed:
                              salesState.wouldBeNegative
                                  ? null // Disable if negative
                                  : () =>
                                      _showCheckoutBottomSheet(context, ref),
                          icon: Icon(
                            salesState.wouldBeNegative
                                ? Icons.block
                                : Icons.payment,
                          ),
                          label: Text(
                            salesState.wouldBeNegative
                                ? 'Fix Returns'
                                : 'Proceed',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                salesState.wouldBeNegative
                                    ? AppTheme.getSecondaryTextColor(context)
                                    : AppTheme.successGreen,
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
      ),
    );
  }
}

class _CartItemCard extends ConsumerStatefulWidget {
  final SalesCartItem cartItem;

  const _CartItemCard({super.key, required this.cartItem});

  @override
  ConsumerState<_CartItemCard> createState() => _CartItemCardState();
}

class _CartItemCardState extends ConsumerState<_CartItemCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 8,
      ), // Reduced margin for compact view
      decoration: AppTheme.getBusinessCardDecoration(context),
      child: Column(
        children: [
          // Header - Always visible (collapsed view)
          InkWell(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.cartItem.item.name,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              'Code: ${widget.cartItem.item.code}',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.getTertiaryTextColor(context),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Text(
                              'Qty: ${widget.cartItem.quantity}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.primaryBlue,
                              ),
                            ),
                            if (widget.cartItem.returnQuantity > 0) ...[
                              const SizedBox(width: 16),
                              Text(
                                'Return: ${widget.cartItem.returnQuantity}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppTheme.errorRed,
                                ),
                              ),
                            ],
                            if (widget.cartItem.freeQty > 0) ...[
                              const SizedBox(width: 16),
                              Text(
                                'Free: ${widget.cartItem.freeQty}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppTheme.successGreen,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: AppTheme.getSecondaryTextColor(context),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed:
                            () => ref
                                .read(salesProvider.notifier)
                                .removeItemFromCart(
                                  widget.cartItem.item.indexNo,
                                ),
                        icon: const Icon(Icons.delete_outline, size: 18),
                        color: AppTheme.errorRed,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Detailed totals breakdown
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.getSurfaceColor(context),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Subtotal:',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                      Text(
                        'Rs.${widget.cartItem.totalAmount.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.getPrimaryTextColor(context),
                        ),
                      ),
                    ],
                  ),
                  if (widget.cartItem.returnQuantity > 0) ...[
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Return Amount:',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.errorRed,
                          ),
                        ),
                        Text(
                          '(-Rs.${widget.cartItem.returnAmount.toStringAsFixed(2)})',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.errorRed,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Divider(height: 8),
                  ],
                  if (widget.cartItem.freeQty > 0) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.card_giftcard,
                          size: 16,
                          color: AppTheme.successGreen,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Free Items: ${widget.cartItem.freeQty}',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.successGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Expanded content - Only visible when expanded
          if (_isExpanded) ...[
            const Divider(height: 1),

            // Expanded details
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Additional item info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Available: ${widget.cartItem.item.availableQty}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                    ],
                  ),
                  // Quantity and Return Quantity Controls
                  Row(
                    children: [
                      Expanded(
                        child: _QuantityControl(cartItem: widget.cartItem),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _ReturnQuantityControl(
                          cartItem: widget.cartItem,
                        ),
                      ),
                    ],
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

class _QuantityControl extends ConsumerStatefulWidget {
  final SalesCartItem cartItem;

  const _QuantityControl({required this.cartItem});

  @override
  ConsumerState<_QuantityControl> createState() => _QuantityControlState();
}

class _QuantityControlState extends ConsumerState<_QuantityControl> {
  late TextEditingController _controller;
  bool _showError = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.cartItem.quantity.toString(),
    );
  }

  @override
  void didUpdateWidget(_QuantityControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update controller when quantity changes from buttons
    if (oldWidget.cartItem.quantity != widget.cartItem.quantity) {
      _controller.text = widget.cartItem.quantity.toString();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateQuantity(int newQuantity) {
    if (newQuantity < 0) {
      // Changed from <= 0 to < 0
      setState(() {
        _showError = true;
        _errorMessage = 'Quantity cannot be negative';
      });
      return;
    }

    if (newQuantity > widget.cartItem.item.availableQty) {
      setState(() {
        _showError = true;
        _errorMessage =
            'Cannot exceed available quantity (${widget.cartItem.item.availableQty})';
      });
      return;
    }

    setState(() {
      _showError = false;
      _errorMessage = null;
    });

    ref
        .read(salesProvider.notifier)
        .updateItemQuantity(widget.cartItem.item.indexNo, newQuantity);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quantity',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppTheme.getSecondaryTextColor(context),
          ),
        ),
        // Text(
        //   'Available: ${widget.cartItem.item.availableQty}',
        //   style: TextStyle(
        //     fontSize: 10,
        //     color: AppTheme.getTertiaryTextColor(context),
        //   ),
        // ),
        // const SizedBox(height: 4),

        // Button controls
        Row(
          children: [
            IconButton(
              onPressed:
                  widget.cartItem.quantity > 1
                      ? () => _updateQuantity(widget.cartItem.quantity - 1)
                      : null,
              icon: const Icon(Icons.remove_circle_outline),
              color:
                  widget.cartItem.quantity > 1
                      ? AppTheme.errorRed
                      : AppTheme.getSecondaryTextColor(context),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            ),
            Expanded(
              child: TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.getPrimaryTextColor(context),
                ),
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color:
                          _showError
                              ? AppTheme.errorRed
                              : AppTheme.getBorderColor(context),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color:
                          _showError
                              ? AppTheme.errorRed
                              : AppTheme.getBorderColor(context),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color:
                          _showError ? AppTheme.errorRed : AppTheme.primaryBlue,
                      width: 2,
                    ),
                  ),
                ),
                onChanged: (val) {
                  final quantity = int.tryParse(val);
                  if (quantity != null) {
                    _updateQuantity(quantity);
                  } else if (val.isEmpty) {
                    setState(() {
                      _showError = true;
                      _errorMessage = 'Enter quantity';
                    });
                  } else {
                    setState(() {
                      _showError = true;
                      _errorMessage = 'Invalid quantity';
                    });
                  }
                },
                onSubmitted: (val) {
                  final quantity = int.tryParse(val);
                  if (quantity != null) {
                    _updateQuantity(quantity);
                  } else {
                    // Reset to current quantity if invalid
                    _controller.text = widget.cartItem.quantity.toString();
                    setState(() {
                      _showError = false;
                      _errorMessage = null;
                    });
                  }
                },
              ),
            ),
            IconButton(
              onPressed:
                  widget.cartItem.quantity < widget.cartItem.item.availableQty
                      ? () => _updateQuantity(widget.cartItem.quantity + 1)
                      : null,
              icon: const Icon(Icons.add_circle_outline),
              color:
                  widget.cartItem.quantity < widget.cartItem.item.availableQty
                      ? AppTheme.successGreen
                      : AppTheme.getSecondaryTextColor(context),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            ),
          ],
        ),

        // Error message
        if (_showError && _errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              _errorMessage!,
              style: TextStyle(fontSize: 10, color: AppTheme.errorRed),
            ),
          ),
      ],
    );
  }
}

class _ReturnQuantityControl extends ConsumerStatefulWidget {
  final SalesCartItem cartItem;

  const _ReturnQuantityControl({required this.cartItem});

  @override
  ConsumerState<_ReturnQuantityControl> createState() =>
      _ReturnQuantityControlState();
}

class _ReturnQuantityControlState
    extends ConsumerState<_ReturnQuantityControl> {
  late TextEditingController _controller;
  bool _showError = false;
  String? _errorMessage;
  ReturnTypeModel _selectedReturnType = ReturnTypeModel.defaultReturnType;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.cartItem.returnQuantity.toString(),
    );

    // Set return type from existing reason if available
    if (widget.cartItem.returnReason != null) {
      final existingType = ReturnTypeModel.getByDisplayName(
        widget.cartItem.returnReason!,
      );
      if (existingType != null) {
        _selectedReturnType = existingType;
      }
    }
  }

  @override
  dispose() {
    _controller.dispose();
    super.dispose();
  }

  // void _updateReturnQuantity(int returnQty) {
  //   // Changed parameter from double to int
  //   if (returnQty < 0) {
  //     setState(() {
  //       _showError = true;
  //       _errorMessage = 'Cannot be negative';
  //     });
  //     return;
  //   }

  //   setState(() {
  //     _showError = false;
  //     _errorMessage = null;
  //   });

  //   ref
  //       .read(salesProvider.notifier)
  //       .updateItemReturnQuantity(
  //         widget.cartItem.item.indexNo, // Use indexNo
  //         returnQty,
  //       );
  // }

  // void _updateReturnQuantity(int returnQty) {
  //   if (returnQty < 0) {
  //     setState(() {
  //       _showError = true;
  //       _errorMessage = 'Cannot be negative';
  //     });
  //     return;
  //   }

  //   setState(() {
  //     _showError = false;
  //     _errorMessage = null;
  //   });

  //   // Update with return reason using display name
  //   ref
  //       .read(salesProvider.notifier)
  //       .updateItemReturnQuantity(
  //         widget.cartItem.item.indexNo,
  //         returnQty,
  //         returnReason: returnQty > 0 ? _selectedReturnType?.displayName : null,
  //       );
  // }

  void _updateReturnQuantity(int returnQty) {
    if (returnQty < 0) {
      setState(() {
        _showError = true;
        _errorMessage = 'Cannot be negative';
      });
      return;
    }

    // NEW: Validate return quantity doesn't exceed sale quantity
    if (returnQty > widget.cartItem.quantity) {
      setState(() {
        _showError = true;
        _errorMessage =
            'Return quantity cannot exceed sale quantity (${widget.cartItem.quantity})';
      });
      return;
    }

    setState(() {
      _showError = false;
      _errorMessage = null;
    });

    // Update with validation
    final success = ref
        .read(salesProvider.notifier)
        .updateItemReturnQuantity(
          widget.cartItem.item.indexNo,
          returnQty,
          returnReason: returnQty > 0 ? _selectedReturnType.displayName : null,
        );

    if (!success) {
      // Show error from sales provider
      final error = ref.read(salesProvider).error;
      if (error != null) {
        setState(() {
          _showError = true;
          _errorMessage = error;
        });
        ref.read(salesProvider.notifier).clearError();
      }
    }
  }

  void _showReturnReasonDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Select Return Reason'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children:
                  ReturnTypeModel.defaultTypes
                      .map(
                        (returnType) => RadioListTile<ReturnTypeModel>(
                          title: Text(returnType.displayName),
                          subtitle: Text(
                            returnType.description,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                          ),
                          value: returnType,
                          groupValue: _selectedReturnType,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                _selectedReturnType = value;
                              });

                              // Update with new return reason if there's a return quantity
                              if (widget.cartItem.returnQuantity > 0) {
                                ref
                                    .read(salesProvider.notifier)
                                    .updateItemReturnQuantity(
                                      widget.cartItem.item.indexNo,
                                      widget.cartItem.returnQuantity,
                                      returnReason:
                                          _selectedReturnType.displayName,
                                    );
                              }

                              Navigator.of(context).pop();
                            }
                          },
                        ),
                      )
                      .toList(),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final returnTypeState = ref.watch(returnTypeProvider);

    final salesState = ref.watch(salesProvider);

    // NEW: Check for negative invoice and show warning
    if (salesState.wouldBeNegative) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                'Warning: Returns exceed sales. Please adjust quantities to avoid negative invoice.',
              ),
              backgroundColor: AppTheme.errorRed,
              duration: const Duration(seconds: 4),
              action: SnackBarAction(
                label: 'Dismiss',
                textColor: Colors.white,
                onPressed:
                    () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
              ),
            ),
          );
        }
      });
    }

    // Show loading state if return types are loading
    if (returnTypeState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Return Qty',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.getSecondaryTextColor(context),
                ),
              ),
            ),
            if (widget.cartItem.returnQuantity > 0)
              IconButton(
                onPressed: _showReturnReasonDialog,
                icon: const Icon(Icons.edit_note, size: 16),
                color: AppTheme.primaryBlue,
                constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                padding: EdgeInsets.zero,
                tooltip: 'Edit Return Reason',
              ),
          ],
        ),
        const SizedBox(height: 2),
        TextField(
          controller: _controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color:
                    _showError
                        ? AppTheme.errorRed
                        : AppTheme.getBorderColor(context),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color:
                    _showError
                        ? AppTheme.errorRed
                        : AppTheme.getBorderColor(context),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: _showError ? AppTheme.errorRed : AppTheme.primaryBlue,
                width: 2,
              ),
            ),
          ),
          onChanged: (val) {
            final returnQty = int.tryParse(val) ?? 0;
            _updateReturnQuantity(returnQty);
          },
        ),

        // Show return reason if return quantity > 0
        if (widget.cartItem.returnQuantity > 0) ...[
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.warningAmber.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: AppTheme.warningAmber.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.label_outline,
                  size: 12,
                  color: AppTheme.warningAmber,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    _selectedReturnType.displayName,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppTheme.warningAmber,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                InkWell(
                  onTap: _showReturnReasonDialog,
                  child: Icon(
                    Icons.edit,
                    size: 10,
                    color: AppTheme.warningAmber,
                  ),
                ),
              ],
            ),
          ),
        ],

        // Error message
        if (_showError && _errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              _errorMessage!,
              style: TextStyle(fontSize: 10, color: AppTheme.errorRed),
            ),
          ),
      ],
    );
  }
}

class _CartSummary extends ConsumerStatefulWidget {
  final String customerName;
  final Future<void> Function(SalesState) onConfirmOrder;

  const _CartSummary({
    required this.customerName,
    required this.onConfirmOrder,
  });

  @override
  ConsumerState<_CartSummary> createState() => _CartSummaryState();
}

class _CartSummaryState extends ConsumerState<_CartSummary> {
  late TextEditingController _discountController;
  bool _isPercentageDiscount = false;
  bool _isUserTyping = false;
  FocusNode _discountNode = FocusNode();

  @override
  void initState() {
    super.initState();
    final salesState = ref.read(salesProvider);
    _discountController = TextEditingController(
      text:
          salesState.overallDiscount > 0
              ? salesState.overallDiscount.toString()
              : '',
    );
  }

  @override
  void dispose() {
    _discountController.dispose();
    super.dispose();
  }

  // Check if discount should be disabled
  bool get _isDiscountDisabled {
    final salesState = ref.read(salesProvider);
    // Only check totalAmount (before discount), not finalAmount (after discount)
    return salesState.totalAmount <= 0;
  }

  void _updateDiscount(String value) {
    _isUserTyping = true;

    final salesState = ref.read(salesProvider);
    final inputValue = double.tryParse(value) ?? 0;
    double actualDiscount = 0;
    String discountType = 'None';

    if (_isPercentageDiscount) {
      // Calculate percentage discount
      if (inputValue > 100) {
        actualDiscount = salesState.totalAmount;
        discountType = 'Percentage'; // Set as Percentage
      } else if (inputValue > 0) {
        actualDiscount = (salesState.totalAmount * inputValue) / 100;
        discountType = 'Percentage'; // Set as Percentage
      } else {
        discountType = 'None';
      }
    } else {
      // Fixed price discount
      if (inputValue > 0) {
        // Ensure discount doesn't exceed total amount
        actualDiscount = inputValue.clamp(0, salesState.totalAmount);
        discountType = 'Fixed'; // Set as Fixed
      } else {
        discountType = 'None';
      }
    }

    // Update with discount type - IMPORTANT: Pass the discountType parameter
    ref
        .read(salesProvider.notifier)
        .updateOverallDiscount(
          actualDiscount,
          discountType: discountType, // Make sure this parameter is passed
        );

    // Reset flag after a delay
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _isUserTyping = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final salesState = ref.watch(salesProvider);
    final isDiscountDisabled = _isDiscountDisabled;

    // Update text field when discount changes from provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (isDiscountDisabled) {
        if (_discountController.text.isNotEmpty) {
          _discountController.clear();
        }
        return;
      }

      // Skip updates when user is actively typing
      if (_isUserTyping) return;

      final currentText = _discountController.text;
      final providerDiscount = salesState.overallDiscount;

      if (providerDiscount > 0) {
        String displayValue;
        if (_isPercentageDiscount) {
          // Show percentage value
          final percentage = (providerDiscount / salesState.totalAmount) * 100;
          displayValue = percentage
              .toStringAsFixed(1)
              .replaceAll(RegExp(r'\.?0+$'), '');
        } else {
          // Show fixed amount
          displayValue = providerDiscount
              .toStringAsFixed(2)
              .replaceAll(RegExp(r'\.?0+$'), '');
        }

        if (currentText != displayValue) {
          _discountController.text = displayValue;
        }
      } else if (currentText.isNotEmpty) {
        _discountController.clear();
      }

      // Only update if the text field doesn't match the provider value
      // final textValue = double.tryParse(currentText) ?? 0;
      // if (textValue != providerDiscount) {
      //   _discountController.text =
      //       providerDiscount > 0 ? providerDiscount.toString() : '';
      // }
    });

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bottom sheet handle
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
          const SizedBox(height: 16),

          // Title
          Text(
            'Order Summary',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.getPrimaryTextColor(context),
            ),
          ),
          const SizedBox(height: 16),

          // Customer info
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.getSurfaceColor(context),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.person, color: AppTheme.primaryBlue, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Customer: ${widget.customerName}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Overall discount section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Discount:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color:
                          isDiscountDisabled
                              ? AppTheme.getSecondaryTextColor(context)
                              : AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                  if (isDiscountDisabled) ...[
                    const SizedBox(width: 8),
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 8),

              // Discount type selector
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color:
                        isDiscountDisabled
                            ? AppTheme.getSecondaryTextColor(
                              context,
                            ).withValues(alpha: 0.3)
                            : AppTheme.getBorderColor(context),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap:
                            isDiscountDisabled
                                ? null
                                : () {
                                  setState(() {
                                    _isPercentageDiscount = false;
                                    _discountController.clear();
                                  });
                                  ref
                                      .read(salesProvider.notifier)
                                      .updateOverallDiscount(0);
                                },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color:
                                !_isPercentageDiscount && !isDiscountDisabled
                                    ? AppTheme.primaryBlue.withValues(
                                      alpha: 0.1,
                                    )
                                    : Colors.transparent,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(7),
                              bottomLeft: Radius.circular(7),
                            ),
                          ),
                          child: Text(
                            'Fixed (Rs)',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight:
                                  !_isPercentageDiscount && !isDiscountDisabled
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                              color:
                                  isDiscountDisabled
                                      ? AppTheme.getSecondaryTextColor(context)
                                      : (!_isPercentageDiscount
                                          ? AppTheme.primaryBlue
                                          : AppTheme.getPrimaryTextColor(
                                            context,
                                          )),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 40,
                      color: AppTheme.getBorderColor(context),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap:
                            isDiscountDisabled
                                ? null
                                : () {
                                  setState(() {
                                    _isPercentageDiscount = true;
                                    _discountController.clear();
                                  });
                                  ref
                                      .read(salesProvider.notifier)
                                      .updateOverallDiscount(0);
                                },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color:
                                _isPercentageDiscount && !isDiscountDisabled
                                    ? AppTheme.primaryBlue.withValues(
                                      alpha: 0.1,
                                    )
                                    : Colors.transparent,
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(7),
                              bottomRight: Radius.circular(7),
                            ),
                          ),
                          child: Text(
                            'Percentage (%)',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight:
                                  _isPercentageDiscount && !isDiscountDisabled
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                              color:
                                  isDiscountDisabled
                                      ? AppTheme.getSecondaryTextColor(context)
                                      : (_isPercentageDiscount
                                          ? AppTheme.primaryBlue
                                          : AppTheme.getPrimaryTextColor(
                                            context,
                                          )),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Discount input field
              TextField(
                controller: _discountController,
                enabled: !isDiscountDisabled,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  hintText:
                      isDiscountDisabled
                          ? 'Discount not available'
                          : (_isPercentageDiscount
                              ? 'Enter percentage'
                              : 'Enter amount'),
                  isDense: true,
                  prefixText: _isPercentageDiscount ? '' : 'Rs. ',
                  suffixText: _isPercentageDiscount ? '%' : '',
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color:
                          isDiscountDisabled
                              ? AppTheme.getSecondaryTextColor(
                                context,
                              ).withValues(alpha: 0.3)
                              : AppTheme.getBorderColor(context),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppTheme.getBorderColor(context),
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppTheme.getSecondaryTextColor(
                        context,
                      ).withValues(alpha: 0.3),
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  filled: isDiscountDisabled,
                  fillColor:
                      isDiscountDisabled
                          ? AppTheme.getSecondaryTextColor(
                            context,
                          ).withValues(alpha: 0.1)
                          : null,
                ),
                style: TextStyle(
                  color:
                      isDiscountDisabled
                          ? AppTheme.getSecondaryTextColor(context)
                          : AppTheme.getPrimaryTextColor(context),
                ),
                onChanged: isDiscountDisabled ? null : _updateDiscount,
                onTap: () {
                  // Set typing flag when user taps the field
                  _isUserTyping = true;
                },
                inputFormatters: [
                  // Only allow digits and decimal point
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}$')),
                ],
                focusNode: _discountNode,
                onEditingComplete: () {
                  // Handle percentage validation when user finishes editing
                  if (_isPercentageDiscount) {
                    final inputValue =
                        double.tryParse(_discountController.text) ?? 0;
                    if (inputValue > 100) {
                      _discountController.text = '100';
                      _updateDiscount('100');
                    }
                  }
                  FocusScope.of(context).unfocus();
                  _isUserTyping = false;
                },
              ),

              // Helper text
              if (isDiscountDisabled) ...[
                const SizedBox(height: 8),
                Text(
                  'Discount is not available when cart total is zero or negative',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.getSecondaryTextColor(context),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ] else if (_isPercentageDiscount) ...[
                const SizedBox(height: 8),
                Text(
                  'Maximum 100% discount allowed',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.getSecondaryTextColor(context),
                  ),
                ),
              ],
            ],
          ),

          const SizedBox(height: 20),

          // Totals breakdown
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.getSurfaceColor(context),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                // Items count (updated to include free quantity)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Items:',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                    Text(
                      '${salesState.itemCount} (${salesState.totalQuantity} qty)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                  ],
                ),

                // Add free quantity row (only show if there are free items)
                if (salesState.totalFreeQuantity > 0) ...[
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.card_giftcard,
                            size: 16,
                            color: AppTheme.successGreen,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Free Items:',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppTheme.successGreen,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '${salesState.totalFreeQuantity} qty',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.successGreen,
                        ),
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 8),

                // Gross total
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Gross Total:',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                    Text(
                      'Rs.${salesState.grossAmount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),

                // Returns (if any)
                if (salesState.totalReturnAmount > 0) ...[
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Returns:',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.errorRed,
                        ),
                      ),
                      Text(
                        '(-Rs.${salesState.totalReturnAmount.toStringAsFixed(2)})',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.errorRed,
                        ),
                      ),
                    ],
                  ),
                ],

                // Net total (if returns exist)
                if (salesState.totalReturnAmount > 0) ...[
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Net Total:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.getPrimaryTextColor(context),
                        ),
                      ),
                      Text(
                        'Rs.${salesState.totalAmount.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.getPrimaryTextColor(context),
                        ),
                      ),
                    ],
                  ),
                ],

                if (salesState.overallDiscount > 0) ...[
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Discount:',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.errorRed,
                        ),
                      ),
                      Text(
                        '-Rs.${salesState.overallDiscount.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.errorRed,
                        ),
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 8),

                // Final amount
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Final Amount:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    Text(
                      'Rs.${salesState.finalAmount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Back to Cart',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  // onPressed:
                  //     salesState.hasItems && !salesState.isLoading
                  //         ? () {
                  //           Navigator.pop(context); // Close bottom sheet
                  //           _showCheckoutDialog(
                  //             context,
                  //             ref,
                  //             widget.customerName,
                  //             salesState,
                  //           );
                  //         }
                  //         : null,
                  onPressed:
                      salesState.hasItems && !salesState.isLoading
                          ? () =>
                              widget.onConfirmOrder(salesState) // Use callback
                          : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.successGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child:
                      salesState.isLoading
                          ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                          : const Text(
                            'Confirm Order',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                ),
              ),
            ],
          ),

          // Bottom safe area padding
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }
}

// void _showCheckoutDialog(
//   BuildContext context,
//   WidgetRef ref,
//   String customerName,
//   SalesState salesState,
// ) {
//   showDialog(
//     context: context,
//     builder:
//         (context) => AlertDialog(
//           title: const Text('Order Confirmation'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('Customer: $customerName'),
//               const SizedBox(height: 8),
//               Text('Total Items: ${salesState.itemCount}'),
//               Text('Total Quantity: ${salesState.totalQuantity}'),
//               // const Divider(),

//               // Add free quantity info (only if there are free items)
//               if (salesState.totalFreeQuantity > 0) ...[
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.card_giftcard,
//                       size: 16,
//                       color: AppTheme.successGreen,
//                     ),
//                     const SizedBox(width: 4),
//                     Text(
//                       'Free Items: ${salesState.totalFreeQuantity}',
//                       style: TextStyle(
//                         color: AppTheme.successGreen,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],

//               const Divider(),

//               // Order summary
//               Text(
//                 'Gross Total: Rs.${salesState.grossAmount.toStringAsFixed(2)}',
//                 style: const TextStyle(fontSize: 14),
//               ),

//               if (salesState.totalReturnAmount > 0) ...[
//                 Text(
//                   'Total Returns: -Rs.${salesState.totalReturnAmount.toStringAsFixed(2)}',
//                   style: TextStyle(fontSize: 14, color: AppTheme.errorRed),
//                 ),
//                 Text(
//                   'Net Total: Rs.${salesState.totalAmount.toStringAsFixed(2)}',
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],

//               if (salesState.overallDiscount > 0)
//                 Text(
//                   'Discount: -Rs.${salesState.overallDiscount.toStringAsFixed(2)}',
//                   style: TextStyle(fontSize: 14, color: AppTheme.errorRed),
//                 ),

//               const SizedBox(height: 8),
//               Text(
//                 'Final Amount: Rs.${salesState.finalAmount.toStringAsFixed(2)}',
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Cancel'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 ref.read(salesProvider.notifier).processCheckout();
//                 Navigator.pop(context);
//               },
//               child: const Text('Confirm Order'),
//             ),
//           ],
//         ),
//   );
// }
