import 'package:flutter/material.dart';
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
                Icons.monetization_on,
                color: isNegativeInvoice
                    ? AppTheme.getSecondaryTextColor(context)
                    : AppTheme.successGreen,
              ),
              const SizedBox(width: 12),
              Text(
                'Cash Payment',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isNegativeInvoice
                      ? AppTheme.getSecondaryTextColor(context)
                      : AppTheme.getPrimaryTextColor(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: cashController,
            enabled: !isNegativeInvoice,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
            ],
            decoration: InputDecoration(
              prefixText: 'Rs. ',
              hintText: '0.00',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              filled: isNegativeInvoice,
              fillColor: isNegativeInvoice
                  ? AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.1)
                  : null,
            ),
            onChanged: isNegativeInvoice ? null : (val) => onChanged(),
          ),
        ],
      ),
    );
  }
}
