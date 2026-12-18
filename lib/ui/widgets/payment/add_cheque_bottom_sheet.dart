// import 'package:material_ui/material_ui.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:mobile_sales_app/business_logic/models/bank_data.dart';
// import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';
// import 'package:mobile_sales_app/core/constants/app_constants.dart';
// import 'package:mobile_sales_app/business_logic/providers/bank_provider.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/ui/widgets/custom_searchable_dropdown.dart';

// // Cheque form state providers
// final selectedBankProvider = StateProvider<Bankdata?>((ref) => null);
// final selectedBranchProvider = StateProvider<Bankdata?>((ref) => null);
// final selectedDateProvider = StateProvider<DateTime>((ref) => DateTime.now());

// class AddChequeBottomSheet extends ConsumerStatefulWidget {
//   final ChequeDetailsData? initialCheque;
//   final Function(ChequeDetailsData) onChequeAdded;
//   final PaymentType paymentType;

//   const AddChequeBottomSheet({
//     super.key,
//     this.initialCheque,
//     required this.onChequeAdded,
//     required this.paymentType,
//   });

//   @override
//   ConsumerState<AddChequeBottomSheet> createState() => _AddChequeBottomSheetState();
// }

// class _AddChequeBottomSheetState extends ConsumerState<AddChequeBottomSheet> {
//   final TextEditingController _amountController = TextEditingController();
//   final TextEditingController _chequeNoController = TextEditingController();
//   final TextEditingController _accountNoController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       ref.read(selectedBankProvider.notifier).state = null;
//       ref.read(selectedBranchProvider.notifier).state = null;
//       ref.read(selectedDateProvider.notifier).state = DateTime.now();

//       if (widget.initialCheque != null) {
//         final cheque = widget.initialCheque!;
//         _amountController.text = cheque.amount.toStringAsFixed(2);
//         _chequeNoController.text = cheque.chequeNo;
//         _accountNoController.text = cheque.accountNo ?? '';
//         ref.read(selectedDateProvider.notifier).state = cheque.chequeDate ?? DateTime.now();

//         final bankState = ref.read(bankProvider);
//         final selectedBank = bankState.banks.where((b) => b.name == cheque.bank).firstOrNull;
//         ref.read(selectedBankProvider.notifier).state = selectedBank;

//         if (selectedBank != null) {
//           final selectedBranch = bankState.banks
//               .where((b) => b.code == selectedBank.code && b.branchName == cheque.branch)
//               .firstOrNull;
//           ref.read(selectedBranchProvider.notifier).state = selectedBranch;
//         }
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _amountController.dispose();
//     _chequeNoController.dispose();
//     _accountNoController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final bankState = ref.watch(bankProvider);
//     final selectedBank = ref.watch(selectedBankProvider);
//     final selectedBranch = ref.watch(selectedBranchProvider);
//     final selectedDate = ref.watch(selectedDateProvider);

//     final uniqueBanks = <String, Bankdata>{};
//     for (final bank in bankState.banks) {
//       uniqueBanks[bank.code] = bank;
//     }
//     final banks = uniqueBanks.values.toList();

