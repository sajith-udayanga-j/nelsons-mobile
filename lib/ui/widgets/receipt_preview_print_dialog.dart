// // import 'package:material_ui/material_ui.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:mobile_sales_app/business_logic/providers/printer_provider.dart';
// // import 'package:mobile_sales_app/business_logic/providers/receipt_template_provider.dart';
// // import 'package:mobile_sales_app/theme/apptheme.dart';
// // import 'package:mobile_sales_app/ui/widgets/bluetooth_printer_setup_sheet.dart';

// // class ReceiptPreviewPrintDialog extends ConsumerWidget {
// //   final String receiptPreview;
// //   final bool defaultDuplicate;

// //   const ReceiptPreviewPrintDialog({
// //     super.key,
// //     required this.receiptPreview,
// //     this.defaultDuplicate = false,
// //   });

// //   static Future<void> show(
// //     BuildContext context, {
// //     required String receiptPreview,
// //     bool defaultDuplicate = false,
// //   }) {
// //     return showDialog<void>(
// //       context: context,
// //       barrierDismissible: false,
// //       builder:
// //           (_) => ReceiptPreviewPrintDialog(
// //             receiptPreview: receiptPreview,
// //             defaultDuplicate: defaultDuplicate,
// //           ),
// //     );
// //   }

// //   Future<void> _handlePrint(
// //     BuildContext context,
// //     WidgetRef ref, {
// //     required bool isDuplicate,
// //   }) async {
// //     final printerState = ref.read(printerProvider);

// //     if (!printerState.hasSavedPrinter) {
// //       await BluetoothPrinterSetupSheet.show(context);
// //       if (!context.mounted) return;
// //       if (!ref.read(printerProvider).hasSavedPrinter) {
// //         return;
// //       }
// //     }

// //     final success = await ref
// //         .read(receiptTemplateProvider.notifier)
// //         .printCurrentReceipt(isDuplicate: isDuplicate);

// //     if (!context.mounted) return;

