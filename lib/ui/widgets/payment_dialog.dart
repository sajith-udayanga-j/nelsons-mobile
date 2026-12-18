// import 'package:material_ui/material_ui.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:mobile_sales_app/business_logic/models/bank_data.dart';
// import 'package:mobile_sales_app/business_logic/providers/bank_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
// import 'package:mobile_sales_app/ui/widgets/custom_searchable_dropdown.dart';

// class PaymentBottomSheet extends ConsumerStatefulWidget {
//   final double invoiceAmount;
//   final String customerName;
//   final VoidCallback onPaymentConfirmed;

//   const PaymentBottomSheet({
//     super.key,
//     required this.invoiceAmount,
//     required this.customerName,
//     required this.onPaymentConfirmed,
//   });

//   @override
//   ConsumerState<PaymentBottomSheet> createState() => _PaymentBottomSheetState();
// }

// class _PaymentBottomSheetState extends ConsumerState<PaymentBottomSheet> {
//   final TextEditingController _cashController = TextEditingController();
//   final TextEditingController _chequeController = TextEditingController();
//   final TextEditingController _chequeNoController = TextEditingController();
//   final TextEditingController _accountNoController = TextEditingController(); // Add this
  
//   Bankdata? _selectedBank; 
//   Bankdata? _selectedBranch;

//   bool get _isPaymentValid {
//     final payment = ref.read(paymentProvider);
//     return payment.total >= widget.invoiceAmount;
//   }

//   bool get _hasCreditAmount {
//     final payment = ref.read(paymentProvider);
//     return payment.creditAmount > 0;
//   }

//   double get _remainingAmount {
//     final cashAmount = double.tryParse(_cashController.text) ?? 0;
//     final chequeAmount = double.tryParse(_chequeController.text) ?? 0;
//     return (widget.invoiceAmount - cashAmount - chequeAmount).clamp(0, double.infinity);
//   }

//   @override
//   void dispose() {
//     _cashController.dispose();
//     _chequeController.dispose();
//     _chequeNoController.dispose();
//     _accountNoController.dispose(); // Add this
//     super.dispose();
//   }

//   void _updatePaymentAmounts() {
//     final cashAmount = double.tryParse(_cashController.text) ?? 0;
//     final chequeAmount = double.tryParse(_chequeController.text) ?? 0;
//     final creditAmount = (widget.invoiceAmount - cashAmount - chequeAmount).clamp(0, double.infinity);

//     ref.read(paymentProvider.notifier).updateCash(cashAmount);
//     ref.read(paymentProvider.notifier).updateCheque(chequeAmount);
//     ref.read(paymentProvider.notifier).updateCredit(creditAmount.toDouble());
//   }

//   void _onBankSelected(Bankdata? bank) {
//     setState(() {
//       _selectedBank = bank;
//       _selectedBranch = null; // Reset branch selection
//     });

//     // Update payment provider with bank details
//     final payment = ref.read(paymentProvider);
//     ref.read(paymentProvider.notifier).updateCheque(
//       payment.chequeAmount,
//       bank: bank?.name,
//       bankCode: bank?.code,
//       branchCode: null, // Reset branch code
//       accountNo: _accountNoController.text.isNotEmpty ? _accountNoController.text : null,
//     );
//   }

//   void _onBranchSelected(Bankdata? branch) {
//     setState(() {
//       _selectedBranch = branch;
//     });

//     // Update payment provider with branch details
//     final payment = ref.read(paymentProvider);
//     ref.read(paymentProvider.notifier).updateCheque(
//       payment.chequeAmount,
//       bank: _selectedBank?.name,
//       bankCode: _selectedBank?.code,
//       branchCode: branch?.branchCode,
//       accountNo: _accountNoController.text.isNotEmpty ? _accountNoController.text : null,
//     );
//   }

//   void _onAccountNoChanged(String accountNo) {
//     final payment = ref.read(paymentProvider);
//     ref.read(paymentProvider.notifier).updateCheque(
//       payment.chequeAmount,
//       accountNo: accountNo.isNotEmpty ? accountNo : null,
//     );
//   }

//   Future<void> _handlePaymentConfirmation() async {
//     // Check if credit amount exists and show confirmation
//     if (_hasCreditAmount) {
//       final shouldProceed = await AppDialogs.showConfirm(
//         context: context,
//         title: 'Credit Payment Confirmation',
//         message: 'This invoice includes Rs.${ref.read(paymentProvider).creditAmount.toStringAsFixed(2)} as credit amount. The customer will need to pay this amount later. Do you want to proceed?',
//         confirmText: 'Yes, Proceed',
//         cancelText: 'Cancel',
//       );