//     final branches = selectedBank != null
//         ? bankState.banks.where((b) => b.code == selectedBank.code).toList()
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
//         initialChildSize: 0.9,
//         minChildSize: 0.5,
//         maxChildSize: 0.95,
//         expand: false,
//         builder: (context, scrollController) {
//           return Column(
//             children: [
//               Container(
//                 margin: const EdgeInsets.only(top: 8),
//                 width: 40,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.3),
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.all(20),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         widget.initialCheque == null ? 'Add Cheque' : 'Edit Cheque',
//                         style: TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: AppTheme.getPrimaryTextColor(context),
//                         ),
//                       ),
//                     ),
//                     IconButton(
//                       onPressed: () => Navigator.of(context).pop(),
//                       icon: Icon(
//                         Icons.close,
//                         color: AppTheme.getSecondaryTextColor(context),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 child: SingleChildScrollView(
//                   controller: scrollController,
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   child: Column(
//                     children: [
//                       TextField(
//                         controller: _amountController,
//                         keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                         inputFormatters: [
//                           FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
//                         ],
//                         decoration: const InputDecoration(
//                           labelText: 'Amount',
//                           prefixText: 'Rs. ',
//                           border: OutlineInputBorder(),
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//                       TextField(
//                         controller: _chequeNoController,
//                         decoration: const InputDecoration(
//                           labelText: 'Cheque Number',
//                           border: OutlineInputBorder(),
//                         ),
//                         keyboardType: TextInputType.number,
//                       ),
//                       const SizedBox(height: 16),
//                       CustomSearchableDropdown<Bankdata>(
//                         labelText: 'Select Bank',
//                         hintText: 'Choose a bank',
//                         items: banks,
//                         value: selectedBank,
//                         itemToString: (bank) => bank.name,
//                         onChanged: (bank) {
//                           ref.read(selectedBankProvider.notifier).state = bank;
//                           ref.read(selectedBranchProvider.notifier).state = null;
//                         },
//                         isSearchEnabled: true,
//                         searchHintText: 'Search banks...',
//                         maxHeight: 200,
//                       ),
//                       const SizedBox(height: 16),
//                       if (selectedBank != null && branches.isNotEmpty) ...[
//                         CustomSearchableDropdown<Bankdata>(
//                           labelText: 'Select Branch',
//                           hintText: 'Choose a branch',
//                           items: branches,
//                           value: selectedBranch,
//                           itemToString: (branch) => '${branch.branchName} (${branch.branchCode})',
//                           onChanged: (branch) {
//                             ref.read(selectedBranchProvider.notifier).state = branch;
//                           },
//                           isSearchEnabled: true,
//                           searchHintText: 'Search branches...',
//                           maxHeight: 200,
//                         ),
//                         const SizedBox(height: 16),
//                       ],
//                       TextField(
//                         controller: _accountNoController,
//                         decoration: const InputDecoration(
//                           labelText: 'Account Number',
//                           border: OutlineInputBorder(),
//                         ),
//                         keyboardType: TextInputType.number,
//                       ),
//                       const SizedBox(height: 16),
//                       Container(
//                         decoration: BoxDecoration(
//                           border: Border.all(
//                             color: AppTheme.getBorderColor(context),
//                           ),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: ListTile(
//                           title: const Text('Cheque Date'),
//                           subtitle: Text('${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'),
//                           trailing: const Icon(Icons.calendar_today),
//                           onTap: () async {
//                             final date = await showDatePicker(
//                               context: context,
//                               initialDate: selectedDate,
//                               firstDate: DateTime(2020),
//                               lastDate: DateTime.now().add(const Duration(days: 365)),
//                             );
//                             if (date != null) {
//                               ref.read(selectedDateProvider.notifier).state = date;
//                             }
//                           },
//                         ),
//                       ),
//                       const SizedBox(height: 32),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: AppTheme.getCardColor(context),
//                   border: Border(
//                     top: BorderSide(
//                       color: AppTheme.getBorderColor(context),
//                       width: 1,
//                     ),
//                   ),
//                 ),
//                 child: SafeArea(
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: OutlinedButton(
//                           onPressed: () => Navigator.of(context).pop(),
//                           style: OutlinedButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: const Text('Cancel', style: TextStyle(fontSize: 16)),
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       Expanded(
//                         flex: 2,
//                         child: ElevatedButton(
//                           onPressed: () {
//                             final amount = double.tryParse(_amountController.text) ?? 0;
//                             final chequeNo = _chequeNoController.text.trim();

//                             if (amount <= 0) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(content: Text('Please enter a valid amount')),
//                               );
//                               return;
//                             }

//                             if (chequeNo.isEmpty) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(content: Text('Please enter the cheque number')),
//                               );
//                               return;
//                             }

//                             final cheque = ChequeDetailsData(
//                               chequeNo: chequeNo,
//                               amount: amount,
//                               bank: selectedBank?.code,
//                               branch: selectedBranch?.branchCode,
//                               accountNo: _accountNoController.text.trim().isNotEmpty ? _accountNoController.text.trim() : null,
//                               chequeDate: selectedDate,
//                               type: widget.paymentType.name.toString(),
//                             );

//                             widget.onChequeAdded(cheque);
//                             Navigator.of(context).pop();
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: AppTheme.primaryBlue,
//                             foregroundColor: Colors.white,
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: Text(
//                             widget.initialCheque == null ? 'Add Cheque' : 'Update Cheque',
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/bank_data.dart';
import 'package:mobile_sales_app/business_logic/models/cheque_details.dart';
import 'package:mobile_sales_app/business_logic/providers/bank_provider.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/custom_searchable_dropdown.dart';

// Cheque form state providers
final selectedBankProvider = StateProvider<Bankdata?>((ref) => null);
final selectedBranchProvider = StateProvider<Bankdata?>((ref) => null);
final selectedDateProvider = StateProvider<DateTime>((ref) => DateTime.now());

class AddChequeBottomSheet extends ConsumerStatefulWidget {
  final ChequeDetailsData? initialCheque;
  final Function(ChequeDetailsData) onChequeAdded;
  final PaymentType paymentType;

  const AddChequeBottomSheet({
    super.key,
    this.initialCheque,
    required this.onChequeAdded,
    required this.paymentType,
  });

  @override
  ConsumerState<AddChequeBottomSheet> createState() =>
      _AddChequeBottomSheetState();
}

class _AddChequeBottomSheetState extends ConsumerState<AddChequeBottomSheet> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _chequeNoController = TextEditingController();
  final TextEditingController _accountNoController = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(selectedBankProvider.notifier).state = null;
      ref.read(selectedBranchProvider.notifier).state = null;
      ref.read(selectedDateProvider.notifier).state = DateTime.now();

      if (widget.initialCheque != null) {
        final cheque = widget.initialCheque!;
        _amountController.text = cheque.amount.toStringAsFixed(2);
        _chequeNoController.text = cheque.chequeNo;
        _accountNoController.text = cheque.accountNo ?? '';
        ref.read(selectedDateProvider.notifier).state =
            cheque.chequeDate ?? DateTime.now();

        final bankState = ref.read(bankProvider);
        final selectedBank = bankState.banks
            .where((b) => b.code == cheque.bank || b.name == cheque.bank)
            .firstOrNull;
        ref.read(selectedBankProvider.notifier).state = selectedBank;

        if (selectedBank != null) {
          final selectedBranch = bankState.banks
              .where(
                (b) =>
                    b.code == selectedBank.code &&
                    (b.branchCode == cheque.branch ||
                        b.branchName == cheque.branch),
              )
              .firstOrNull;
          ref.read(selectedBranchProvider.notifier).state = selectedBranch;
        }
      }
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _chequeNoController.dispose();
    _accountNoController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  InputDecoration _buildFieldDecoration(
    BuildContext context, {
    required String label,
    required String hint,
    String? prefixText,
    IconData? prefixIcon,
  }) {
    final primary = AppTheme.getPrimaryColor(context);
    final secondaryText = AppTheme.getSecondaryTextColor(context);

    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixText: prefixText,
      prefixStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: secondaryText,
      ),
      prefixIcon: prefixIcon != null
          ? Icon(prefixIcon, size: 19, color: secondaryText)
          : null,
      labelStyle: TextStyle(color: secondaryText, fontSize: 13.5),
      hintStyle: TextStyle(color: AppTheme.getTertiaryTextColor(context)),
      filled: true,
      fillColor: AppTheme.getSurfaceColor(context),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        borderSide: BorderSide(color: AppTheme.getBorderColor(context)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        borderSide: BorderSide(color: AppTheme.getBorderColor(context)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        borderSide: BorderSide(color: primary, width: 1.5),
      ),
    );
  }

  void _handleSave() {
    final amount = double.tryParse(_amountController.text) ?? 0;
    final chequeNo = _chequeNoController.text.trim();
    final selectedBank = ref.read(selectedBankProvider);
    final selectedBranch = ref.read(selectedBranchProvider);
    final selectedDate = ref.read(selectedDateProvider);

    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please enter a valid cheque amount'),
          backgroundColor: AppTheme.getErrorColor(context),
        ),
      );
      return;
    }

    if (chequeNo.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please enter the cheque number'),
          backgroundColor: AppTheme.getErrorColor(context),
        ),
      );
      return;
    }

    final cheque = ChequeDetailsData(
      chequeNo: chequeNo,
      amount: amount,
      bank: selectedBank?.code,
      branch: selectedBranch?.branchCode,
      accountNo: _accountNoController.text.trim().isNotEmpty
          ? _accountNoController.text.trim()
          : null,
      chequeDate: selectedDate,
      type: widget.paymentType.name.toString(),
    );

    widget.onChequeAdded(cheque);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bankState = ref.watch(bankProvider);
    final selectedBank = ref.watch(selectedBankProvider);
    final selectedBranch = ref.watch(selectedBranchProvider);
    final selectedDate = ref.watch(selectedDateProvider);

    final primary = AppTheme.getPrimaryColor(context);
    final actionPrimary = AppTheme.getPrimaryActionColor(context);
    final isEditing = widget.initialCheque != null;

    final uniqueBanks = <String, Bankdata>{};
    for (final bank in bankState.banks) {
      uniqueBanks[bank.code] = bank;
    }
    final banks = uniqueBanks.values.toList();

    final branches = selectedBank != null
        ? bankState.banks.where((b) => b.code == selectedBank.code).toList()
        : <Bankdata>[];

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.getCardColor(context),
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppTheme.radiusSheet),
          ),
        ),
        child: DraggableScrollableSheet(
          initialChildSize: 0.86,
          minChildSize: 0.5,
          maxChildSize: 0.94,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              children: [
                // Drag Handle
                const SizedBox(height: 10),
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.getBorderColor(context),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 12, 12),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: AppTheme.getTonalIconDecoration(
                          context,
                          primary,
                          radius: AppTheme.radiusSm,
                        ),
                        child: Icon(
                          Icons.receipt_long_outlined,
                          color: primary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isEditing ? 'Edit Cheque' : 'Add Cheque',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.2,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                            Text(
                              'Enter cheque amount, bank & maturity date',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: Icon(
                          Icons.close_rounded,
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: AppTheme.getBorderColor(context)),

                // Scrollable Form Fields
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: _amountController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'^\d*\.?\d*'),
                            ),
                          ],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                          decoration: _buildFieldDecoration(
                            context,
                            label: 'Cheque Amount',
                            hint: '0.00',
                            prefixText: 'Rs. ',
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _chequeNoController,
                          keyboardType: TextInputType.number,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                          decoration: _buildFieldDecoration(
                            context,
                            label: 'Cheque Number',
                            hint: 'Enter 6-digit cheque number',
                            prefixIcon: Icons.tag_rounded,
                          ),
                        ),
                        const SizedBox(height: 14),
                        CustomSearchableDropdown<Bankdata>(
                          labelText: 'Bank',
                          hintText: 'Choose a bank',
                          items: banks,
                          value: selectedBank,
                          itemToString: (bank) => bank.name,
                          onChanged: (bank) {
                            ref.read(selectedBankProvider.notifier).state =
                                bank;
                            ref.read(selectedBranchProvider.notifier).state =
                                null;
                          },
                          isSearchEnabled: true,
                          searchHintText: 'Search banks...',
                          maxHeight: 200,
                        ),
                        const SizedBox(height: 14),
                        if (selectedBank != null && branches.isNotEmpty) ...[
                          CustomSearchableDropdown<Bankdata>(
                            labelText: 'Branch',
                            hintText: 'Choose a branch',
                            items: branches,
                            value: selectedBranch,
                            itemToString: (branch) =>
                                '${branch.branchName} (${branch.branchCode})',
                            onChanged: (branch) {
                              ref.read(selectedBranchProvider.notifier).state =
                                  branch;
                            },
                            isSearchEnabled: true,
                            searchHintText: 'Search branches...',
                            maxHeight: 200,
                          ),
                          const SizedBox(height: 14),
                        ],
                        TextField(
                          controller: _accountNoController,
                          keyboardType: TextInputType.number,
                          style: TextStyle(
                            fontSize: 15,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                          decoration: _buildFieldDecoration(
                            context,
                            label: 'Account Number (Optional)',
                            hint: 'Enter customer account number',
                            prefixIcon: Icons.account_balance_outlined,
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Tappable Cheque Date Picker Card
                        Material(
                          color: AppTheme.getSurfaceColor(context),
                          borderRadius: BorderRadius.circular(
                            AppTheme.radiusMd,
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusMd,
                            ),
                            onTap: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: selectedDate,
                                firstDate: DateTime(2020),
                                lastDate: DateTime.now().add(
                                  const Duration(days: 365),
                                ),
                              );
                              if (date != null) {
                                ref.read(selectedDateProvider.notifier).state =
                                    date;
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  AppTheme.radiusMd,
                                ),
                                border: Border.all(
                                  color: AppTheme.getBorderColor(context),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 36,
                                    height: 36,
                                    decoration: AppTheme.getTonalIconDecoration(
                                      context,
                                      primary,
                                      radius: 8,
                                    ),
                                    child: Icon(
                                      Icons.calendar_today_outlined,
                                      size: 17,
                                      color: primary,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Cheque Date',
                                          style: TextStyle(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w500,
                                            color:
                                                AppTheme.getSecondaryTextColor(
                                                  context,
                                                ),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          _formatDate(selectedDate),
                                          style: TextStyle(
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.w700,
                                            fontFeatures: const [
                                              FontFeature.tabularFigures(),
                                            ],
                                            color: AppTheme.getPrimaryTextColor(
                                              context,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    'Change',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Sticky Bottom Action Bar
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                  decoration: BoxDecoration(
                    color: AppTheme.getCardColor(context),
                    border: Border(
                      top: BorderSide(
                        color: AppTheme.getBorderColor(context),
                        width: 1,
                      ),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppTheme.getSecondaryTextColor(
                                context,
                              ),
                              side: BorderSide(
                                color: AppTheme.getBorderColor(context),
                                width: 1.2,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppTheme.radiusMd,
                                ),
                              ),
                            ),
                            child: const Text(
                              'Cancel',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: ElevatedButton(
                            onPressed: _handleSave,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: actionPrimary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppTheme.radiusMd,
                                ),
                              ),
                            ),
                            child: Text(
                              isEditing ? 'Update Cheque' : 'Add Cheque',
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