// //     if (success) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Row(
// //             children: [
// //               const Icon(Icons.check_circle, color: Colors.white),
// //               const SizedBox(width: 8),
// //               Expanded(
// //                 child: Text(
// //                   isDuplicate
// //                       ? 'Duplicate copy sent to Bluetooth printer!'
// //                       : 'Receipt sent to Bluetooth printer successfully!',
// //                 ),
// //               ),
// //             ],
// //           ),
// //           backgroundColor: AppTheme.successGreen,
// //           duration: const Duration(seconds: 3),
// //           behavior: SnackBarBehavior.floating,
// //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //         ),
// //       );
// //     } else {
// //       final error =
// //           ref.read(receiptTemplateProvider).error ??
// //           ref.read(printerProvider).error ??
// //           'Failed to print receipt.';
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Row(
// //             children: [
// //               const Icon(Icons.error_outline, color: Colors.white),
// //               const SizedBox(width: 8),
// //               Expanded(child: Text(error)),
// //             ],
// //           ),
// //           backgroundColor: AppTheme.errorRed,
// //           duration: const Duration(seconds: 4),
// //           behavior: SnackBarBehavior.floating,
// //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //         ),
// //       );
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final templateState = ref.watch(receiptTemplateProvider);
// //     final printerState = ref.watch(printerProvider);
// //     final isBusy = templateState.isLoading || printerState.isPrinting;

// //     return AlertDialog(
// //       titlePadding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
// //       title: Row(
// //         children: [
// //           const Icon(Icons.receipt_long, color: AppTheme.primaryBlue, size: 22),
// //           const SizedBox(width: 8),
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   defaultDuplicate ? 'Reprint Receipt' : 'Receipt Preview',
// //                   style: const TextStyle(
// //                     fontSize: 17,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //                 Text(
// //                   printerState.hasSavedPrinter
// //                       ? '${printerState.config.displayName} (${printerState.config.paperSize.label})'
// //                       : 'No Bluetooth printer configured',
// //                   style: TextStyle(
// //                     fontSize: 11,
// //                     color:
// //                         printerState.hasSavedPrinter
// //                             ? AppTheme.successGreen
// //                             : AppTheme.warningAmber,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           IconButton(
// //             tooltip: 'Printer Settings',
// //             onPressed:
// //                 isBusy
// //                     ? null
// //                     : () => BluetoothPrinterSetupSheet.show(context),
// //             icon: const Icon(Icons.settings_bluetooth, size: 20),
// //           ),
// //         ],
// //       ),
// //       content: Container(
// //         width: double.maxFinite,
// //         constraints: BoxConstraints(
// //           maxHeight: MediaQuery.of(context).size.height * 0.55,
// //         ),
// //         padding: const EdgeInsets.all(12),
// //         decoration: BoxDecoration(
// //           color: Colors.grey.shade50,
// //           borderRadius: BorderRadius.circular(8),
// //           border: Border.all(color: Colors.grey.shade300),
// //         ),
// //         child: SingleChildScrollView(
// //           child: SelectableText(
// //             receiptPreview,
// //             style: const TextStyle(
// //               fontFamily: 'monospace',
// //               fontSize: 11.5,
// //               color: Colors.black87,
// //               height: 1.3,
// //             ),
// //           ),
// //         ),
// //       ),
// //       actionsAlignment: MainAxisAlignment.spaceBetween,
// //       actions: [
// //         TextButton(
// //           onPressed: isBusy ? null : () => Navigator.of(context).pop(),
// //           child: const Text('Close'),
// //         ),
// //         Wrap(
// //           spacing: 8,
// //           children: [
// //             if (!defaultDuplicate && templateState.hasPrintedCustomerCopy)
// //               OutlinedButton.icon(
// //                 onPressed:
// //                     isBusy
// //                         ? null
// //                         : () => _handlePrint(context, ref, isDuplicate: true),
// //                 icon: const Icon(Icons.copy, size: 16),
// //                 label: const Text('Duplicate'),
// //               ),
// //             ElevatedButton.icon(
// //               onPressed:
// //                   isBusy
// //                       ? null
// //                       : () => _handlePrint(
// //                         context,
// //                         ref,
// //                         isDuplicate: defaultDuplicate,
// //                       ),
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: AppTheme.primaryBlue,
// //                 foregroundColor: Colors.white,
// //               ),
// //               icon:
// //                   isBusy
// //                       ? const SizedBox(
// //                         width: 16,
// //                         height: 16,
// //                         child: CircularProgressIndicator(
// //                           strokeWidth: 2,
// //                           color: Colors.white,
// //                         ),
// //                       )
// //                       : const Icon(Icons.print, size: 18),
// //               label: Text(
// //                 isBusy
// //                     ? 'Printing...'
// //                     : !printerState.hasSavedPrinter
// //                     ? 'Setup & Print'
// //                     : defaultDuplicate
// //                     ? 'Print Duplicate'
// //                     : templateState.hasPrintedCustomerCopy
// //                     ? 'Print Again'
// //                     : 'Print',
// //               ),
// //             ),
// //           ],
// //         ),
// //       ],
// //     );
// //   }
// // }

// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:mobile_sales_app/business_logic/providers/printer_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/receipt_template_provider.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/ui/widgets/bluetooth_printer_setup_sheet.dart';

// class ReceiptPreviewPrintDialog extends ConsumerWidget {
//   final String receiptPreview;
//   final bool defaultDuplicate;

//   const ReceiptPreviewPrintDialog({
//     super.key,
//     required this.receiptPreview,
//     this.defaultDuplicate = false,
//   });

//   static Future<void> show(
//     BuildContext context, {
//     required String receiptPreview,
//     bool defaultDuplicate = false,
//   }) {
//     return showDialog<void>(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) => ReceiptPreviewPrintDialog(
//         receiptPreview: receiptPreview,
//         defaultDuplicate: defaultDuplicate,
//       ),
//     );
//   }

//   Future<void> _handlePrint(
//     BuildContext context,
//     WidgetRef ref, {
//     required bool isDuplicate,
//   }) async {
//     final printerState = ref.read(printerProvider);

//     if (!printerState.hasSavedPrinter) {
//       await BluetoothPrinterSetupSheet.show(context);
//       if (!context.mounted) return;
//       if (!ref.read(printerProvider).hasSavedPrinter) {
//         return;
//       }
//     }

//     final success = await ref
//         .read(receiptTemplateProvider.notifier)
//         .printCurrentReceipt(isDuplicate: isDuplicate);

//     if (!context.mounted) return;

//     if (success) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Row(
//             children: [
//               const Icon(Icons.check_circle, color: Colors.white),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Text(
//                   isDuplicate
//                       ? 'Duplicate copy sent to Bluetooth printer!'
//                       : 'Receipt sent to Bluetooth printer successfully!',
//                 ),
//               ),
//             ],
//           ),
//           backgroundColor: AppTheme.successGreen,
//           duration: const Duration(seconds: 3),
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         ),
//       );
//     } else {
//       final error =
//           ref.read(receiptTemplateProvider).error ??
//           ref.read(printerProvider).error ??
//           'Failed to print receipt.';
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Row(
//             children: [
//               const Icon(Icons.error_outline, color: Colors.white),
//               const SizedBox(width: 8),
//               Expanded(child: Text(error)),
//             ],
//           ),
//           backgroundColor: AppTheme.errorRed,
//           duration: const Duration(seconds: 4),
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         ),
//       );
//     }
//   }