//       if (shouldProceed != true) return;
//     }

//     // Proceed with payment
//     widget.onPaymentConfirmed();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final payment = ref.watch(paymentProvider);
//     final bankState = ref.watch(bankProvider);

//     // Get unique banks (group by bank code/name)
//     final uniqueBanks = <String, Bankdata>{};
//     for (final bank in bankState.banks) {
//       uniqueBanks[bank.code] = bank;
//     }
//     final banks = uniqueBanks.values.toList();

//     // Get branches for selected bank
//     final branches = _selectedBank != null 
//         ? bankState.banks.where((b) => b.code == _selectedBank!.code).toList()
//         : <Bankdata>[];

//     return Container(
//       decoration: BoxDecoration(
//         color: AppTheme.getCardColor(context),
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(20),
//           topRight: Radius.circular(20),
//         ),
//       ),
//       child: DraggableScrollableSheet(
//         initialChildSize: 0.8,
//         minChildSize: 0.6,
//         maxChildSize: 0.95,
//         expand: false,
//         builder: (context, scrollController) => SingleChildScrollView(
//           controller: scrollController,
//           child: Padding(
//             padding: EdgeInsets.only(
//               left: 20,
//               right: 20,
//               top: 20,
//               bottom: MediaQuery.of(context).viewInsets.bottom + 20,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Handle
//                 Center(
//                   child: Container(
//                     width: 40,
//                     height: 4,
//                     decoration: BoxDecoration(
//                       color: AppTheme.getSecondaryTextColor(context),
//                       borderRadius: BorderRadius.circular(2),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 // Header
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.payment,
//                       color: AppTheme.primaryBlue,
//                       size: 28,
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Payment',
//                             style: TextStyle(
//                               fontSize: 24,
//                               fontWeight: FontWeight.bold,
//                               color: AppTheme.getPrimaryTextColor(context),
//                             ),
//                           ),
//                           Text(
//                             widget.customerName,
//                             style: TextStyle(
//                               fontSize: 16,
//                               color: AppTheme.getSecondaryTextColor(context),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 24),

//                 // Invoice Amount Card
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         widget.invoiceAmount == 0 ? AppTheme.warningAmber : AppTheme.primaryBlue,
//                         widget.invoiceAmount == 0 
//                             ? AppTheme.warningAmber.withOpacity(0.8) 
//                             : AppTheme.primaryBlue.withOpacity(0.8),
//                       ],
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         widget.invoiceAmount == 0 ? 'Return Invoice' : 'Invoice Amount',
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.white.withOpacity(0.8),
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'Rs.${widget.invoiceAmount.toStringAsFixed(2)}',
//                         style: const TextStyle(
//                           fontSize: 28,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       if (widget.invoiceAmount == 0) ...[
//                         const SizedBox(height: 4),
//                         Text(
//                           'This is a return-only transaction',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.white.withOpacity(0.8),
//                           ),
//                         ),
//                       ],
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 24),

//                 // Payment Methods
//                 Text(
//                   'Payment Methods',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: AppTheme.getPrimaryTextColor(context),
//                   ),
//                 ),
//                 const SizedBox(height: 16),

//                 // Cash Payment
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: AppTheme.getSurfaceColor(context),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(color: AppTheme.getBorderColor(context)),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Icon(Icons.monetization_on, color: AppTheme.successGreen),
//                           const SizedBox(width: 8),
//                           Text(
//                             'Cash Payment',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                               color: AppTheme.getPrimaryTextColor(context),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 12),
//                       TextField(
//                         controller: _cashController,
//                         keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                         inputFormatters: [
//                           FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
//                         ],
//                         decoration: InputDecoration(
//                           prefixText: 'Rs. ',
//                           hintText: '0.00',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         onChanged: (val) {
//                           _updatePaymentAmounts();
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 16),

//                 // Cheque Payment
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: AppTheme.getSurfaceColor(context),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(color: AppTheme.getBorderColor(context)),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Icon(Icons.receipt_long, color: AppTheme.primaryBlue),
//                           const SizedBox(width: 8),
//                           Text(
//                             'Cheque Payment',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                               color: AppTheme.getPrimaryTextColor(context),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 12),
//                       TextField(
//                         controller: _chequeController,
//                         keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                         inputFormatters: [
//                           FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
//                         ],
//                         decoration: InputDecoration(
//                           prefixText: 'Rs. ',
//                           hintText: '0.00',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         onChanged: (val) {
//                           _updatePaymentAmounts();
//                         },
//                       ),

