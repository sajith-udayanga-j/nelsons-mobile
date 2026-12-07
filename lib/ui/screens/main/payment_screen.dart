import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/models/bank_data.dart';
import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';
// import 'package:mobile_sales_app/business_logic/providers/bank_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/receipt_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/receipt_template_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/reports_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
// import 'package:mobile_sales_app/core/routing/route_names.dart';
// import 'package:mobile_sales_app/core/services/location_service.dart';
// import 'package:mobile_sales_app/core/services/receipt_debud_service.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
// import 'package:mobile_sales_app/ui/widgets/custom_searchable_dropdown.dart';
import 'package:mobile_sales_app/core/services/payment_service.dart';
import 'package:mobile_sales_app/ui/widgets/payment/add_cheque_bottom_sheet.dart';

// Add providers for selected bank and branch to avoid setState
final processingProvider = StateProvider<bool>((ref) => false);

// Cheque form state providers
final selectedBankProvider = StateProvider<Bankdata?>((ref) => null);
final selectedBranchProvider = StateProvider<Bankdata?>((ref) => null);
final selectedDateProvider = StateProvider<DateTime>((ref) => DateTime.now());

class PaymentScreen extends ConsumerStatefulWidget {
  final double invoiceAmount;
  final String customerName;
  final String customerId;
  final PaymentType paymentType; // NEW
  final String? mobRef; // NEW: For receipts

  const PaymentScreen({
    super.key,
    required this.invoiceAmount,
    required this.customerName,
    required this.customerId,
    this.paymentType = PaymentType.invoice, // Default to invoice
    this.mobRef,
  });

  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  final TextEditingController _cashController = TextEditingController();

  bool get _isReceiptPayment => widget.paymentType == PaymentType.receipt;
  // bool get _isInvoicePayment => widget.paymentType == PaymentType.invoice;

  // Update the validation logic to allow mixed payments
  bool get _isPaymentValid {
    final payment = ref.read(paymentProvider);
    if (_isReceiptPayment) {
      // For receipts:
      // 1. Must pay at least some amount (> 0)
      // 2. Mixed payments now ALLOWED
      return payment.total > 0; // Must pay something
    } else {
      // For invoices, allow credit payments
      return payment.total >= widget.invoiceAmount && widget.invoiceAmount >= 0;
    }
  }

  bool get _hasCreditAmount {
    if (_isReceiptPayment) return false; // No credit allowed for receipts
    final payment = ref.read(paymentProvider);
    return payment.creditAmount > 0;
  }

  bool get _isNegativeInvoice => widget.invoiceAmount < 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(paymentProvider.notifier).reset();
      ref.read(processingProvider.notifier).state = false;

      // NEW: Check for negative invoice and show immediate warning
      if (_isNegativeInvoice) {
        _showNegativeInvoiceDialog();
        return;
      }

