import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:mobile_sales_app/business_logic/models/customer_visit.dart';
import 'package:mobile_sales_app/business_logic/providers/visit_provider.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
// import 'package:mobile_sales_app/core/services/location_service.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/custom_button.dart';
import 'package:mobile_sales_app/ui/widgets/custom_textfield.dart';

final selectedReasonProvider = StateProvider<VisitReason?>((ref) => null);
final otherReasonTextProvider = StateProvider<String>((ref) => '');

class CustomerVisitDialog extends ConsumerStatefulWidget {
  final String customerCode;
  final String customerName;

  const CustomerVisitDialog({
    super.key,
    required this.customerCode,
    required this.customerName,
  });

  @override
  ConsumerState<CustomerVisitDialog> createState() =>
      _CustomerVisitDialogState();
}

class _CustomerVisitDialogState extends ConsumerState<CustomerVisitDialog> {
  late TextEditingController _otherController;

  @override
  void initState() {
    super.initState();
    _otherController = TextEditingController();
  }

  @override
  void dispose() {
    _otherController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visitState = ref.watch(customerVisitProvider);
    final selectedReason = ref.watch(selectedReasonProvider);
    final otherReasonText = ref.watch(otherReasonTextProvider);

    return Dialog(
      backgroundColor: AppTheme.getCardColor(context),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.location_on,
                      color: AppTheme.primaryBlue,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mark Visit',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                        Text(
                          widget.customerName,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.close,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Location Status
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.accentOrange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppTheme.accentOrange.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.gps_fixed,
                      color: AppTheme.accentOrange,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Location access granted - visit will include GPS coordinates',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.accentOrange,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Visit Reason Selection
              Text(
                'Visit Reason',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.getPrimaryTextColor(context),
                ),
              ),
              const SizedBox(height: 12),

              // Reason Options
              ...VisitReason.values.map(
                (reason) => Container(
                  margin: const EdgeInsets.only(bottom: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color:
                          selectedReason == reason
                              ? AppTheme.primaryBlue
                              : AppTheme.getSecondaryTextColor(context)
                                  .withValues(alpha: 0.3),
                      width: selectedReason == reason ? 2 : 1,
                    ),
                    color:
                        selectedReason == reason
                            ? AppTheme.primaryBlue.withValues(alpha: 0.05)
                            : Colors.transparent,
                  ),
                  child: RadioListTile<VisitReason>(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                    dense: true,
                    visualDensity: VisualDensity.compact,
                    title: Text(
                      reason.displayName,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.getPrimaryTextColor(context),
                        fontWeight: selectedReason == reason
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                    value: reason,
                    groupValue: selectedReason,
                    onChanged: (value) {
                      ref.read(selectedReasonProvider.notifier).state = value;
                      // Clear controller when switching away from "Other"
                      if (value != VisitReason.other) {
                        _otherController.clear();
                        ref.read(otherReasonTextProvider.notifier).state = '';
                      }
                    },
                    activeColor: AppTheme.primaryBlue,
                  ),
                ),
              ),

              // Other reason text field
              if (selectedReason == VisitReason.other) ...[
                const SizedBox(height: 12),
                CustomTextfield(
                  controller: _otherController,
                  labelText: 'Specify reason',
                  hintText: 'Enter specific reason...',
                  maxline: 3,
                  onChanged: (val) {
                    ref.read(otherReasonTextProvider.notifier).state = val;
                  },
                ),
              ],

              const SizedBox(height: 24),

              // Error Display
              if (visitState.error != null) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.errorRed.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppTheme.errorRed.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: AppTheme.errorRed,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          visitState.error!,
                          style: TextStyle(
                            color: AppTheme.errorRed,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      label: 'Cancel',
                      style: ButtonType.outlined,
                      isDisabled: visitState.isLoading,
                      onPressed: () => Navigator.pop(context),
                      textColor: AppTheme.primaryBlue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomButton(
                      label: visitState.isLoading ? 'Saving...' : 'Mark Visit',
                      style: ButtonType.filled,
                      isDisabled:
                          visitState.isLoading ||
                          selectedReason == null ||
                          (selectedReason == VisitReason.other &&
                              otherReasonText.trim().isEmpty),
                      onPressed: () async {
                        if (selectedReason != null) {
                          await ref
                            .read(customerVisitProvider.notifier)
                            .createVisitWithApiFallback(
                              customerCode: widget.customerCode,
                              customerName: widget.customerName,
                              reason: selectedReason,
                              reasonOther: selectedReason == VisitReason.other ? otherReasonText.trim() : null,
                            );
                          if (context.mounted && visitState.error == null) {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Visit recorded'),
                                backgroundColor: AppTheme.successGreen,
                              ),
                            );
                          }
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
