// import 'package:material_ui/material_ui.dart';
// import 'package:flutter/services.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';

// class CashPaymentSection extends StatelessWidget {
//   final bool isNegativeInvoice;
//   final TextEditingController cashController;
//   final VoidCallback onChanged;

//   const CashPaymentSection({
//     super.key,
//     required this.isNegativeInvoice,
//     required this.cashController,
//     required this.onChanged,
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
//                 Icons.monetization_on,
//                 color: isNegativeInvoice
//                     ? AppTheme.getSecondaryTextColor(context)
//                     : AppTheme.successGreen,
//               ),
//               const SizedBox(width: 12),
//               Text(
//                 'Cash Payment',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: isNegativeInvoice
//                       ? AppTheme.getSecondaryTextColor(context)
//                       : AppTheme.getPrimaryTextColor(context),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           TextField(
//             controller: cashController,
//             enabled: !isNegativeInvoice,
//             keyboardType: const TextInputType.numberWithOptions(decimal: true),
//             inputFormatters: [
//               FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
//             ],
//             decoration: InputDecoration(
//               prefixText: 'Rs. ',
//               hintText: '0.00',
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               filled: isNegativeInvoice,
//               fillColor: isNegativeInvoice
//                   ? AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.1)
//                   : null,
//             ),
//             onChanged: isNegativeInvoice ? null : (val) => onChanged(),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class CashPaymentSection extends StatelessWidget {
  final bool isNegativeInvoice;
  final TextEditingController cashController;
  final VoidCallback onChanged;

  const CashPaymentSection({
    super.key,
    required this.isNegativeInvoice,
    required this.cashController,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final successColor = AppTheme.getSuccessColor(context);
    final secondaryText = AppTheme.getSecondaryTextColor(context);
    final iconAccent = isNegativeInvoice ? secondaryText : successColor;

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
                  Icons.payments_outlined,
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
                      'Cash Payment',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: isNegativeInvoice
                            ? secondaryText
                            : AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    Text(
                      isNegativeInvoice
                          ? 'Disabled for negative invoices'
                          : 'Enter cash collected from customer',
                      style: TextStyle(fontSize: 11.5, color: secondaryText),
                    ),
                  ],
                ),
              ),
              if (!isNegativeInvoice && cashController.text.isNotEmpty)
                TextButton(
                  onPressed: () {
                    cashController.clear();
                    onChanged();
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: secondaryText,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'Clear',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: cashController,
            enabled: !isNegativeInvoice,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
            ],
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
              color: isNegativeInvoice
                  ? secondaryText
                  : AppTheme.getPrimaryTextColor(context),
            ),
            decoration: InputDecoration(
              prefixText: 'Rs. ',
              prefixStyle: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: secondaryText,
              ),
              hintText: '0.00',
              hintStyle: TextStyle(
                color: AppTheme.getTertiaryTextColor(context),
              ),
              filled: true,
              fillColor: AppTheme.getSurfaceColor(context),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                borderSide: BorderSide(color: AppTheme.getBorderColor(context)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                borderSide: BorderSide(color: AppTheme.getBorderColor(context)),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                borderSide: BorderSide(color: AppTheme.getBorderColor(context)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                borderSide: BorderSide(
                  color: AppTheme.getPrimaryColor(context),
                  width: 1.5,
                ),
              ),
            ),
            onChanged: isNegativeInvoice ? null : (_) => onChanged(),
          ),
        ],
      ),
    );
  }
}