//   Widget _buildHeader(
//     BuildContext context, {
//     required bool hasPrinter,
//     required String printerLabel,
//     required bool isBusy,
//   }) {
//     final statusColor = hasPrinter
//         ? AppTheme.successGreen
//         : AppTheme.warningAmber;

//     return Padding(
//       padding: const EdgeInsets.fromLTRB(18, 16, 8, 14),
//       child: Row(
//         children: [
//           Container(
//             width: 42,
//             height: 42,
//             decoration: BoxDecoration(
//               color: AppTheme.primaryBlue.withValues(alpha: 0.1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: const Icon(
//               Icons.receipt_long_rounded,
//               color: AppTheme.primaryBlue,
//               size: 22,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   defaultDuplicate ? 'Reprint Receipt' : 'Receipt Preview',
//                   style: TextStyle(
//                     fontSize: 17,
//                     fontWeight: FontWeight.w800,
//                     letterSpacing: -0.2,
//                     color: AppTheme.getPrimaryTextColor(context),
//                   ),
//                 ),
//                 const SizedBox(height: 3),
//                 Row(
//                   children: [
//                     Container(
//                       width: 7,
//                       height: 7,
//                       decoration: BoxDecoration(
//                         color: statusColor,
//                         shape: BoxShape.circle,
//                       ),
//                     ),
//                     const SizedBox(width: 6),
//                     Expanded(
//                       child: Text(
//                         printerLabel,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w500,
//                           color: statusColor,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           IconButton(
//             tooltip: 'Printer Settings',
//             onPressed: isBusy
//                 ? null
//                 : () => BluetoothPrinterSetupSheet.show(context),
//             icon: const Icon(Icons.settings_bluetooth_rounded, size: 22),
//             color: AppTheme.getSecondaryTextColor(context),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPaper(String text) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(6),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.10),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: SelectableText(
//         text,
//         style: const TextStyle(
//           fontFamily: 'monospace',
//           fontSize: 11.5,
//           color: Colors.black87,
//           height: 1.35,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final templateState = ref.watch(receiptTemplateProvider);
//     final printerState = ref.watch(printerProvider);
//     final isBusy = templateState.isLoading || printerState.isPrinting;
//     final hasPrinter = printerState.hasSavedPrinter;
//     final maxHeight = MediaQuery.sizeOf(context).height * 0.88;

//     final printLabel = isBusy
//         ? 'Printing...'
//         : !hasPrinter
//         ? 'Setup & Print'
//         : defaultDuplicate
//         ? 'Print Duplicate'
//         : templateState.hasPrintedCustomerCopy
//         ? 'Print Again'
//         : 'Print';

//     return Dialog(
//       backgroundColor: AppTheme.getCardColor(context),
//       surfaceTintColor: Colors.transparent,
//       insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       clipBehavior: Clip.antiAlias,
//       child: ConstrainedBox(
//         constraints: BoxConstraints(maxWidth: 520, maxHeight: maxHeight),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             _buildHeader(
//               context,
//               hasPrinter: hasPrinter,
//               printerLabel: hasPrinter
//                   ? '${printerState.config.displayName} (${printerState.config.paperSize.label})'
//                   : 'No Bluetooth printer configured',
//               isBusy: isBusy,
//             ),
//             Divider(height: 1, color: AppTheme.getBorderColor(context)),

//             // Receipt "paper"
//             Flexible(
//               child: Container(
//                 width: double.infinity,
//                 color: AppTheme.getSurfaceColor(context),
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(16),
//                   child: Center(
//                     child: ConstrainedBox(
//                       constraints: const BoxConstraints(maxWidth: 380),
//                       child: _buildPaper(receiptPreview),
//                     ),
//                   ),
//                 ),
//               ),
//             ),

