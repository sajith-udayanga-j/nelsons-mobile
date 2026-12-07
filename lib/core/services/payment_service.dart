import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
// import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/receipt_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/receipt_template_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/reports_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/core/services/location_service.dart';
import 'package:mobile_sales_app/core/services/receipt_debud_service.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class PaymentService {
  final WidgetRef ref;
  final BuildContext context;
  final PaymentType paymentType;
  final String customerId;
  final String customerName;
  final double invoiceAmount;
  final String? mobRef;

  PaymentService({
    required this.ref,
    required this.context,
    required this.paymentType,
    required this.customerId,
    required this.customerName,
    required this.invoiceAmount,
    this.mobRef,
  });

  bool get isReceiptPayment => paymentType == PaymentType.receipt;
  bool get isNegativeInvoice => invoiceAmount < 0;

  Future<void> handlePaymentConfirmation(StateProvider<bool> processingProvider) async {
    final isProcessing = ref.read(processingProvider);
    if (isProcessing) return;

    ref.read(processingProvider.notifier).state = true;

    try {
      if (isNegativeInvoice) {
        await AppDialogs.showError(
          context: context,
          title: 'Invalid Invoice',
          message: 'Cannot process payment for negative invoice amount.',
        );
        return;
      }

      final payment = ref.read(paymentProvider);

      if (isReceiptPayment) {
        if (payment.total <= 0) {
          await AppDialogs.showError(
            context: context,
            title: 'No Payment Amount',
            message: 'Please enter a payment amount greater than 0.',
          );
          return;
        }

        if (payment.total < invoiceAmount) {
          final remainingAmount = invoiceAmount - payment.total;
          final shouldProceed = await AppDialogs.showConfirm(
            context: context,
            title: 'Partial Payment Confirmation',
            message: 'You are making a partial payment of Rs.${payment.total.toStringAsFixed(2)}. Remaining amount: Rs.${remainingAmount.toStringAsFixed(2)}. Do you want to proceed?',
            confirmText: 'Yes, Proceed',
            cancelText: 'Adjust Amount',
          );
          if (shouldProceed != true) return;
        }

        if (payment.total > invoiceAmount) {
          final overpayment = payment.total - invoiceAmount;
          if (!context.mounted) return;
          final shouldProceed = await AppDialogs.showConfirm(
            context: context,
            title: 'Overpayment Confirmation',
            message: 'Customer is paying Rs.${overpayment.toStringAsFixed(2)} more than the outstanding amount. This excess will be recorded as overpayment. Do you want to proceed?',
            confirmText: 'Yes, Proceed',
            cancelText: 'Adjust Amount',
          );
          if (shouldProceed != true) return;
        }

        final hasCash = payment.cashAmount > 0;
        final hasCheques = payment.cheques.isNotEmpty;
        if (hasCash && hasCheques) {
          if (!context.mounted) return;
          final shouldProceed = await AppDialogs.showConfirm(
            context: context,
            title: 'Mixed Payment Confirmation',
            message: 'Customer is paying Rs.${payment.cashAmount.toStringAsFixed(2)} by cash and Rs.${payment.totalChequeAmount.toStringAsFixed(2)} by cheques (${payment.cheques.length} cheque${payment.cheques.length > 1 ? 's' : ''}). Total: Rs.${payment.total.toStringAsFixed(2)}. Do you want to proceed?',
            confirmText: 'Yes, Proceed',
            cancelText: 'Review Payment',
          );
          if (shouldProceed != true) return;
        }
      }

      // Validate cheques
      for (int i = 0; i < payment.cheques.length; i++) {
        final cheque = payment.cheques[i];
        if (cheque.chequeNo.isEmpty) {
          if (!context.mounted) return;
          await AppDialogs.showError(
            context: context,
            title: 'Missing Information',
            message: 'Please enter the cheque number for cheque ${i + 1}.',
          );
          return;
        }
        if (cheque.amount <= 0) {
          if (!context.mounted) return;
          await AppDialogs.showError(
            context: context,
            title: 'Invalid Amount',
            message: 'Please enter a valid amount for cheque ${i + 1}.',
          );
          return;
        }
      }

      if (isReceiptPayment) {
        await _saveReceipt();
      } else {
        await _saveInvoiceAndPayment();
      }

      if (context.mounted) {
        if (isReceiptPayment) {
          context.go(RouteNames.receipt);
        } else {
          context.go(RouteNames.customer);
        }
      }
    } catch (e) {
      if (context.mounted) {
        await AppDialogs.showError(
          context: context,
          title: 'Payment Error',
          message: 'Failed to process payment: ${e.toString()}',
        );
      }
    } finally {
      ref.read(processingProvider.notifier).state = false;
    }
  }

  Future<void> _saveReceipt() async {
    try {
      final payment = ref.read(paymentProvider);
      final receiptRepo = ref.read(receiptRepositoryProvider);
      final location = await LocationService().getCurrentLocation();

      final savedData = await receiptRepo.saveReceipt(
        customerId: customerId,
        customerName: customerName,
        mobRef: mobRef ?? '',
        cashAmount: payment.cashAmount,
        cheques: payment.cheques,
        outstandingAmount: invoiceAmount,
        paidAmount: payment.total,
        latitude: location?.latitude ?? 0.0,
        longitude: location?.longitude ?? 0.0,
      );

      if (mobRef != null) {
        notifyPaymentUpdate(mobRef!);
      }

      await ref.read(receiptTemplateProvider.notifier).generateCollectionReceipt(
        receiptNo: int.parse(savedData['receiptNo'].toString()),
        customerId: customerId,
        payment: payment,
      );

      final receiptTemplate = ref.read(receiptTemplateProvider).generatedReceipt;
      if (receiptTemplate != null) {
        ReceiptDebugService.printReceiptDebug(receiptTemplate, 'COLLECTION');
        await _showReceiptPreview(receiptTemplate);
      }

      if (context.mounted) {
        final remainingAmount =
            double.tryParse(savedData['remainingAmount']?.toString() ?? '') ??
            0.0;
        final isPartialPayment = savedData['isPartialPayment'] == true;
        final isOverpayment = savedData['isOverpayment'] == true;
        final isMixedPayment = savedData['isMixedPayment'] == true;
        final cashAmount =
            double.tryParse(savedData['cashAmount']?.toString() ?? '') ?? 0.0;
        final chequeAmount =
            double.tryParse(savedData['chequeAmount']?.toString() ?? '') ?? 0.0;
        final chequeCount =
            int.tryParse(savedData['chequeCount']?.toString() ?? '') ?? 0;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Receipt payment completed successfully!',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text('Receipt No: ${savedData['receiptNo']}', style: const TextStyle(fontSize: 14, color: Colors.white)),
                Text('Nno: ${savedData['nno']}', style: const TextStyle(fontSize: 14, color: Colors.white)),
                Text('Pay Type: ${savedData['payType']}', style: const TextStyle(fontSize: 14, color: Colors.white)),
                Text('Customer: $customerName', style: const TextStyle(fontSize: 14, color: Colors.white)),
                const SizedBox(height: 4),

                if (isMixedPayment) ...[
                  const Text('Payment Breakdown:', style: TextStyle(fontSize: 14, color: Colors.yellow, fontWeight: FontWeight.w600)),
                  Text('• Cash: Rs.${cashAmount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 13, color: Colors.white)),
                  Text('• Cheques ($chequeCount): Rs.${chequeAmount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 13, color: Colors.white)),
                ] else if (savedData['payType'] == 'CASH') ...[
                  Text('Cash Payment: Rs.${cashAmount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 14, color: Colors.white)),
                ] else if (savedData['payType'] == 'CHEQUE') ...[
                  Text('Cheque Payment ($chequeCount): Rs.${chequeAmount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 14, color: Colors.white)),
                ],

                const SizedBox(height: 4),
                Text('Outstanding: Rs.${invoiceAmount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 14, color: Colors.white)),
                Text('Total Paid: Rs.${payment.total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
                
                if (isPartialPayment) ...[
                  Text('Remaining: Rs.${remainingAmount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.yellow)),
                ] else if (isOverpayment) ...[
                  Text('Overpayment: Rs.${remainingAmount.abs().toStringAsFixed(2)}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.yellow)),
                ],
              ],
            ),
            backgroundColor: AppTheme.successGreen,
            duration: const Duration(seconds: 8),
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        );
      }
      ref.read(paymentProvider.notifier).reset();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _saveInvoiceAndPayment() async {
    try {
      final payment = ref.read(paymentProvider);
      final salesState = ref.read(salesProvider);
      final paymentRepo = ref.read(paymentRepositoryProvider);
      final numberService = ref.read(numberGeneratorServiceProvider);

      final numbers = await numberService.generateSalesAndInvoiceNumbers();

      ref.read(paymentProvider.notifier).setInvoiceAndSalesNumbers(
        invoiceNo: numbers['invoiceNo']!,
        salesNo: numbers['salesNo']!,
      );

      final location = await LocationService().getCurrentLocation();

      final savedNumbers = await paymentRepo.saveInvoiceAndPayment(
        payment: payment,
        salesState: salesState,
        latitude: location?.latitude ?? 0.0,
        longitude: location?.longitude ?? 0.0,
        customerCode: customerId,
      );

      await paymentRepo.confirmPayment(
        salesNo: savedNumbers['salesNo']!,
        invoiceNo: savedNumbers['invoiceNo']!,
      );

      try {
        final dayEndRepo = ref.read(dayEndRepositoryProvider);
        final salesNoStr = savedNumbers['salesNo'].toString();
        final realtimeSuccess = await dayEndRepo.uploadSingleSale(salesNoStr, (status) {});
        
        if (realtimeSuccess && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Realtime sync completed for sale $salesNoStr'),
              backgroundColor: AppTheme.successGreen,
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Realtime sync failed (will upload on day end). Error: ${e.toString()}'),
              backgroundColor: AppTheme.warningAmber,
            ),
          );
        }
      }

      await ref.read(receiptTemplateProvider.notifier).generateSalesReceipt(
        salesNo: savedNumbers['salesNo']!,
        invoiceNo: savedNumbers['invoiceNo']!,
        customerCode: customerId,
        payment: payment,
      );

      final receiptTemplate = ref.read(receiptTemplateProvider).generatedReceipt;
      if (receiptTemplate != null) {
        ReceiptDebugService.printReceiptDebug(receiptTemplate, 'SALES');
        await _showReceiptPreview(receiptTemplate);
      }

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Payment completed successfully!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 4),
              Text('Invoice: ${savedNumbers['invoiceNo']}', style: const TextStyle(fontSize: 14, color: Colors.white)),
              Text('Sales: ${savedNumbers['salesNo']}', style: const TextStyle(fontSize: 14, color: Colors.white)),
              Text('Customer: $customerName', style: const TextStyle(fontSize: 14, color: Colors.white)),
              Text('Amount: Rs.${salesState.finalAmount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
            ],
          ),
          backgroundColor: AppTheme.successGreen,
          duration: const Duration(seconds: 5),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
      
      ref.read(salesProvider.notifier).clearAllSalesData();
      ref.read(paymentProvider.notifier).reset();
      ref.invalidate(stockInHandProvider);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _showReceiptPreview(String receiptTemplate) async {
    ref.read(receiptTemplateProvider.notifier).printReceiptToTerminal();

    if (!context.mounted) return;

    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Receipt Preview'),
        content: SingleChildScrollView(
          child: Text(receiptTemplate, style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          Consumer(
            builder: (context, ref, child) {
              final templateState = ref.watch(receiptTemplateProvider);
              final isLoading = templateState.isLoading;

              return ElevatedButton(
                onPressed: isLoading ? null : () async {
                  final success = await ref.read(receiptTemplateProvider.notifier).simulatePrintReceipt();
                  if (success && context.mounted) {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Row(
                          children: [
                            const Icon(Icons.check_circle, color: Colors.white),
                            const SizedBox(width: 8),
                            const Text('Receipt sent to Bluetooth printer successfully!'),
                          ],
                        ),
                        backgroundColor: AppTheme.successGreen,
                        duration: const Duration(seconds: 3),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    );
                  } else if (context.mounted) {
                    final error = templateState.error ?? 'Print failed';
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Row(
                          children: [
                            const Icon(Icons.error, color: Colors.white),
                            const SizedBox(width: 8),
                            Expanded(child: Text(error)),
                          ],
                        ),
                        backgroundColor: AppTheme.errorRed,
                        duration: const Duration(seconds: 4),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.white,
                ),
                child: isLoading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)))
                    : const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.print, size: 18),
                          SizedBox(width: 4),
                          Text('Print'),
                        ],
                      ),
              );
            },
          ),
        ],
      ),
    );
  }
}
