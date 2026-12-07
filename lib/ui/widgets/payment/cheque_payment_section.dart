import 'package:flutter/material.dart';
import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/business_logic/models/payment.dart';
// import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';

class ChequePaymentSection extends StatelessWidget {
  final bool isNegativeInvoice;
  final bool isReceiptPayment;
  final PaymentData payment;
  final VoidCallback onAddCheque;
  final Function(int, ChequeDetailsData) onEditCheque;
  final Function(int) onRemoveCheque;

  const ChequePaymentSection({
    super.key,
    required this.isNegativeInvoice,
    required this.isReceiptPayment,
    required this.payment,
    required this.onAddCheque,
    required this.onEditCheque,
    required this.onRemoveCheque,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isNegativeInvoice
            ? AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.1)
            : AppTheme.getCardColor(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isNegativeInvoice
              ? AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.3)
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
                color: isNegativeInvoice
                    ? AppTheme.getSecondaryTextColor(context)
                    : AppTheme.primaryBlue,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  isReceiptPayment
                      ? 'Cheque Payments (Multiple Allowed + Mixed with Cash)'
                      : 'Cheque Payments',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isNegativeInvoice
                        ? AppTheme.getSecondaryTextColor(context)
                        : AppTheme.getPrimaryTextColor(context),
                  ),
                ),
              ),
              if (!isNegativeInvoice) ...[
                ElevatedButton.icon(
                  onPressed: onAddCheque,
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('Add Cheque'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                color: AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.getBorderColor(context)),
              ),
              child: Text(
                isNegativeInvoice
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
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final cheque = payment.cheques[index];
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppTheme.primaryBlue.withValues(alpha: 0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.receipt, size: 18, color: AppTheme.primaryBlue),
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
                                onPressed: () => onEditCheque(index, cheque),
                                icon: Icon(Icons.edit, size: 18, color: AppTheme.primaryBlue),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                onPressed: () => onRemoveCheque(index),
                                icon: Icon(Icons.delete, size: 18, color: AppTheme.errorRed),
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
                          if (cheque.bank != null && cheque.bank!.isNotEmpty) ...[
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
                border: Border.all(color: AppTheme.successGreen.withValues(alpha: 0.3)),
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
    );
  }
}