//             Divider(height: 1, color: AppTheme.getBorderColor(context)),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(12, 12, 16, 12),
//               child: Row(
//                 children: [
//                   TextButton(
//                     onPressed: isBusy
//                         ? null
//                         : () => Navigator.of(context).pop(),
//                     style: TextButton.styleFrom(
//                       foregroundColor: AppTheme.getSecondaryTextColor(context),
//                       minimumSize: const Size(0, 46),
//                       textStyle: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     child: const Text('Close'),
//                   ),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: Wrap(
//                       alignment: WrapAlignment.end,
//                       spacing: 8,
//                       runSpacing: 8,
//                       children: [
//                         if (!defaultDuplicate &&
//                             templateState.hasPrintedCustomerCopy)
//                           OutlinedButton.icon(
//                             onPressed: isBusy
//                                 ? null
//                                 : () => _handlePrint(
//                                     context,
//                                     ref,
//                                     isDuplicate: true,
//                                   ),
//                             icon: const Icon(Icons.copy_rounded, size: 17),
//                             label: const Text('Duplicate'),
//                             style: OutlinedButton.styleFrom(
//                               minimumSize: const Size(0, 46),
//                               foregroundColor: AppTheme.primaryBlue,
//                               side: BorderSide(
//                                 color: AppTheme.primaryBlue.withValues(
//                                   alpha: 0.5,
//                                 ),
//                               ),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               textStyle: const TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ElevatedButton.icon(
//                           onPressed: isBusy
//                               ? null
//                               : () => _handlePrint(
//                                   context,
//                                   ref,
//                                   isDuplicate: defaultDuplicate,
//                                 ),
//                           icon: isBusy
//                               ? const SizedBox(
//                                   width: 16,
//                                   height: 16,
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                     color: Colors.white,
//                                   ),
//                                 )
//                               : const Icon(Icons.print_rounded, size: 18),
//                           label: Text(printLabel),
//                           style: ElevatedButton.styleFrom(
//                             elevation: 0,
//                             minimumSize: const Size(0, 46),
//                             backgroundColor: AppTheme.primaryBlue,
//                             foregroundColor: Colors.white,
//                             disabledBackgroundColor: AppTheme.primaryBlue
//                                 .withValues(alpha: 0.6),
//                             disabledForegroundColor: Colors.white,
//                             padding: const EdgeInsets.symmetric(horizontal: 18),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             textStyle: const TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/printer_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/receipt_template_provider.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/bluetooth_printer_setup_sheet.dart';

class ReceiptPreviewPrintDialog extends ConsumerWidget {
  final String receiptPreview;
  final bool defaultDuplicate;

  const ReceiptPreviewPrintDialog({
    super.key,
    required this.receiptPreview,
    this.defaultDuplicate = false,
  });

  static Future<void> show(
    BuildContext context, {
    required String receiptPreview,
    bool defaultDuplicate = false,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => ReceiptPreviewPrintDialog(
        receiptPreview: receiptPreview,
        defaultDuplicate: defaultDuplicate,
      ),
    );
  }