      // Auto-fill cash field with invoice amount if it's positive
      if (widget.invoiceAmount > 0) {
        _cashController.text = widget.invoiceAmount.toStringAsFixed(2);
        ref.read(paymentProvider.notifier).updateCash(widget.invoiceAmount);
      }
    });
  }

  // NEW: Add method to show negative invoice dialog
  void _showNegativeInvoiceDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => AlertDialog(
            title: Row(
              children: [
                Icon(Icons.error, color: AppTheme.errorRed),
                const SizedBox(width: 8),
                const Text('Invalid Invoice'),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'This invoice has a negative amount due to returns exceeding sales.',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 12),
                const Text(
                  'To fix this issue:',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                const Text('• Reduce return quantities'),
                const Text('• Add more sale items'),
                const Text('• Remove some returns'),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.errorRed.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppTheme.errorRed),
                  ),
                  child: Text(
                    'Invoice Amount: Rs.${widget.invoiceAmount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.errorRed,
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  context.pop(); // Go back to cart
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Fix in Cart'),
              ),
            ],
          ),
    );
  }

  @override
  void dispose() {
    _cashController.dispose();
    super.dispose();
  }

  void _updatePaymentAmounts() {
    final payment = ref.read(paymentProvider);
    final cashAmount = double.tryParse(_cashController.text) ?? 0;
    final totalChequeAmount = payment.totalChequeAmount;
    final totalPaid = cashAmount + totalChequeAmount;

    if (_isReceiptPayment) {
      // For receipts, don't calculate credit - backend handles it
      ref.read(paymentProvider.notifier).updateCash(cashAmount);
      ref
          .read(paymentProvider.notifier)
          .updateCredit(0.0); // Always 0 for receipts
    } else {
      // For invoices, allow credit calculation
      final creditAmount = (widget.invoiceAmount - totalPaid).clamp(
        0,
        double.infinity,
      );
      ref.read(paymentProvider.notifier).updateCash(cashAmount);
      ref.read(paymentProvider.notifier).updateCredit(creditAmount.toDouble());
    }
  }

  void _showAddChequeDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => AddChequeBottomSheet(
            onChequeAdded: (cheque) {
              ref.read(paymentProvider.notifier).addCheque(cheque);
              _updatePaymentAmounts();
            },
            paymentType: widget.paymentType,
          ),
    );
  }

  void _showEditChequeDialog(int index, ChequeDetailsData cheque) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => AddChequeBottomSheet(
            initialCheque: cheque,
            onChequeAdded: (updatedCheque) {
              ref
                  .read(paymentProvider.notifier)
                  .updateCheque(index, updatedCheque);
              _updatePaymentAmounts();
            },
            paymentType: widget.paymentType,
          ),
    );
  }

  void _removeCheque(int index) {
    ref.read(paymentProvider.notifier).removeCheque(index);
    _updatePaymentAmounts();
  }

  Future<void> _handlePaymentConfirmation() async {
    final paymentService = PaymentService(
      ref: ref,
      context: context,
      paymentType: widget.paymentType,
      customerId: widget.customerId,
      customerName: widget.customerName,
      invoiceAmount: widget.invoiceAmount,
      mobRef: widget.mobRef,
    );
    await paymentService.handlePaymentConfirmation(processingProvider);
  }

  Future<bool> _handleBackNavigation() async {
    final payment = ref.read(paymentProvider);

    // If no payment entered, allow back navigation
    if (payment.total == 0) {
      return true;
    }

    // Show confirmation dialog if payment has been entered
    final shouldLeave = await AppDialogs.showConfirm(
      context: context,
      title: 'Cancel Payment?',
      message:
          'You have entered payment details. Are you sure you want to go back? All payment information will be lost.',
      confirmText: 'Yes, Go Back',
      cancelText: 'Continue Payment',
    );

    if (shouldLeave == true) {
      ref.read(paymentProvider.notifier).reset();
      return true;
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    final payment = ref.watch(paymentProvider);
    final isProcessing = ref.watch(processingProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final shouldPop = await _handleBackNavigation();
        if (shouldPop && context.mounted) {
          context.pop(false); // Return false to indicate cancelled payment
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.getBackgroundColor(context),
        appBar: AppBar(
          title: Text(
            _isReceiptPayment ? 'Receipt Payment' : 'Payment',
          ), // NEW: Different title
          backgroundColor: AppTheme.primaryBlue,
          foregroundColor: AppTheme.cardWhite,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              final shouldPop = await _handleBackNavigation();
              if (shouldPop && context.mounted) {
                context.pop(false);
              }
            },
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Customer Info Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.getCardColor(context),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.getBorderColor(context)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.person, color: AppTheme.primaryBlue, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Customer',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                          ),
                          Text(
                            widget.customerName,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                          // NEW: Show mobRef for receipts
                          if (_isReceiptPayment && widget.mobRef != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              'Ref: ${widget.mobRef}',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Amount Card - Updated title based on payment type
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _isNegativeInvoice
                          ? AppTheme.errorRed
                          : widget.invoiceAmount == 0
                          ? AppTheme.warningAmber
                          : AppTheme.primaryBlue,
                      _isNegativeInvoice
                          ? AppTheme.errorRed.withValues(alpha: 0.8)
                          : widget.invoiceAmount == 0
                          ? AppTheme.warningAmber.withValues(alpha: 0.8)
                          : AppTheme.primaryBlue.withValues(alpha: 0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text(
                    //   _isReceiptPayment
                    //       ? 'Outstanding Amount'
                    //       : _isNegativeInvoice
                    //       ? 'Negative Invoice'
                    //       : widget.invoiceAmount == 0
                    //       ? 'Return Invoice'
                    //       : 'Invoice Amount',
                    //   style: TextStyle(
                    //     fontSize: 14,
                    //     color: Colors.white.withValues(alpha: 0.8),
                    //   ),
                    // ),
                    Text(
                      _isReceiptPayment
                          ? 'Flexible payment allowed - pay any amount > 0'
                          : _isNegativeInvoice
                          ? 'Cannot process payment for negative amounts'
                          : widget.invoiceAmount == 0
                          ? 'This is a return-only transaction'
                          : 'Invoice Amount',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Rs.${widget.invoiceAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _isReceiptPayment
                          ? 'Full payment required - no credit allowed'
                          : _isNegativeInvoice
                          ? 'Cannot process payment for negative amounts'
                          : widget.invoiceAmount == 0
                          ? 'This is a return-only transaction'
                          : 'Auto-filled in cash field',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Show warning for negative invoices
              if (_isNegativeInvoice) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.errorRed.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.errorRed),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.block, color: AppTheme.errorRed, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Payment Not Allowed',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.errorRed,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Payments cannot be processed for negative invoice amounts. Please review the cart items and returns.',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppTheme.errorRed,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
              ],

              // Payment Methods Section (disabled for negative invoices)
              Text(
                'Payment Methods',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color:
                      _isNegativeInvoice
                          ? AppTheme.getSecondaryTextColor(context)
                          : AppTheme.getPrimaryTextColor(context),
                ),
              ),
              const SizedBox(height: 16),

              // Cash Payment
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color:
                      _isNegativeInvoice
                          ? AppTheme.getSecondaryTextColor(
                            context,
                          ).withValues(alpha: 0.1)
                          : AppTheme.getCardColor(context),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color:
                        _isNegativeInvoice
                            ? AppTheme.getSecondaryTextColor(
                              context,
                            ).withValues(alpha: 0.3)
                            : AppTheme.getBorderColor(context),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.monetization_on,
                          color:
                              _isNegativeInvoice
                                  ? AppTheme.getSecondaryTextColor(context)
                                  : AppTheme.successGreen,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Cash Payment',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color:
                                _isNegativeInvoice
                                    ? AppTheme.getSecondaryTextColor(context)
                                    : AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _cashController,
                      enabled: !_isNegativeInvoice,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d*'),
                        ),
                      ],
                      decoration: InputDecoration(
                        prefixText: 'Rs. ',
                        hintText: '0.00',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        filled: _isNegativeInvoice,
                        fillColor:
                            _isNegativeInvoice
                                ? AppTheme.getSecondaryTextColor(
                                  context,
                                ).withValues(alpha: 0.1)
                                : null,
                      ),
                      onChanged:
                          _isNegativeInvoice
                              ? null
                              : (val) => _updatePaymentAmounts(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Multiple Cheques Section
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color:
                      _isNegativeInvoice
                          ? AppTheme.getSecondaryTextColor(
                            context,
                          ).withValues(alpha: 0.1)
                          : AppTheme.getCardColor(context),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color:
                        _isNegativeInvoice
                            ? AppTheme.getSecondaryTextColor(
                              context,
                            ).withValues(alpha: 0.3)
                            : AppTheme.getBorderColor(context),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.receipt_long,
                          color:
                              _isNegativeInvoice
                                  ? AppTheme.getSecondaryTextColor(context)
                                  : AppTheme.primaryBlue,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _isReceiptPayment
                                ? 'Cheque Payments (Multiple Allowed + Mixed with Cash)'
                                : 'Cheque Payments',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color:
                                  _isNegativeInvoice
                                      ? AppTheme.getSecondaryTextColor(context)
                                      : AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                        ),
                        if (!_isNegativeInvoice) ...[
                          ElevatedButton.icon(
                            onPressed:
                                _isNegativeInvoice
                                    ? null
                                    : _showAddChequeDialog, // Remove single cheque restriction
                            icon: const Icon(Icons.add, size: 16),
                            label: const Text('Add Cheque'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  _isNegativeInvoice
                                      ? AppTheme.getSecondaryTextColor(context)
                                      : AppTheme.primaryBlue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              minimumSize: Size.zero,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Display added cheques
                    if (payment.cheques.isEmpty) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color:
                              _isNegativeInvoice
                                  ? AppTheme.getSecondaryTextColor(
                                    context,
                                  ).withValues(alpha: 0.1)
                                  : AppTheme.getSecondaryTextColor(
                                    context,
                                  ).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppTheme.getBorderColor(context),
                          ),
                        ),
                        child: Text(
                          _isNegativeInvoice
                              ? 'Cheque payment disabled for negative invoices'
                              : 'No cheques added yet. Tap "Add Cheque" to add cheque payments.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.getSecondaryTextColor(context),
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ] else ...[
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: payment.cheques.length,
                        separatorBuilder:
                            (context, index) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final cheque = payment.cheques[index];
                          return Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryBlue.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: AppTheme.primaryBlue.withValues(
                                  alpha: 0.3,
                                ),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.receipt,
                                      size: 18,
                                      color: AppTheme.primaryBlue,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Cheque ${index + 1}: ${cheque.chequeNo}',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppTheme.primaryBlue,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          onPressed:
                                              () => _showEditChequeDialog(
                                                index,
                                                cheque,
                                              ),
                                          icon: Icon(
                                            Icons.edit,
                                            size: 18,
                                            color: AppTheme.primaryBlue,
                                          ),
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                        ),
                                        const SizedBox(width: 8),
                                        IconButton(
                                          onPressed: () => _removeCheque(index),
                                          icon: Icon(
                                            Icons.delete,
                                            size: 18,
                                            color: AppTheme.errorRed,
                                          ),
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Amount: Rs.${cheque.amount.toStringAsFixed(2)}',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: AppTheme.primaryBlue,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    if (cheque.bank != null &&
                                        cheque.bank!.isNotEmpty) ...[
                                      Expanded(
                                        child: Text(
                                          'Bank: ${cheque.bank}',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: AppTheme.primaryBlue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.successGreen.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppTheme.successGreen.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          'Total Cheque Amount: Rs.${payment.totalChequeAmount.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.successGreen,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Credit Payment section - ONLY SHOW FOR INVOICES
              if (!_isReceiptPayment) ...{
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color:
                        _isNegativeInvoice
                            ? AppTheme.getSecondaryTextColor(
                              context,
                            ).withValues(alpha: 0.1)
                            : payment.creditAmount > 0
                            ? AppTheme.warningAmber.withValues(alpha: 0.1)
                            : AppTheme.getCardColor(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color:
                          _isNegativeInvoice
                              ? AppTheme.getSecondaryTextColor(
                                context,
                              ).withValues(alpha: 0.3)
                              : payment.creditAmount > 0
                              ? AppTheme.warningAmber
                              : AppTheme.getBorderColor(context),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.credit_card,
                            color:
                                _isNegativeInvoice
                                    ? AppTheme.getSecondaryTextColor(context)
                                    : payment.creditAmount > 0
                                    ? AppTheme.warningAmber
                                    : AppTheme.primaryBlue,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Credit Amount (Auto-calculated)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color:
                                  _isNegativeInvoice
                                      ? AppTheme.getSecondaryTextColor(context)
                                      : AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                          if (payment.creditAmount > 0 &&
                              !_isNegativeInvoice) ...[
                            const SizedBox(width: 8),
                            Icon(
                              Icons.warning_amber,
                              size: 18,
                              color: AppTheme.warningAmber,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          color:
                              _isNegativeInvoice
                                  ? AppTheme.getSecondaryTextColor(
                                    context,
                                  ).withValues(alpha: 0.1)
                                  : payment.creditAmount > 0
                                  ? AppTheme.warningAmber.withValues(alpha: 0.1)
                                  : AppTheme.getSecondaryTextColor(
                                    context,
                                  ).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color:
                                _isNegativeInvoice
                                    ? AppTheme.getSecondaryTextColor(
                                      context,
                                    ).withValues(alpha: 0.3)
                                    : payment.creditAmount > 0
                                    ? AppTheme.warningAmber
                                    : AppTheme.getBorderColor(context),
                          ),
                        ),
                        child: Text(
                          'Rs. ${payment.creditAmount.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color:
                                _isNegativeInvoice
                                    ? AppTheme.getSecondaryTextColor(context)
                                    : payment.creditAmount > 0
                                    ? AppTheme.warningAmber
                                    : AppTheme.getSecondaryTextColor(context),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _isNegativeInvoice
                            ? 'Credit calculation disabled for negative invoices.'
                            : payment.creditAmount > 0
                            ? 'Remaining amount will be treated as credit. Customer will pay this later.'
                            : 'Enter cash or cheque amounts above. Any remaining amount will appear here as credit.',
                        style: TextStyle(
                          fontSize: 13,
                          color:
                              _isNegativeInvoice
                                  ? AppTheme.getSecondaryTextColor(context)
                                  : payment.creditAmount > 0
                                  ? AppTheme.warningAmber
                                  : AppTheme.getSecondaryTextColor(context),
                          fontStyle:
                              _isNegativeInvoice
                                  ? FontStyle.italic
                                  : FontStyle.normal,
                          fontWeight:
                              payment.creditAmount > 0
                                  ? FontWeight.w500
                                  : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              },

              // NEW: Add remaining amount section for receipts ONLY
              if (_isReceiptPayment && !_isNegativeInvoice) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color:
                        payment.total < widget.invoiceAmount
                            ? AppTheme.warningAmber.withValues(alpha: 0.1)
                            : payment.total > widget.invoiceAmount
                            ? AppTheme.primaryBlue.withValues(alpha: 0.1)
                            : AppTheme.successGreen.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color:
                          payment.total < widget.invoiceAmount
                              ? AppTheme.warningAmber
                              : payment.total > widget.invoiceAmount
                              ? AppTheme.primaryBlue
                              : AppTheme.successGreen,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            payment.total < widget.invoiceAmount
                                ? Icons.account_balance_wallet
                                : payment.total > widget.invoiceAmount
                                ? Icons.trending_up
                                : Icons.check_circle,
                            color:
                                payment.total < widget.invoiceAmount
                                    ? AppTheme.warningAmber
                                    : payment.total > widget.invoiceAmount
                                    ? AppTheme.primaryBlue
                                    : AppTheme.successGreen,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              payment.total < widget.invoiceAmount
                                  ? 'Remaining Amount'
                                  : payment.total > widget.invoiceAmount
                                  ? 'Overpayment Amount'
                                  : 'Payment Status',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                          ),
                          if (payment.total < widget.invoiceAmount) ...[
                            const SizedBox(width: 8),
                            Icon(
                              Icons.info_outline,
                              size: 18,
                              color: AppTheme.warningAmber,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Show payment breakdown for mixed payments
                      if (payment.cashAmount > 0 &&
                          payment.cheques.isNotEmpty) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppTheme.primaryBlue),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Mixed Payment Breakdown:',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.primaryBlue,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Cash:',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppTheme.getPrimaryTextColor(
                                        context,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Rs.${payment.cashAmount.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: AppTheme.getPrimaryTextColor(
                                        context,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Cheques (${payment.cheques.length}):',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppTheme.getPrimaryTextColor(
                                        context,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Rs.${payment.totalChequeAmount.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: AppTheme.getPrimaryTextColor(
                                        context,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          color:
                              payment.total < widget.invoiceAmount
                                  ? AppTheme.warningAmber.withValues(alpha: 0.1)
                                  : payment.total > widget.invoiceAmount
                                  ? AppTheme.primaryBlue.withValues(alpha: 0.1)
                                  : AppTheme.successGreen.withValues(
                                    alpha: 0.1,
                                  ),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color:
                                payment.total < widget.invoiceAmount
                                    ? AppTheme.warningAmber
                                    : payment.total > widget.invoiceAmount
                                    ? AppTheme.primaryBlue
                                    : AppTheme.successGreen,
                          ),
                        ),
                        child: Column(
                          children: [
                            if (payment.total < widget.invoiceAmount) ...[
                              // Show remaining amount
                              Text(
                                'Rs. ${(widget.invoiceAmount - payment.total).toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.warningAmber,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ] else if (payment.total >
                                widget.invoiceAmount) ...[
                              // Show overpayment amount
                              Text(
                                'Rs. ${(payment.total - widget.invoiceAmount).toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primaryBlue,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ] else ...[
                              // Show full payment
                              Text(
                                'Fully Paid',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.successGreen,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        payment.total < widget.invoiceAmount
                            ? 'Customer still owes this amount.'
                            : payment.total > widget.invoiceAmount
                            ? 'Customer paid more than required. This excess will be recorded as overpayment.'
                            : 'Full payment received. Receipt will be completed successfully.',
                        style: TextStyle(
                          fontSize: 13,
                          color:
                              payment.total < widget.invoiceAmount
                                  ? AppTheme.warningAmber
                                  : payment.total > widget.invoiceAmount
                                  ? AppTheme.primaryBlue
                                  : AppTheme.successGreen,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Payment Summary (only show if not negative invoice)
              if (!_isNegativeInvoice) ...[
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color:
                        payment.total > 0
                            ? AppTheme.successGreen.withValues(alpha: 0.1)
                            : AppTheme.errorRed.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color:
                          payment.total > 0
                              ? AppTheme.successGreen
                              : AppTheme.errorRed,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    children: [
                      // Individual payment breakdown
                      if (payment.cashAmount > 0) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Cash:',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                            Text(
                              'Rs.${payment.cashAmount.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                      ],
                      if (payment.totalChequeAmount > 0) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Cheques (${payment.cheques.length}):',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                            Text(
                              'Rs.${payment.totalChequeAmount.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                      ],
                      // ONLY show credit for invoices, NOT receipts
                      if (!_isReceiptPayment && payment.creditAmount > 0) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Credit:',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppTheme.warningAmber,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Rs.${payment.creditAmount.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppTheme.warningAmber,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                      ],

                      if (payment.cashAmount > 0 ||
                          payment.totalChequeAmount > 0 ||
                          (!_isReceiptPayment && payment.creditAmount > 0))
                        const Divider(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Payment:',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                          Text(
                            'Rs.${payment.total.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color:
                                  payment.total > 0
                                      ? AppTheme.successGreen
                                      : AppTheme.errorRed,
                            ),
                          ),
                        ],
                      ),

                      // Show remaining/overpayment info for receipts
                      if (_isReceiptPayment && payment.total > 0) ...[
                        const SizedBox(height: 8),
                        if (payment.total < widget.invoiceAmount) ...[
                          Text(
                            'Remaining: Rs.${(widget.invoiceAmount - payment.total).toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppTheme.warningAmber,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ] else if (payment.total > widget.invoiceAmount) ...[
                          Text(
                            'Overpayment: Rs.${(payment.total - widget.invoiceAmount).toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppTheme.primaryBlue,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ] else ...[
                          Text(
                            'Fully Paid',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppTheme.successGreen,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ],
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 40),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(20),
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
                  child: OutlinedButton(
                    onPressed:
                        isProcessing
                            ? null
                            : () async {
                              final shouldPop = await _handleBackNavigation();
                              if (shouldPop && context.mounted) {
                                context.pop(false);
                              }
                            },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Cancel', style: TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed:
                        (_isPaymentValid &&
                                !isProcessing &&
                                !_isNegativeInvoice)
                            ? _handlePaymentConfirmation
                            : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          _isNegativeInvoice
                              ? AppTheme.getSecondaryTextColor(context)
                              : _isReceiptPayment
                              ? AppTheme.primaryBlue
                              : _hasCreditAmount
                              ? AppTheme.warningAmber
                              : AppTheme.successGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child:
                        isProcessing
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
                            : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (_hasCreditAmount &&
                                    !_isNegativeInvoice &&
                                    !_isReceiptPayment) ...[
                                  const Icon(Icons.warning_amber, size: 20),
                                  const SizedBox(width: 8),
                                ] else if (_isNegativeInvoice) ...[
                                  const Icon(Icons.block, size: 20),
                                  const SizedBox(width: 8),
                                ],

                                Text(
                                  _isNegativeInvoice
                                      ? 'Cannot Process'
                                      : _isReceiptPayment
                                      ? payment.total > widget.invoiceAmount
                                          ? 'Confirm Overpayment'
                                          : payment.total < widget.invoiceAmount
                                          ? 'Confirm Partial Payment'
                                          : 'Confirm Receipt'
                                      : _hasCreditAmount
                                      ? 'Confirm with Credit'
                                      : 'Confirm Payment',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
