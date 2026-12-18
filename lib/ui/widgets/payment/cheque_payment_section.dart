// import 'package:material_ui/material_ui.dart';
// import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/business_logic/models/payment.dart';
// // import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';

// class ChequePaymentSection extends StatelessWidget {
//   final bool isNegativeInvoice;
//   final bool isReceiptPayment;
//   final PaymentData payment;
//   final VoidCallback onAddCheque;
//   final Function(int, ChequeDetailsData) onEditCheque;
//   final Function(int) onRemoveCheque;

//   const ChequePaymentSection({
//     super.key,
//     required this.isNegativeInvoice,
//     required this.isReceiptPayment,
//     required this.payment,
//     required this.onAddCheque,
//     required this.onEditCheque,
//     required this.onRemoveCheque,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: isNegativeInvoice
//             ? AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.1)
//             : AppTheme.getCardColor(context),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: isNegativeInvoice
//               ? AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.3)
//               : AppTheme.getBorderColor(context),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(
//                 Icons.receipt_long,
//                 color: isNegativeInvoice
//                     ? AppTheme.getSecondaryTextColor(context)
//                     : AppTheme.primaryBlue,
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Text(
//                   isReceiptPayment
//                       ? 'Cheque Payments (Multiple Allowed + Mixed with Cash)'
//                       : 'Cheque Payments',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: isNegativeInvoice
//                         ? AppTheme.getSecondaryTextColor(context)
//                         : AppTheme.getPrimaryTextColor(context),
//                   ),
//                 ),
//               ),
//               if (!isNegativeInvoice) ...[
//                 ElevatedButton.icon(
//                   onPressed: onAddCheque,
//                   icon: const Icon(Icons.add, size: 16),
//                   label: const Text('Add Cheque'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppTheme.primaryBlue,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                     minimumSize: Size.zero,
//                   ),
//                 ),
//               ],
//             ],
//           ),
//           const SizedBox(height: 12),

//           // Display added cheques
//           if (payment.cheques.isEmpty) ...[
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(vertical: 20),
//               decoration: BoxDecoration(
//                 color: AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.1),
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: AppTheme.getBorderColor(context)),
//               ),
//               child: Text(
//                 isNegativeInvoice
//                     ? 'Cheque payment disabled for negative invoices'
//                     : 'No cheques added yet. Tap "Add Cheque" to add cheque payments.',
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: AppTheme.getSecondaryTextColor(context),
//                   fontStyle: FontStyle.italic,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ] else ...[
//             ListView.separated(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               itemCount: payment.cheques.length,
//               separatorBuilder: (context, index) => const SizedBox(height: 12),
//               itemBuilder: (context, index) {
//                 final cheque = payment.cheques[index];
//                 return Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: AppTheme.primaryBlue.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.circular(8),
//                     border: Border.all(color: AppTheme.primaryBlue.withValues(alpha: 0.3)),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Icon(Icons.receipt, size: 18, color: AppTheme.primaryBlue),
//                           const SizedBox(width: 8),
//                           Expanded(
//                             child: Text(
//                               'Cheque ${index + 1}: ${cheque.chequeNo}',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                                 color: AppTheme.primaryBlue,
//                               ),
//                             ),
//                           ),
//                           Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               IconButton(
//                                 onPressed: () => onEditCheque(index, cheque),
//                                 icon: Icon(Icons.edit, size: 18, color: AppTheme.primaryBlue),
//                                 padding: EdgeInsets.zero,
//                                 constraints: const BoxConstraints(),
//                               ),
//                               const SizedBox(width: 8),
//                               IconButton(
//                                 onPressed: () => onRemoveCheque(index),
//                                 icon: Icon(Icons.delete, size: 18, color: AppTheme.errorRed),
//                                 padding: EdgeInsets.zero,
//                                 constraints: const BoxConstraints(),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 8),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: Text(
//                               'Amount: Rs.${cheque.amount.toStringAsFixed(2)}',
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 color: AppTheme.primaryBlue,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                           if (cheque.bank != null && cheque.bank!.isNotEmpty) ...[
//                             Expanded(
//                               child: Text(
//                                 'Bank: ${cheque.bank}',
//                                 style: TextStyle(
//                                   fontSize: 13,
//                                   color: AppTheme.primaryBlue,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ],
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//             const SizedBox(height: 12),
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: AppTheme.successGreen.withValues(alpha: 0.1),
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: AppTheme.successGreen.withValues(alpha: 0.3)),
//               ),
//               child: Text(
//                 'Total Cheque Amount: Rs.${payment.totalChequeAmount.toStringAsFixed(2)}',
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: AppTheme.successGreen,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';
import 'package:mobile_sales_app/business_logic/models/payment.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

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

  String _formatCurrency(double amount) => 'Rs. ${amount.toStringAsFixed(2)}';

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  @override
  Widget build(BuildContext context) {
    final primary = AppTheme.getPrimaryColor(context);
    final actionPrimary = AppTheme.getPrimaryActionColor(context);
    final successColor = AppTheme.getSuccessColor(context);
    final errorColor = AppTheme.getErrorColor(context);
    final secondaryText = AppTheme.getSecondaryTextColor(context);
    final iconAccent = isNegativeInvoice ? secondaryText : primary;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.getCardDecoration(context).copyWith(
        color: isNegativeInvoice
            ? AppTheme.getSurfaceColor(context)
            : AppTheme.getCardColor(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: AppTheme.getTonalIconDecoration(
                  context,
                  iconAccent,
                  radius: AppTheme.radiusSm,
                ),
                child: Icon(
                  Icons.receipt_long_outlined,
                  size: 18,
                  color: iconAccent,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cheque Payments',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: isNegativeInvoice
                            ? secondaryText
                            : AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    Text(
                      isReceiptPayment
                          ? 'Multiple cheques & mixed cash supported'
                          : 'Add one or more customer cheques',
                      style: TextStyle(fontSize: 11.5, color: secondaryText),
                    ),
                  ],
                ),
              ),
              if (!isNegativeInvoice) ...[
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: onAddCheque,
                  icon: const Icon(Icons.add_rounded, size: 16),
                  label: const Text(
                    'Add',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: actionPrimary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),

          // Empty State or Cheque Rows
          if (payment.cheques.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: AppTheme.getSurfaceColor(context),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                border: Border.all(color: AppTheme.getBorderColor(context)),
              ),
              child: Text(
                isNegativeInvoice
                    ? 'Cheque payments are disabled for negative invoices.'
                    : 'No cheques added yet. Tap "Add" to record cheque details.',
                style: TextStyle(fontSize: 12.5, color: secondaryText),
                textAlign: TextAlign.center,
              ),
            )
          else ...[
            Container(
              decoration: BoxDecoration(
                color: AppTheme.getSurfaceColor(context),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                border: Border.all(color: AppTheme.getBorderColor(context)),
              ),
              child: Column(
                children: [
                  for (var i = 0; i < payment.cheques.length; i++) ...[
                    if (i > 0)
                      Divider(
                        height: 1,
                        indent: 14,
                        endIndent: 14,
                        color: AppTheme.getBorderColor(context),
                      ),
                    _buildChequeItemRow(
                      context,
                      index: i,
                      cheque: payment.cheques[i],
                      primary: primary,
                      errorColor: errorColor,
                      secondaryText: secondaryText,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: successColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                border: Border.all(color: successColor.withValues(alpha: 0.25)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Cheques (${payment.cheques.length})',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                  Text(
                    _formatCurrency(payment.totalChequeAmount),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      fontFeatures: const [FontFeature.tabularFigures()],
                      color: successColor,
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

  Widget _buildChequeItemRow(
    BuildContext context, {
    required int index,
    required ChequeDetailsData cheque,
    required Color primary,
    required Color errorColor,
    required Color secondaryText,
  }) {
    final metaParts = <String>[];
    if (cheque.bank != null && cheque.bank!.isNotEmpty) {
      metaParts.add('Bank: ${cheque.bank}');
    }
    if (cheque.chequeDate != null) {
      metaParts.add(_formatDate(cheque.chequeDate!));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: AppTheme.getTonalIconDecoration(
              context,
              primary,
              radius: 8,
            ),
            child: Center(
              child: Text(
                '#${index + 1}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'No. ${cheque.chequeNo}',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  metaParts.isNotEmpty
                      ? metaParts.join(' • ')
                      : 'Cheque payment',
                  style: TextStyle(fontSize: 11.5, color: secondaryText),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            _formatCurrency(cheque.amount),
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
              color: primary,
            ),
          ),
          const SizedBox(width: 6),
          IconButton(
            tooltip: 'Edit Cheque',
            onPressed: () => onEditCheque(index, cheque),
            icon: Icon(Icons.edit_outlined, size: 18, color: primary),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            style: IconButton.styleFrom(
              backgroundColor: primary.withValues(alpha: 0.08),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            tooltip: 'Remove Cheque',
            onPressed: () => onRemoveCheque(index),
            icon: Icon(
              Icons.delete_outline_rounded,
              size: 18,
              color: errorColor,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            style: IconButton.styleFrom(
              backgroundColor: errorColor.withValues(alpha: 0.08),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