  Future<void> _handlePrint(
    BuildContext context,
    WidgetRef ref, {
    required bool isDuplicate,
  }) async {
    final printerState = ref.read(printerProvider);

    if (!printerState.hasSavedPrinter) {
      await BluetoothPrinterSetupSheet.show(context);
      if (!context.mounted) return;
      if (!ref.read(printerProvider).hasSavedPrinter) {
        return;
      }
    }

    final success = await ref
        .read(receiptTemplateProvider.notifier)
        .printCurrentReceipt(isDuplicate: isDuplicate);

    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isDuplicate
                      ? 'Duplicate copy sent to Bluetooth printer.'
                      : 'Receipt sent to Bluetooth printer.',
                ),
              ),
            ],
          ),
          backgroundColor: AppTheme.successGreen,
          duration: const Duration(seconds: 3),
        ),
      );
    } else {
      final error =
          ref.read(receiptTemplateProvider).error ??
          ref.read(printerProvider).error ??
          'Failed to print receipt.';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline_rounded, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(child: Text(error)),
            ],
          ),
          backgroundColor: AppTheme.errorRed,
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }

  Future<void> _copyReceipt(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: receiptPreview));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Receipt text copied to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateState = ref.watch(receiptTemplateProvider);
    final printerState = ref.watch(printerProvider);
    final isBusy = templateState.isLoading || printerState.isPrinting;
    final hasPrinter = printerState.hasSavedPrinter;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.88;

    final primary = AppTheme.getPrimaryColor(context);
    final statusColor = hasPrinter
        ? AppTheme.getSuccessColor(context)
        : AppTheme.getWarningColor(context);
    final printerLabel = hasPrinter
        ? '${printerState.config.displayName} · ${printerState.config.paperSize.label}'
        : 'No Bluetooth printer configured';

    final printLabel = isBusy
        ? 'Printing...'
        : !hasPrinter
        ? 'Setup & Print'
        : defaultDuplicate
        ? 'Print Duplicate'
        : templateState.hasPrintedCustomerCopy
        ? 'Print Again'
        : 'Print Receipt';

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 480, maxHeight: maxHeight),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 10, 12),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: AppTheme.getTonalIconDecoration(
                      context,
                      primary,
                    ),
                    child: Icon(
                      Icons.receipt_long_rounded,
                      color: primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      defaultDuplicate ? 'Reprint Receipt' : 'Receipt Preview',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy text',
                    onPressed: () => _copyReceipt(context),
                    icon: Icon(
                      Icons.content_copy_rounded,
                      size: 19,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: isBusy
                        ? null
                        : () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close_rounded,
                      size: 21,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                ],
              ),
            ),

            // Printer status bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: Material(
                color: statusColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  onTap: isBusy
                      ? null
                      : () => BluetoothPrinterSetupSheet.show(context),
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          hasPrinter
                              ? Icons.bluetooth_connected_rounded
                              : Icons.bluetooth_disabled_rounded,
                          size: 16,
                          color: statusColor,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            printerLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                        ),
                        Text(
                          hasPrinter ? 'Configure' : 'Setup',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const Divider(height: 1),

            // Thermal paper preview tray
            Flexible(
              child: Container(
                width: double.infinity,
                color: AppTheme.getSurfaceColor(context),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 20,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 360),
                      child: _ThermalPaperSheet(text: receiptPreview),
                    ),
                  ),
                ),
              ),
            ),

            const Divider(height: 1),

            // Action bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Row(
                children: [
                  if (!defaultDuplicate && templateState.hasPrintedCustomerCopy)
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: OutlinedButton.icon(
                        onPressed: isBusy
                            ? null
                            : () =>
                                  _handlePrint(context, ref, isDuplicate: true),
                        icon: const Icon(Icons.copy_rounded, size: 17),
                        label: const Text('Duplicate'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: primary,
                          side: BorderSide(
                            color: primary.withValues(alpha: 0.45),
                          ),
                        ),
                      ),
                    ),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: isBusy
                          ? null
                          : () => _handlePrint(
                              context,
                              ref,
                              isDuplicate: defaultDuplicate,
                            ),
                      icon: isBusy
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.print_rounded, size: 18),
                      label: Text(printLabel),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThermalPaperSheet extends StatelessWidget {
  final String text;

  const _ThermalPaperSheet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(
            height: 6,
            width: double.infinity,
            child: CustomPaint(painter: _ReceiptEdgePainter(isTop: true)),
          ),
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: SelectableText(
              text,
              style: AppTheme.receiptTextStyle(false)
                  .copyWith(fontSize: 11.5, height: 1.4),
            ),
          ),
          const SizedBox(
            height: 6,
            width: double.infinity,
            child: CustomPaint(painter: _ReceiptEdgePainter(isTop: false)),
          ),
        ],
      ),
    );
  }
}

class _ReceiptEdgePainter extends CustomPainter {
  final bool isTop;

  const _ReceiptEdgePainter({required this.isTop});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    final path = Path();
    const toothWidth = 10.0;
    final count = (size.width / toothWidth).ceil();

    if (isTop) {
      path.moveTo(0, size.height);
      for (int i = 0; i < count; i++) {
        final x = i * toothWidth;
        path.lineTo(x + toothWidth / 2, 0);
        path.lineTo(x + toothWidth, size.height);
      }
      path.close();
    } else {
      path.moveTo(0, 0);
      for (int i = 0; i < count; i++) {
        final x = i * toothWidth;
        path.lineTo(x + toothWidth / 2, size.height);
        path.lineTo(x + toothWidth, 0);
      }
      path.close();
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ReceiptEdgePainter oldDelegate) =>
      oldDelegate.isTop != isTop;
}