//                       // Cheque Details (show only if cheque amount > 0)
//                       if (payment.chequeAmount > 0) ...[
//                         const SizedBox(height: 16),
//                         Text(
//                           'Cheque Details',
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             color: AppTheme.getPrimaryTextColor(context),
//                           ),
//                         ),
//                         const SizedBox(height: 12),

//                         // Cheque Number
//                         TextField(
//                           controller: _chequeNoController,
//                           decoration: InputDecoration(
//                             labelText: 'Cheque Number',
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                           onChanged: (val) => ref.read(paymentProvider.notifier).updateCheque(
//                             payment.chequeAmount,
//                             chequeNo: val,
//                           ),
//                         ),
//                         const SizedBox(height: 12),

//                         // Bank Selection
//                         CustomSearchableDropdown<Bankdata>(
//                           labelText: 'Select Bank',
//                           hintText: 'Choose a bank',
//                           items: banks,
//                           value: _selectedBank,
//                           itemToString: (bank) => bank.name,
//                           onChanged: _onBankSelected,
//                           isSearchEnabled: true,
//                           searchHintText: 'Search banks...',
//                           maxHeight: 200, // Reduced height for dialog
//                         ),
//                         const SizedBox(height: 12),

//                         // Branch Selection (only show if bank is selected)
//                         if (_selectedBank != null && branches.isNotEmpty) ...[
//                           CustomSearchableDropdown<Bankdata>(
//                             labelText: 'Select Branch',
//                             hintText: 'Choose a branch',
//                             items: branches,
//                             value: _selectedBranch,
//                             itemToString: (branch) => '${branch.branchName} (${branch.branchCode})',
//                             onChanged: _onBranchSelected,
//                             isSearchEnabled: true,
//                             searchHintText: 'Search branches...',
//                             maxHeight: 200,
//                           ),
//                           const SizedBox(height: 12),
//                         ],

//                         // Account Number
//                         TextField(
//                           controller: _accountNoController,
//                           decoration: InputDecoration(
//                             labelText: 'Account Number',
//                             hintText: 'Enter account number',
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                           onChanged: _onAccountNoChanged,
//                         ),

//                         // Show selected bank/branch info
//                         if (_selectedBank != null) ...[
//                           const SizedBox(height: 12),
//                           Container(
//                             padding: const EdgeInsets.all(8),
//                             decoration: BoxDecoration(
//                               color: AppTheme.primaryBlue.withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(6),
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Icon(
//                                       Icons.account_balance,
//                                       size: 16,
//                                       color: AppTheme.primaryBlue,
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Expanded(
//                                       child: Text(
//                                         'Bank: ${_selectedBank!.name}',
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           color: AppTheme.primaryBlue,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 if (_selectedBranch != null) ...[
//                                   const SizedBox(height: 4),
//                                   Row(
//                                     children: [
//                                       Icon(
//                                         Icons.location_on,
//                                         size: 16,
//                                         color: AppTheme.primaryBlue,
//                                       ),
//                                       const SizedBox(width: 8),
//                                       Expanded(
//                                         child: Text(
//                                           'Branch: ${_selectedBranch!.branchName} (${_selectedBranch!.branchCode})',
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             color: AppTheme.primaryBlue,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ],
//                             ),
//                           ),
//                         ],
//                       ],
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 16),

//                 // Credit Payment (Read-only, auto-calculated)
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: payment.creditAmount > 0 
//                         ? AppTheme.warningAmber.withOpacity(0.1)
//                         : AppTheme.getSurfaceColor(context),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(
//                       color: payment.creditAmount > 0 
//                           ? AppTheme.warningAmber 
//                           : AppTheme.getBorderColor(context),
//                     ),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Icon(
//                             Icons.credit_card,
//                             color: payment.creditAmount > 0 
//                                 ? AppTheme.warningAmber 
//                                 : AppTheme.primaryBlue,
//                           ),
//                           const SizedBox(width: 8),
//                           Text(
//                             'Credit Amount (Auto-calculated)',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                               color: AppTheme.getPrimaryTextColor(context),
//                             ),
//                           ),
//                           if (payment.creditAmount > 0) ...[
//                             const SizedBox(width: 8),
//                             Icon(
//                               Icons.warning_amber,
//                               size: 16,
//                               color: AppTheme.warningAmber,
//                             ),
//                           ],
//                         ],
//                       ),
//                       const SizedBox(height: 12),
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
//                         decoration: BoxDecoration(
//                           color: payment.creditAmount > 0 
//                               ? AppTheme.warningAmber.withOpacity(0.1)
//                               : AppTheme.getSecondaryTextColor(context).withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(
//                             color: payment.creditAmount > 0 
//                                 ? AppTheme.warningAmber 
//                                 : AppTheme.getBorderColor(context),
//                           ),
//                         ),
//                         child: Text(
//                           'Rs. ${payment.creditAmount.toStringAsFixed(2)}',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: payment.creditAmount > 0 
//                                 ? AppTheme.warningAmber 
//                                 : AppTheme.getSecondaryTextColor(context),
//                           ),
//                         ),
//                       ),
//                       if (payment.creditAmount > 0) ...[
//                         const SizedBox(height: 8),
//                         Container(
//                           padding: const EdgeInsets.all(8),
//                           decoration: BoxDecoration(
//                             color: AppTheme.warningAmber.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           child: Row(
//                             children: [
//                               Icon(
//                                 Icons.info_outline,
//                                 size: 16,
//                                 color: AppTheme.warningAmber,
//                               ),
//                               const SizedBox(width: 8),
//                               Expanded(
//                                 child: Text(
//                                   'Remaining amount will be treated as credit. Customer will pay this later.',
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: AppTheme.warningAmber,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ] else ...[
//                         const SizedBox(height: 8),
//                         Text(
//                           'Enter cash or cheque amounts above. Any remaining amount will appear here as credit.',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: AppTheme.getSecondaryTextColor(context),
//                             fontStyle: FontStyle.italic,
//                           ),
//                         ),
//                       ],
//                     ],
//                   ),
//                 ),

//                 // Payment Summary
//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: payment.total >= widget.invoiceAmount 
//                         ? AppTheme.successGreen.withOpacity(0.1)
//                         : AppTheme.errorRed.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(
//                       color: payment.total >= widget.invoiceAmount 
//                           ? AppTheme.successGreen
//                           : AppTheme.errorRed,
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       // Individual payment breakdown
//                       if (payment.cashAmount > 0) ...[
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'Cash:',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: AppTheme.getSecondaryTextColor(context),
//                               ),
//                             ),
//                             Text(
//                               'Rs.${payment.cashAmount.toStringAsFixed(2)}',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: AppTheme.getPrimaryTextColor(context),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 4),
//                       ],
//                       if (payment.chequeAmount > 0) ...[
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'Cheque:',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: AppTheme.getSecondaryTextColor(context),
//                               ),
//                             ),
//                             Text(
//                               'Rs.${payment.chequeAmount.toStringAsFixed(2)}',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: AppTheme.getPrimaryTextColor(context),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 4),
//                       ],
//                       if (payment.creditAmount > 0) ...[
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'Credit:',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: AppTheme.warningAmber,
//                               ),
//                             ),
//                             Text(
//                               'Rs.${payment.creditAmount.toStringAsFixed(2)}',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: AppTheme.warningAmber,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 8),
//                       ],
                      
//                       if (payment.cashAmount > 0 || payment.chequeAmount > 0 || payment.creditAmount > 0)
//                         const Divider(height: 16),
                      
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             'Total Payment:',
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                               color: AppTheme.getPrimaryTextColor(context),
//                             ),
//                           ),
//                           Text(
//                             'Rs.${payment.total.toStringAsFixed(2)}',
//                             style: TextStyle(
//                               fontSize: 24,
//                               fontWeight: FontWeight.bold,
//                               color: payment.total >= widget.invoiceAmount 
//                                   ? AppTheme.successGreen 
//                                   : AppTheme.errorRed,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 32),

//                 // Action Buttons
//                 Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () => Navigator.of(context).pop(),
//                         style: OutlinedButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(vertical: 18),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         child: const Text(
//                           'Cancel',
//                           style: TextStyle(fontSize: 16),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 16),
//                     Expanded(
//                       flex: 2,
//                       child: ElevatedButton(
//                         onPressed: _isPaymentValid ? _handlePaymentConfirmation : null,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: _hasCreditAmount 
//                               ? AppTheme.warningAmber 
//                               : AppTheme.successGreen,
//                           foregroundColor: Colors.white,
//                           padding: const EdgeInsets.symmetric(vertical: 18),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             if (_hasCreditAmount) ...[
//                               const Icon(Icons.warning_amber, size: 18),
//                               const SizedBox(width: 8),
//                             ],
//                             Text(
//                               _hasCreditAmount ? 'Confirm with Credit' : 'Confirm Payment',
//                               style: const TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
