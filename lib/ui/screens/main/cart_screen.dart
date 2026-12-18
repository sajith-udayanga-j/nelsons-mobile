// import 'package:material_ui/material_ui.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:logger/logger.dart';
// import 'package:mobile_sales_app/business_logic/models/cart_item.dart';
// import 'package:mobile_sales_app/core/utils/currency_rounding.dart';
// import 'package:mobile_sales_app/business_logic/models/stock_check_result.dart';
// import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/printer_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/receipt_template_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/sale_order_provider.dart';
// import 'package:mobile_sales_app/core/routing/route_names.dart';
// import 'package:mobile_sales_app/core/services/location_service.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
// import 'package:mobile_sales_app/ui/widgets/receipt_preview_print_dialog.dart';

// const double _kContentMaxWidth = 800;

// SnackBar _statusSnackBar({
//   required String title,
//   required List<Widget> details,
//   required Color color,
//   SnackBarAction? action,
// }) {
//   return SnackBar(
//     content: Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         const SizedBox(height: 4),
//         ...details,
//       ],
//     ),
//     backgroundColor: color,
//     duration: const Duration(seconds: 5),
//     behavior: SnackBarBehavior.floating,
//     margin: const EdgeInsets.all(16),
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//     action: action,
//   );
// }

// Text _snackLine(String text, {double size = 14, FontWeight? weight}) => Text(
//   text,
//   style: TextStyle(fontSize: size, fontWeight: weight, color: Colors.white),
// );

// class CartScreen extends ConsumerStatefulWidget {
//   final String customerName;
//   final String customerId;

//   const CartScreen({
//     super.key,
//     required this.customerName,
//     required this.customerId,
//   });

//   @override
//   ConsumerState<CartScreen> createState() => _CartScreenState();
// }

// class _CartScreenState extends ConsumerState<CartScreen> {
//   bool _initialized = false;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize cart data for this customer
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (!_initialized) {
//         ref
//             .read(salesProvider.notifier)
//             .initializeForCustomer(widget.customerId);
//         _initialized = true;
//       }
//     });
//   }

//   void _showAddProductsScreen(BuildContext context, WidgetRef ref) async {
//     // Load all items first
//     await ref.read(itemProvider.notifier).loadAllItems();

//     if (!context.mounted) return;

//     context.push(
//       RouteNames.addProductsWithParams(widget.customerId, widget.customerName),
//     );
//   }

//   Future<void> saveInvoiceAndPayment(
//     BuildContext context,
//     WidgetRef ref,
//     SalesState salesState,
//   ) async {
//     try {
//       final payment = ref.read(paymentProvider);
//       final paymentRepo = ref.read(paymentRepositoryProvider);
//       final numberService = ref.read(numberGeneratorServiceProvider);

//       // Generate invoice and sales numbers
//       final numbers = await numberService.generateSalesAndInvoiceNumbers();

//       // Update payment provider with numbers
//       ref
//           .read(paymentProvider.notifier)
//           .setInvoiceAndSalesNumbers(
//             invoiceNo: numbers['invoiceNo']!,
//             salesNo: numbers['salesNo']!,
//           );

//       final location = await LocationService().getCurrentLocation();

//       // Save to database with actual customer ID
//       final savedNumbers = await paymentRepo.saveInvoiceAndPayment(
//         payment: payment,
//         salesState: salesState,
//         customerCode: widget.customerId,
//         latitude: location?.latitude ?? 0.0,
//         longitude: location?.longitude ?? 0.0,
//       );

//       // Confirm payment and move to main tables
//       await paymentRepo.confirmPayment(
//         salesNo: savedNumbers['salesNo']!,
//         invoiceNo: savedNumbers['invoiceNo']!,
//       );

//       if (context.mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           _statusSnackBar(
//             title: 'Payment completed successfully!',
//             color: AppTheme.successGreen,
//             details: [
//               _snackLine('Invoice: ${savedNumbers['invoiceNo']}'),
//               _snackLine('Sales: ${savedNumbers['salesNo']}'),
//               _snackLine('Customer: ${widget.customerName}'),
//               _snackLine(
//                 'Amount: Rs.${salesState.finalAmount.toStringAsFixed(2)}',
//                 weight: FontWeight.w600,
//               ),
//             ],
//           ),
//         );
//       }

//       // Clear cart and payment state
//       ref.read(salesProvider.notifier).clearAllSalesData();
//       ref.read(paymentProvider.notifier).reset();

//       // Navigate back to customer selection screen
//       if (context.mounted) {
//         context.go(RouteNames.home);
//       }
//     } catch (e) {
//       Logger().e('Error saving payment: $e');
//       if (context.mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           _statusSnackBar(
//             title: 'Payment Failed!',
//             color: AppTheme.errorRed,
//             details: [
//               _snackLine('Error: ${e.toString()}'),
//               const SizedBox(height: 4),
//               _snackLine('Please try again or contact support.', size: 12),
//             ],
//             action: SnackBarAction(
//               label: 'Dismiss',
//               textColor: Colors.white,
//               onPressed: () {
//                 ScaffoldMessenger.of(context).hideCurrentSnackBar();
//               },
//             ),
//           ),
//         );
//       }
//     }
//   }

//   String _formatCheckoutError(Object error) {
//     final msg = error.toString().replaceFirst('Exception: ', '').trim();
//     return msg.isEmpty ? 'Something went wrong. Please try again.' : msg;
//   }

//   void _showCheckoutBottomSheet(BuildContext screenContext, WidgetRef ref) {
//     String? savedLocalSalesNo;

//     showModalBottomSheet(
//       context: screenContext,
//       isScrollControlled: true,
//       isDismissible: false,
//       enableDrag: false,
//       backgroundColor: Colors.transparent,
//       constraints: const BoxConstraints(maxWidth: 600),
//       builder: (sheetContext) => Container(
//         decoration: BoxDecoration(
//           color: AppTheme.getCardColor(sheetContext),
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(24),
//             topRight: Radius.circular(24),
//           ),
//         ),
//         child: DraggableScrollableSheet(
//           initialChildSize: 0.75,
//           minChildSize: 0.5,
//           maxChildSize: 0.92,
//           expand: false,
//           builder: (scrollContext, scrollController) => SingleChildScrollView(
//             controller: scrollController,
//             child: Padding(
//               padding: EdgeInsets.only(
//                 bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
//               ),
//               child: _CartSummary(
//                 customerName: widget.customerName,
//                 onConfirmOrder: (salesState, onStatusUpdate) async {
//                   final repository = ref.read(saleOrderRepositoryProvider);

//                   // 1. Live backend stock verification (only if not already saved locally)
//                   if (savedLocalSalesNo == null) {
//                     onStatusUpdate('Checking live stock...');
//                     late final StockCheckResult stockResult;
//                     try {
//                       stockResult = await repository.checkOrderStock(
//                         salesState: salesState,
//                       );
//                     } catch (error) {
//                       if (sheetContext.mounted) {
//                         await AppDialogs.showError(
//                           context: sheetContext,
//                           title: 'Stock Check Failed',
//                           message: _formatCheckoutError(error),
//                         );
//                       }
//                       return;
//                     }

//                     if (!stockResult.available) {
//                       if (sheetContext.mounted) {
//                         Navigator.of(sheetContext).pop();
//                       }
//                       if (screenContext.mounted) {
//                         await _showInsufficientStockDialog(
//                           screenContext,
//                           stockResult,
//                         );
//                       }
//                       return;
//                     }
//                   }

//                   try {
//                     if (savedLocalSalesNo == null) {
//                       onStatusUpdate('Saving order...');
//                       savedLocalSalesNo = await repository.saveOrderLocally(
//                         salesState: salesState,
//                         customerCode: widget.customerId,
//                       );
//                     }

//                     onStatusUpdate('Uploading order...');
//                     await repository.uploadOrder(
//                       salesState: salesState,
//                       customerCode: widget.customerId,
//                       localSalesNo: savedLocalSalesNo,
//                     );
//                   } catch (error) {
//                     if (sheetContext.mounted) {
//                       await AppDialogs.showError(
//                         context: sheetContext,
//                         title: 'Order Upload Failed',
//                         message: _formatCheckoutError(error),
//                       );
//                     }
//                     return;
//                   }

//                   final localSalesNo = savedLocalSalesNo!;
//                   final printerState = ref.read(printerProvider);

//                   onStatusUpdate('Preparing print...');
//                   final generated = await ref
//                       .read(receiptTemplateProvider.notifier)
//                       .generateSalesOrderReceipt(
//                         salesNo: localSalesNo,
//                         customerCode: widget.customerId,
//                       );

//                   bool immediatePrintSuccess = false;
//                   String? immediatePrintError;

//                   if (printerState.config.immediatePrint) {
//                     if (!printerState.hasSavedPrinter) {
//                       immediatePrintError =
//                           'No Bluetooth printer configured in Settings.';
//                     } else if (generated) {
//                       onStatusUpdate('Printing sales order...');
//                       immediatePrintSuccess = await ref
//                           .read(receiptTemplateProvider.notifier)
//                           .printCurrentReceipt();
//                       if (!immediatePrintSuccess) {
//                         immediatePrintError =
//                             ref.read(receiptTemplateProvider).error ??
//                             ref.read(printerProvider).error;
//                       }
//                     } else {
//                       immediatePrintError = ref
//                           .read(receiptTemplateProvider)
//                           .error;
//                     }
//                   }

//                   // Clear cart & payment state once order is saved & uploaded
//                   ref.read(salesProvider.notifier).clearAllSalesData();
//                   ref.read(paymentProvider.notifier).reset();

//                   // Close the bottom sheet using sheetContext
//                   if (sheetContext.mounted) {
//                     Navigator.of(sheetContext).pop();
//                   }

//                   // Use screenContext (CartScreen) for post-sheet dialogs & navigation
//                   if (!screenContext.mounted) return;

//                   if (printerState.config.immediatePrint) {
//                     ScaffoldMessenger.of(screenContext).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           immediatePrintSuccess
//                               ? 'Sales order uploaded & printed successfully.'
//                               : 'Sales order uploaded. Print skipped: ${immediatePrintError ?? 'Printer unavailable'}',
//                         ),
//                         backgroundColor: immediatePrintSuccess
//                             ? AppTheme.successGreen
//                             : AppTheme.warningAmber,
//                       ),
//                     );
//                   } else {
//                     final preview = ref
//                         .read(receiptTemplateProvider)
//                         .generatedReceipt;
//                     if (generated && preview != null) {
//                       await ReceiptPreviewPrintDialog.show(
//                         screenContext,
//                         receiptPreview: preview,
//                         defaultDuplicate: false,
//                       );
//                     }
//                     if (!screenContext.mounted) return;
//                     ScaffoldMessenger.of(screenContext).showSnackBar(
//                       const SnackBar(
//                         content: Text('Sales order uploaded successfully.'),
//                         backgroundColor: AppTheme.successGreen,
//                       ),
//                     );
//                   }

//                   if (!screenContext.mounted) return;
//                   screenContext.go(RouteNames.home);
//                 },
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Future<void> _showInsufficientStockDialog(
//     BuildContext context,
//     StockCheckResult stockResult,
//   ) {
//     return showDialog<void>(
//       context: context,
//       builder: (dialogContext) => AlertDialog(
//         backgroundColor: AppTheme.getCardColor(dialogContext),
//         surfaceTintColor: Colors.transparent,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         title: Row(
//           children: [
//             Container(
//               width: 38,
//               height: 38,
//               decoration: BoxDecoration(
//                 color: AppTheme.errorRed.withValues(alpha: 0.1),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(
//                 Icons.inventory_2_outlined,
//                 color: AppTheme.errorRed,
//                 size: 20,
//               ),
//             ),
//             const SizedBox(width: 12),
//             const Expanded(
//               child: Text(
//                 'Insufficient Stock',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
//               ),
//             ),
//           ],
//         ),
//         content: SizedBox(
//           width: double.maxFinite,
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 stockResult.insufficientItems.isEmpty ? stockResult.message : 'The following item(s) do not have enough live stock available:',
//                 style: TextStyle(
//                   fontSize: 13.5,
//                   color: AppTheme.getSecondaryTextColor(dialogContext),
//                 ),
//               ),
//               if (stockResult.insufficientItems.isNotEmpty) ...[
//                 const SizedBox(height: 12),
//                 ConstrainedBox(
//                   constraints: BoxConstraints(
//                     maxHeight: MediaQuery.of(context).size.height * 0.4,
//                   ),
//                   child: ListView.separated(
//                     shrinkWrap: true,
//                     itemCount: stockResult.insufficientItems.length,
//                     separatorBuilder: (_, _) => const SizedBox(height: 8),
//                     itemBuilder: (_, index) {
//                       final item = stockResult.insufficientItems[index];
//                       final title = item.description.isNotEmpty
//                           ? '${item.description} (${item.code})'
//                           : item.code;
//                       return Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: AppTheme.errorRed.withValues(alpha: 0.06),
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: AppTheme.errorRed.withValues(alpha: 0.25),
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               title,
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.w700,
//                                 fontSize: 13,
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               'Requested: ${item.requestedQty.toStringAsFixed(0)}  •  Available Balance: ${item.balanceStock.toStringAsFixed(0)}',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: AppTheme.errorRed,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ],
//           ),
//         ),
//         actions: [
//           ElevatedButton(
//             onPressed: () => Navigator.of(dialogContext).pop(),
//             style: ElevatedButton.styleFrom(
//               elevation: 0,
//               backgroundColor: AppTheme.primaryBlue,
//               foregroundColor: Colors.white,
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//             ),
//             child: const Text('Adjust Cart'),
//           ),
//         ],
//       ),
//     );
//   }

//   // ───────────────────────────── UI pieces ─────────────────────────────

//   Widget _buildEmptyState() {
//     return Center(
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(32),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 88,
//               height: 88,
//               decoration: BoxDecoration(
//                 color: AppTheme.primaryBlue.withValues(alpha: 0.08),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons.shopping_cart_outlined,
//                 size: 40,
//                 color: AppTheme.primaryBlue,
//               ),
//             ),
//             const SizedBox(height: 20),
//             Text(
//               'Your cart is empty',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w700,
//                 color: AppTheme.getPrimaryTextColor(context),
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               'Add products to start this order',
//               style: TextStyle(
//                 fontSize: 13.5,
//                 color: AppTheme.getSecondaryTextColor(context),
//               ),
//             ),
//             const SizedBox(height: 24),
//             SizedBox(
//               height: 48,
//               child: ElevatedButton.icon(
//                 onPressed: () => _showAddProductsScreen(context, ref),
//                 icon: const Icon(Icons.add_shopping_cart, size: 20),
//                 label: const Text('Add Products'),
//                 style: ElevatedButton.styleFrom(
//                   elevation: 0,
//                   backgroundColor: AppTheme.primaryBlue,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(horizontal: 24),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   textStyle: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildCartList(SalesState salesState) {
//     return ListView.builder(
//       padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
//       itemCount: salesState.cartItems.length + 1,
//       itemBuilder: (context, index) {
//         if (index == 0) {
//           return Padding(
//             padding: const EdgeInsets.only(bottom: 8, left: 2),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Text(
//                     '${salesState.itemCount} ${salesState.itemCount == 1 ? 'item' : 'items'}',
//                     style: TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w600,
//                       letterSpacing: 0.3,
//                       color: AppTheme.getSecondaryTextColor(context),
//                     ),
//                   ),
//                 ),
//                 TextButton.icon(
//                   onPressed: () => _showAddProductsScreen(context, ref),
//                   icon: const Icon(Icons.add_rounded, size: 18),
//                   label: const Text('Add more'),
//                   style: TextButton.styleFrom(
//                     foregroundColor: AppTheme.primaryBlue,
//                     textStyle: const TextStyle(
//                       fontSize: 13.5,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         }
//         final cartItem = salesState.cartItems[index - 1];
//         return _CartItemCard(
//           key: ValueKey(cartItem.item.indexNo),
//           cartItem: cartItem,
//         );
//       },
//     );
//   }

//   Widget _buildBottomBar(SalesState salesState) {
//     final negative = salesState.wouldBeNegative;

//     return Container(
//       decoration: BoxDecoration(
//         color: AppTheme.getCardColor(context),
//         border: Border(
//           top: BorderSide(color: AppTheme.getBorderColor(context)),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.06),
//             blurRadius: 16,
//             offset: const Offset(0, -4),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         top: false,
//         child: Center(
//           heightFactor: 1,
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(maxWidth: _kContentMaxWidth),
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           '${salesState.itemCount} items in cart',
//                           style: TextStyle(
//                             fontSize: 12.5,
//                             color: AppTheme.getSecondaryTextColor(context),
//                           ),
//                         ),
//                         const SizedBox(height: 2),
//                         Row(
//                           children: [
//                             Flexible(
//                               child: Text(
//                                 'Rs.${salesState.finalAmount.toStringAsFixed(2)}',
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.w800,
//                                   letterSpacing: -0.3,
//                                   color: negative
//                                       ? AppTheme.errorRed
//                                       : AppTheme.getPrimaryTextColor(context),
//                                 ),
//                               ),
//                             ),
//                             if (negative) ...[
//                               const SizedBox(width: 6),
//                               Icon(
//                                 Icons.warning_amber_rounded,
//                                 color: AppTheme.errorRed,
//                                 size: 18,
//                               ),
//                             ],
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   SizedBox(
//                     height: 50,
//                     child: ElevatedButton.icon(
//                       onPressed: negative
//                           ? null
//                           : () => _showCheckoutBottomSheet(context, ref),
//                       icon: Icon(
//                         negative ? Icons.block : Icons.arrow_forward_rounded,
//                         size: 20,
//                       ),
//                       iconAlignment: IconAlignment.end,
//                       label: Text(negative ? 'Fix Returns' : 'Proceed'),
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         backgroundColor: AppTheme.successGreen,
//                         foregroundColor: Colors.white,
//                         disabledBackgroundColor: AppTheme.getSecondaryTextColor(
//                           context,
//                         ).withValues(alpha: 0.25),
//                         disabledForegroundColor: AppTheme.getSecondaryTextColor(
//                           context,
//                         ),
//                         padding: const EdgeInsets.symmetric(horizontal: 24),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         textStyle: const TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final salesState = ref.watch(salesProvider);

//     Future<bool> handleBackNavigation() async {
//       final salesState = ref.read(salesProvider);

//       // If cart is empty, allow navigation without dialog
//       if (!salesState.hasItems) {
//         ref.read(salesProvider.notifier).clearAllSalesData();
//         return true;
//       }

//       // Show confirmation dialog if cart has items
//       final shouldLeave = await AppDialogs.showConfirm(
//         context: context,
//         title: 'Cancel Sale?',
//         message:
//             'You have ${salesState.itemCount} items in your cart. Are you sure you want to cancel this sale? All items and discounts will be cleared.',
//         confirmText: 'Yes, Cancel Sale',
//         cancelText: 'Continue Sale',
//       );

//       if (shouldLeave == true) {
//         ref.read(salesProvider.notifier).clearAllSalesData();
//         return true;
//       }

//       return false;
//     }

//     return PopScope(
//       canPop: false,
//       onPopInvokedWithResult: (didPop, result) async {
//         if (didPop) return;

//         final shouldPop = await handleBackNavigation();
//         if (shouldPop && context.mounted) {
//           context.pop();
//         }
//       },
//       child: Scaffold(
//         backgroundColor: AppTheme.getBackgroundColor(context),
//         appBar: AppBar(
//           backgroundColor: AppTheme.primaryBlue,
//           foregroundColor: AppTheme.cardWhite,
//           elevation: 0,
//           title: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Cart',
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w500,
//                   color: AppTheme.cardWhite.withValues(alpha: 0.75),
//                 ),
//               ),
//               Text(
//                 widget.customerName,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         body: Align(
//           alignment: Alignment.topCenter,
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(maxWidth: _kContentMaxWidth),
//             child: salesState.cartItems.isEmpty
//                 ? _buildEmptyState()
//                 : _buildCartList(salesState),
//           ),
//         ),
//         bottomNavigationBar: salesState.hasItems
//             ? _buildBottomBar(salesState)
//             : null,
//       ),
//     );
//   }
// }

// // ───────────────────────────── Shared small widgets ─────────────────────────────

// class _InfoChip extends StatelessWidget {
//   final String label;
//   final Color color;
//   final IconData? icon;

//   const _InfoChip({required this.label, required this.color, this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withValues(alpha: 0.1),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           if (icon != null) ...[
//             Icon(icon, size: 12, color: color),
//             const SizedBox(width: 4),
//           ],
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 11.5,
//               fontWeight: FontWeight.w600,
//               color: color,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _StepButton extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback? onTap;
//   final Color color;

//   const _StepButton({
//     required this.icon,
//     required this.onTap,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final enabled = onTap != null;
//     final disabledColor = AppTheme.getSecondaryTextColor(context)
//         .withValues(alpha: 0.5);

//     return Material(
//       color: enabled
//           ? color.withValues(alpha: 0.12)
//           : AppTheme.getSurfaceColor(context),
//       borderRadius: BorderRadius.circular(12),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(12),
//         child: SizedBox(
//           width: 44,
//           height: 44,
//           child: Icon(icon, color: enabled ? color : disabledColor, size: 22),
//         ),
//       ),
//     );
//   }
// }

// // ───────────────────────────── Cart item card ─────────────────────────────

// class _CartItemCard extends ConsumerStatefulWidget {
//   final SalesCartItem cartItem;

//   const _CartItemCard({super.key, required this.cartItem});

//   @override
//   ConsumerState<_CartItemCard> createState() => _CartItemCardState();
// }

// class _CartItemCardState extends ConsumerState<_CartItemCard> {
//   bool _isExpanded = false;

//   @override
//   Widget build(BuildContext context) {
//     final item = widget.cartItem;

//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: AppTheme.getBusinessCardDecoration(context),
//       child: Column(
//         children: [
//           InkWell(
//             onTap: () => setState(() => _isExpanded = !_isExpanded),
//             borderRadius: BorderRadius.circular(12),
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Expanded(
//                         child: Padding(
//                           padding: const EdgeInsets.only(top: 6),
//                           child: Text(
//                             item.item.name,
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                               fontSize: 14.5,
//                               fontWeight: FontWeight.w700,
//                               height: 1.25,
//                               color: AppTheme.getPrimaryTextColor(context),
//                             ),
//                           ),
//                         ),
//                       ),
//                       IconButton(
//                         tooltip: 'Remove',
//                         onPressed: () => ref
//                             .read(salesProvider.notifier)
//                             .removeItemFromCart(item.item.indexNo),
//                         icon: const Icon(Icons.delete_outline, size: 20),
//                         color: AppTheme.errorRed,
//                         constraints: const BoxConstraints(
//                           minWidth: 40,
//                           minHeight: 40,
//                         ),
//                         padding: EdgeInsets.zero,
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 8),
//                     child: Wrap(
//                       spacing: 6,
//                       runSpacing: 6,
//                       children: [
//                         _InfoChip(
//                           label: item.item.code,
//                           color: AppTheme.getSecondaryTextColor(context),
//                           icon: Icons.tag,
//                         ),
//                         _InfoChip(
//                           label: 'Qty ${item.quantity}',
//                           color: AppTheme.primaryBlue,
//                         ),
//                         _InfoChip(
//                           label: 'Rs.${item.sellPrice.toStringAsFixed(2)}',
//                           color: (item.sellPrice - item.item.maxPrice).abs() >
//                                   0.009
//                               ? AppTheme.warningAmber
//                               : AppTheme.getSecondaryTextColor(context),
//                           icon: Icons.sell_outlined,
//                         ),
//                         if (item.returnQuantity > 0)
//                           _InfoChip(
//                             label: 'Return ${item.returnQuantity}',
//                             color: AppTheme.errorRed,
//                             icon: Icons.keyboard_return,
//                           ),
//                         if (item.freeQty > 0)
//                           _InfoChip(
//                             label: 'Free ${item.freeQty}',
//                             color: AppTheme.successGreen,
//                             icon: Icons.card_giftcard,
//                           ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 8),
//                     child: Row(
//                       children: [
//                         Text(
//                           'Subtotal',
//                           style: TextStyle(
//                             fontSize: 12.5,
//                             color: AppTheme.getSecondaryTextColor(context),
//                           ),
//                         ),
//                         const Spacer(),
//                         Text(
//                           'Rs.${item.totalAmount.toStringAsFixed(2)}',
//                           style: TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.w800,
//                             color: AppTheme.getPrimaryTextColor(context),
//                           ),
//                         ),
//                         const SizedBox(width: 4),
//                         AnimatedRotation(
//                           turns: _isExpanded ? 0.5 : 0,
//                           duration: const Duration(milliseconds: 200),
//                           child: Icon(
//                             Icons.keyboard_arrow_down_rounded,
//                             size: 22,
//                             color: AppTheme.getSecondaryTextColor(context),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   if (item.returnQuantity > 0) ...[
//                     const SizedBox(height: 4),
//                     Padding(
//                       padding: const EdgeInsets.only(right: 30),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             'Return amount',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: AppTheme.errorRed,
//                             ),
//                           ),
//                           Text(
//                             '(-Rs.${item.returnAmount.toStringAsFixed(2)})',
//                             style: TextStyle(
//                               fontSize: 12,
//                               fontWeight: FontWeight.w600,
//                               color: AppTheme.errorRed,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//           ),

//           AnimatedSize(
//             duration: const Duration(milliseconds: 220),
//             curve: Curves.easeOut,
//             alignment: Alignment.topCenter,
//             child: _isExpanded
//                 ? Column(
//                     children: [
//                       Divider(
//                         height: 1,
//                         color: AppTheme.getBorderColor(context),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(16),
//                         child: Column(
//                           children: [
//                             _QuantityControl(cartItem: item),
//                             const SizedBox(height: 14),
//                             _PriceControl(cartItem: item),
//                           ],
//                         ),
//                       ),
//                     ],
//                   )
//                 : const SizedBox(width: double.infinity),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ───────────────────────────── Quantity control ─────────────────────────────

// class _QuantityControl extends ConsumerStatefulWidget {
//   final SalesCartItem cartItem;

//   const _QuantityControl({required this.cartItem});

//   @override
//   ConsumerState<_QuantityControl> createState() => _QuantityControlState();
// }

// class _QuantityControlState extends ConsumerState<_QuantityControl> {
//   late TextEditingController _controller;
//   bool _showError = false;
//   String? _errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     _controller = TextEditingController(
//       text: widget.cartItem.quantity.toString(),
//     );
//   }

//   @override
//   void didUpdateWidget(_QuantityControl oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     // Update controller when quantity changes from buttons
//     if (oldWidget.cartItem.quantity != widget.cartItem.quantity) {
//       _controller.text = widget.cartItem.quantity.toString();
//     }
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _updateQuantity(int newQuantity) {
//     if (newQuantity < 0) {
//       setState(() {
//         _showError = true;
//         _errorMessage = 'Quantity cannot be negative';
//       });
//       return;
//     }

//     if (newQuantity > widget.cartItem.item.availableQty) {
//       setState(() {
//         _showError = true;
//         _errorMessage =
//             'Cannot exceed available quantity (${widget.cartItem.item.availableQty})';
//       });
//       return;
//     }

//     setState(() {
//       _showError = false;
//       _errorMessage = null;
//     });

//     ref
//         .read(salesProvider.notifier)
//         .updateItemQuantity(widget.cartItem.item.indexNo, newQuantity);
//   }

//   OutlineInputBorder _border(Color color, {double width = 1}) =>
//       OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: BorderSide(color: color, width: width),
//       );

//   @override
//   Widget build(BuildContext context) {
//     final borderColor = _showError
//         ? AppTheme.errorRed
//         : AppTheme.getBorderColor(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Text(
//               'Quantity',
//               style: TextStyle(
//                 fontSize: 12.5,
//                 fontWeight: FontWeight.w600,
//                 color: AppTheme.getSecondaryTextColor(context),
//               ),
//             ),
//             const Spacer(),
//             Text(
//               'Available: ${widget.cartItem.item.availableQty}',
//               style: TextStyle(
//                 fontSize: 12,
//                 color: AppTheme.getTertiaryTextColor(context),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 10),
//         Row(
//           children: [
//             _StepButton(
//               icon: Icons.remove_rounded,
//               color: AppTheme.errorRed,
//               onTap: widget.cartItem.quantity > 1
//                   ? () => _updateQuantity(widget.cartItem.quantity - 1)
//                   : null,
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: SizedBox(
//                 height: 44,
//                 child: TextField(
//                   controller: _controller,
//                   keyboardType: TextInputType.number,
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: AppTheme.getPrimaryTextColor(context),
//                   ),
//                   decoration: InputDecoration(
//                     isDense: true,
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 8,
//                       vertical: 10,
//                     ),
//                     border: _border(borderColor),
//                     enabledBorder: _border(borderColor),
//                     focusedBorder: _border(
//                       _showError ? AppTheme.errorRed : AppTheme.primaryBlue,
//                       width: 2,
//                     ),
//                   ),
//                   onChanged: (val) {
//                     final quantity = int.tryParse(val);
//                     if (quantity != null) {
//                       _updateQuantity(quantity);
//                     } else if (val.isEmpty) {
//                       setState(() {
//                         _showError = true;
//                         _errorMessage = 'Enter quantity';
//                       });
//                     } else {
//                       setState(() {
//                         _showError = true;
//                         _errorMessage = 'Invalid quantity';
//                       });
//                     }
//                   },
//                   onSubmitted: (val) {
//                     final quantity = int.tryParse(val);
//                     if (quantity != null) {
//                       _updateQuantity(quantity);
//                     } else {
//                       // Reset to current quantity if invalid
//                       _controller.text = widget.cartItem.quantity.toString();
//                       setState(() {
//                         _showError = false;
//                         _errorMessage = null;
//                       });
//                     }
//                   },
//                 ),
//               ),
//             ),
//             const SizedBox(width: 10),
//             _StepButton(
//               icon: Icons.add_rounded,
//               color: AppTheme.successGreen,
//               onTap:
//                   widget.cartItem.quantity < widget.cartItem.item.availableQty
//                   ? () => _updateQuantity(widget.cartItem.quantity + 1)
//                   : null,
//             ),
//           ],
//         ),
//         if (_showError && _errorMessage != null)
//           Padding(
//             padding: const EdgeInsets.only(top: 6),
//             child: Text(
//               _errorMessage!,
//               style: TextStyle(fontSize: 11.5, color: AppTheme.errorRed),
//             ),
//           ),
//       ],
//     );
//   }
// }

// // ───────────────────────────── Price control ─────────────────────────────

// class _PriceControl extends ConsumerStatefulWidget {
//   final SalesCartItem cartItem;

//   const _PriceControl({required this.cartItem});

//   @override
//   ConsumerState<_PriceControl> createState() => _PriceControlState();
// }

// class _PriceControlState extends ConsumerState<_PriceControl> {
//   late TextEditingController _controller;
//   final FocusNode _focusNode = FocusNode();
//   bool _showError = false;
//   String? _errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     _controller = TextEditingController(
//       text: widget.cartItem.sellPrice.toStringAsFixed(2),
//     );
//     _focusNode.addListener(_onFocusChange);
//   }

//   @override
//   void didUpdateWidget(_PriceControl oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (!_focusNode.hasFocus &&
//         (oldWidget.cartItem.sellPrice - widget.cartItem.sellPrice).abs() >
//             0.009) {
//       _controller.text = widget.cartItem.sellPrice.toStringAsFixed(2);
//       _showError = false;
//       _errorMessage = null;
//     }
//   }

//   void _onFocusChange() {
//     if (!_focusNode.hasFocus) {
//       _commitOrReset();
//     }
//   }

//   @override
//   void dispose() {
//     _focusNode.removeListener(_onFocusChange);
//     _focusNode.dispose();
//     _controller.dispose();
//     super.dispose();
//   }

//   void _applyPrice(String raw, {bool resetOnInvalid = false}) {
//     final parsed = double.tryParse(raw.trim());
//     if (parsed == null) {
//       if (resetOnInvalid) {
//         _controller.text = widget.cartItem.sellPrice.toStringAsFixed(2);
//         setState(() {
//           _showError = false;
//           _errorMessage = null;
//         });
//       } else {
//         setState(() {
//           _showError = true;
//           _errorMessage = raw.trim().isEmpty ? 'Enter price' : 'Invalid price';
//         });
//       }
//       return;
//     }

//     final validationError = SalesNotifier.validateItemPrice(
//       widget.cartItem.item,
//       parsed,
//     );
//     if (validationError != null) {
//       if (resetOnInvalid) {
//         _controller.text = widget.cartItem.sellPrice.toStringAsFixed(2);
//         setState(() {
//           _showError = false;
//           _errorMessage = null;
//         });
//       } else {
//         setState(() {
//           _showError = true;
//           _errorMessage = validationError;
//         });
//       }
//       return;
//     }

//     setState(() {
//       _showError = false;
//       _errorMessage = null;
//     });

//     ref
//         .read(salesProvider.notifier)
//         .updateItemPrice(widget.cartItem.item.indexNo, parsed);
//   }

//   void _commitOrReset() {
//     _applyPrice(_controller.text, resetOnInvalid: true);
//     if (mounted) {
//       _controller.text = widget.cartItem.sellPrice.toStringAsFixed(2);
//     }
//   }

//   OutlineInputBorder _border(Color color, {double width = 1}) =>
//       OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: BorderSide(color: color, width: width),
//       );

//   @override
//   Widget build(BuildContext context) {
//     final item = widget.cartItem.item;
//     final isModified = (widget.cartItem.sellPrice - item.maxPrice).abs() > 0.009;
//     final borderColor = _showError
//         ? AppTheme.errorRed
//         : AppTheme.getBorderColor(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Text(
//               'Unit Price',
//               style: TextStyle(
//                 fontSize: 12.5,
//                 fontWeight: FontWeight.w600,
//                 color: AppTheme.getSecondaryTextColor(context),
//               ),
//             ),
//             const Spacer(),
//             Text(
//               'Range: Rs.${item.minPrice.toStringAsFixed(2)} - Rs.${item.maxPrice.toStringAsFixed(2)}',
//               style: TextStyle(
//                 fontSize: 11.5,
//                 color: AppTheme.getTertiaryTextColor(context),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//         Row(
//           children: [
//             Expanded(
//               child: SizedBox(
//                 height: 44,
//                 child: TextField(
//                   controller: _controller,
//                   focusNode: _focusNode,
//                   keyboardType: const TextInputType.numberWithOptions(
//                     decimal: true,
//                   ),
//                   inputFormatters: [
//                     FilteringTextInputFormatter.allow(
//                       RegExp(r'^\d*\.?\d{0,2}'),
//                     ),
//                   ],
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w700,
//                     color: AppTheme.getPrimaryTextColor(context),
//                   ),
//                   decoration: InputDecoration(
//                     prefixText: 'Rs. ',
//                     prefixStyle: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                       color: AppTheme.getSecondaryTextColor(context),
//                     ),
//                     isDense: true,
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 10,
//                     ),
//                     border: _border(borderColor),
//                     enabledBorder: _border(borderColor),
//                     focusedBorder: _border(
//                       _showError ? AppTheme.errorRed : AppTheme.primaryBlue,
//                       width: 2,
//                     ),
//                   ),
//                   onChanged: (val) => _applyPrice(val),
//                   onSubmitted: (val) => _applyPrice(val, resetOnInvalid: true),
//                 ),
//               ),
//             ),
//             if (isModified) ...[
//               const SizedBox(width: 8),
//               Tooltip(
//                 message: 'Reset to default (Rs.${item.maxPrice.toStringAsFixed(2)})',
//                 child: IconButton(
//                   onPressed: () {
//                     _controller.text = item.maxPrice.toStringAsFixed(2);
//                     _applyPrice(_controller.text);
//                   },
//                   icon: const Icon(Icons.restart_alt_rounded, size: 20),
//                   color: AppTheme.primaryBlue,
//                   style: IconButton.styleFrom(
//                     backgroundColor: AppTheme.primaryBlue.withValues(
//                       alpha: 0.1,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ],
//         ),
//         if (_showError && _errorMessage != null)
//           Padding(
//             padding: const EdgeInsets.only(top: 6),
//             child: Text(
//               _errorMessage!,
//               style: TextStyle(fontSize: 11.5, color: AppTheme.errorRed),
//             ),
//           ),
//       ],
//     );
//   }
// }

// // ───────────────────────────── Checkout summary (bottom sheet) ─────────────────────────────

// class _CartSummary extends ConsumerStatefulWidget {
//   final String customerName;
//   final Future<void> Function(
//     SalesState salesState,
//     void Function(String status) onStatusUpdate,
//   )
//   onConfirmOrder;

//   const _CartSummary({
//     required this.customerName,
//     required this.onConfirmOrder,
//   });

//   @override
//   ConsumerState<_CartSummary> createState() => _CartSummaryState();
// }

// class _CartSummaryState extends ConsumerState<_CartSummary> {
//   late TextEditingController _discountController;
//   bool _isPercentageDiscount = false;
//   bool _isProcessing = false;
//   String? _processingStatus;
//   bool _isUserTyping = false;
//   final FocusNode _discountNode = FocusNode();

//   @override
//   void initState() {
//     super.initState();
//     final salesState = ref.read(salesProvider);
//     _discountController = TextEditingController(
//       text: salesState.overallDiscount > 0
//           ? salesState.overallDiscount.toString()
//           : '',
//     );
//   }

//   @override
//   void dispose() {
//     _discountController.dispose();
//     _discountNode.dispose();
//     super.dispose();
//   }

//   // Check if discount should be disabled
//   bool get _isDiscountDisabled {
//     final salesState = ref.read(salesProvider);
//     // Only check totalAmount (before discount), not finalAmount (after discount)
//     return salesState.totalAmount <= 0;
//   }

//   void _updateDiscount(String value) {
//     _isUserTyping = true;

//     final salesState = ref.read(salesProvider);
//     final inputValue = double.tryParse(value) ?? 0;
//     double actualDiscount = 0;
//     String discountType = 'None';

//     if (_isPercentageDiscount) {
//       // Calculate percentage discount
//       if (inputValue > 100) {
//         actualDiscount = round2(salesState.totalAmount);
//         discountType = 'Percentage';
//       } else if (inputValue > 0) {
//         actualDiscount = round2((salesState.totalAmount * inputValue) / 100);
//         discountType = 'Percentage';
//       } else {
//         discountType = 'None';
//       }
//     } else {
//       // Fixed price discount
//       if (inputValue > 0) {
//         // Ensure discount doesn't exceed total amount
//         actualDiscount = round2(
//           inputValue.clamp(0, salesState.totalAmount).toDouble(),
//         );
//         discountType = 'Fixed';
//       } else {
//         discountType = 'None';
//       }
//     }

//     ref
//         .read(salesProvider.notifier)
//         .updateOverallDiscount(actualDiscount, discountType: discountType);

//     // Reset flag after a delay
//     Future.delayed(const Duration(milliseconds: 500), () {
//       if (mounted) {
//         _isUserTyping = false;
//       }
//     });
//   }

//   void _selectDiscountMode({required bool percentage}) {
//     setState(() {
//       _isPercentageDiscount = percentage;
//       _discountController.clear();
//     });
//     ref.read(salesProvider.notifier).updateOverallDiscount(0);
//   }

//   Widget _modeSegment(String label, bool selected, VoidCallback? onTap) {
//     return Expanded(
//       child: GestureDetector(
//         behavior: HitTestBehavior.opaque,
//         onTap: onTap,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 200),
//           padding: const EdgeInsets.symmetric(vertical: 11),
//           decoration: BoxDecoration(
//             color: selected
//                 ? AppTheme.getCardColor(context)
//                 : Colors.transparent,
//             borderRadius: BorderRadius.circular(9),
//             boxShadow: selected
//                 ? [
//                     BoxShadow(
//                       color: Colors.black.withValues(alpha: 0.08),
//                       blurRadius: 6,
//                       offset: const Offset(0, 2),
//                     ),
//                   ]
//                 : null,
//           ),
//           child: Text(
//             label,
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 13.5,
//               fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
//               color: onTap == null
//                   ? AppTheme.getSecondaryTextColor(context)
//                         .withValues(alpha: 0.6)
//                   : (selected
//                         ? AppTheme.primaryBlue
//                         : AppTheme.getSecondaryTextColor(context)),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _totalRow(
//     String label,
//     String value, {
//     Color? color,
//     FontWeight? weight,
//     Widget? leading,
//   }) {
//     final base = color ?? AppTheme.getSecondaryTextColor(context);
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               if (leading != null) ...[leading, const SizedBox(width: 6)],
//               Text(
//                 label,
//                 style: TextStyle(
//                   fontSize: 13.5,
//                   fontWeight: weight ?? FontWeight.w500,
//                   color: base,
//                 ),
//               ),
//             ],
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 13.5,
//               fontWeight: weight ?? FontWeight.w600,
//               color: color ?? AppTheme.getPrimaryTextColor(context),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final salesState = ref.watch(salesProvider);
//     final isDiscountDisabled = _isDiscountDisabled;

//     // Update text field when discount changes from provider
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (isDiscountDisabled) {
//         if (_discountController.text.isNotEmpty) {
//           _discountController.clear();
//         }
//         return;
//       }

//       // Skip updates when user is actively typing
//       if (_isUserTyping) return;

//       final currentText = _discountController.text;
//       final providerDiscount = salesState.overallDiscount;

//       if (providerDiscount > 0) {
//         String displayValue;
//         if (_isPercentageDiscount) {
//           // Show percentage value
//           final percentage = (providerDiscount / salesState.totalAmount) * 100;
//           displayValue = percentage
//               .toStringAsFixed(1)
//               .replaceAll(RegExp(r'\.?0+$'), '');
//         } else {
//           // Show fixed amount
//           displayValue = providerDiscount
//               .toStringAsFixed(2)
//               .replaceAll(RegExp(r'\.?0+$'), '');
//         }

//         if (currentText != displayValue) {
//           _discountController.text = displayValue;
//         }
//       } else if (currentText.isNotEmpty) {
//         _discountController.clear();
//       }
//     });

//     final disabledBorder = AppTheme.getSecondaryTextColor(context)
//         .withValues(alpha: 0.3);

//     OutlineInputBorder border(Color c, {double w = 1}) => OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: BorderSide(color: c, width: w),
//     );

//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Handle
//           Center(
//             child: Container(
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: AppTheme.getBorderColor(context),
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),

//           // Title + customer
//           Text(
//             'Order Summary',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w800,
//               letterSpacing: -0.3,
//               color: AppTheme.getPrimaryTextColor(context),
//             ),
//           ),
//           const SizedBox(height: 12),
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: AppTheme.getSurfaceColor(context),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   width: 34,
//                   height: 34,
//                   decoration: BoxDecoration(
//                     color: AppTheme.primaryBlue.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: const Icon(
//                     Icons.person_outline,
//                     color: AppTheme.primaryBlue,
//                     size: 18,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Customer',
//                         style: TextStyle(
//                           fontSize: 11.5,
//                           color: AppTheme.getSecondaryTextColor(context),
//                         ),
//                       ),
//                       Text(
//                         widget.customerName,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w600,
//                           color: AppTheme.getPrimaryTextColor(context),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 20),

//           // Discount
//           // Row(
//           //   children: [
//           //     Text(
//           //       'Discount',
//           //       style: TextStyle(
//           //         fontSize: 14,
//           //         fontWeight: FontWeight.w700,
//           //         color: isDiscountDisabled
//           //             ? AppTheme.getSecondaryTextColor(context)
//           //             : AppTheme.getPrimaryTextColor(context),
//           //       ),
//           //     ),
//           //     if (isDiscountDisabled) ...[
//           //       const SizedBox(width: 6),
//           //       Icon(
//           //         Icons.info_outline,
//           //         size: 15,
//           //         color: AppTheme.getSecondaryTextColor(context),
//           //       ),
//           //     ],
//           //   ],
//           // ),
//           // const SizedBox(height: 8),
//           // Container(
//           //   padding: const EdgeInsets.all(4),
//           //   decoration: BoxDecoration(
//           //     color: AppTheme.getSurfaceColor(context),
//           //     borderRadius: BorderRadius.circular(12),
//           //   ),
//           //   child: Row(
//           //     children: [
//           //       _modeSegment(
//           //         'Fixed (Rs)',
//           //         !_isPercentageDiscount && !isDiscountDisabled,
//           //         isDiscountDisabled
//           //             ? null
//           //             : () => _selectDiscountMode(percentage: false),
//           //       ),
//           //       _modeSegment(
//           //         'Percentage (%)',
//           //         _isPercentageDiscount && !isDiscountDisabled,
//           //         isDiscountDisabled
//           //             ? null
//           //             : () => _selectDiscountMode(percentage: true),
//           //       ),
//           //     ],
//           //   ),
//           // ),
//           // const SizedBox(height: 10),
//           // TextField(
//           //   controller: _discountController,
//           //   enabled: !isDiscountDisabled,
//           //   keyboardType: const TextInputType.numberWithOptions(decimal: true),
//           //   decoration: InputDecoration(
//           //     hintText: isDiscountDisabled
//           //         ? 'Discount not available'
//           //         : (_isPercentageDiscount
//           //               ? 'Enter percentage'
//           //               : 'Enter amount'),
//           //     isDense: true,
//           //     prefixText: _isPercentageDiscount ? '' : 'Rs. ',
//           //     suffixText: _isPercentageDiscount ? '%' : '',
//           //     border: border(
//           //       isDiscountDisabled
//           //           ? disabledBorder
//           //           : AppTheme.getBorderColor(context),
//           //     ),
//           //     enabledBorder: border(AppTheme.getBorderColor(context)),
//           //     focusedBorder: border(AppTheme.primaryBlue, w: 2),
//           //     disabledBorder: border(disabledBorder),
//           //     contentPadding: const EdgeInsets.symmetric(
//           //       horizontal: 14,
//           //       vertical: 12,
//           //     ),
//           //     filled: isDiscountDisabled,
//           //     fillColor: isDiscountDisabled
//           //         ? AppTheme.getSecondaryTextColor(context)
//           //               .withValues(alpha: 0.08)
//           //         : null,
//           //   ),
//           //   style: TextStyle(
//           //     fontSize: 15,
//           //     color: isDiscountDisabled
//           //         ? AppTheme.getSecondaryTextColor(context)
//           //         : AppTheme.getPrimaryTextColor(context),
//           //   ),
//           //   onChanged: isDiscountDisabled ? null : _updateDiscount,
//           //   onTap: () {
//           //     // Set typing flag when user taps the field
//           //     _isUserTyping = true;
//           //   },
//           //   inputFormatters: [
//           //     // Only allow digits and decimal point
//           //     FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}$')),
//           //   ],
//           //   focusNode: _discountNode,
//           //   onEditingComplete: () {
//           //     // Handle percentage validation when user finishes editing
//           //     if (_isPercentageDiscount) {
//           //       final inputValue =
//           //           double.tryParse(_discountController.text) ?? 0;
//           //       if (inputValue > 100) {
//           //         _discountController.text = '100';
//           //         _updateDiscount('100');
//           //       }
//           //     }
//           //     FocusScope.of(context).unfocus();
//           //     _isUserTyping = false;
//           //   },
//           // ),
//           // if (isDiscountDisabled) ...[
//           //   const SizedBox(height: 6),
//           //   Text(
//           //     'Discount is not available when cart total is zero or negative',
//           //     style: TextStyle(
//           //       fontSize: 12,
//           //       fontStyle: FontStyle.italic,
//           //       color: AppTheme.getSecondaryTextColor(context),
//           //     ),
//           //   ),
//           // ] else if (_isPercentageDiscount) ...[
//           //   const SizedBox(height: 6),
//           //   Text(
//           //     'Maximum 100% discount allowed',
//           //     style: TextStyle(
//           //       fontSize: 12,
//           //       color: AppTheme.getSecondaryTextColor(context),
//           //     ),
//           //   ),
//           // ],

//           // const SizedBox(height: 20),

//           // Totals
//           Container(
//             padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
//             decoration: BoxDecoration(
//               color: AppTheme.getSurfaceColor(context),
//               borderRadius: BorderRadius.circular(14),
//             ),
//             child: Column(
//               children: [
//                 _totalRow(
//                   'Total Items',
//                   '${salesState.itemCount} (${salesState.totalQuantity} qty)',
//                 ),
//                 if (salesState.totalFreeQuantity > 0)
//                   _totalRow(
//                     'Free Items',
//                     '${salesState.totalFreeQuantity} qty',
//                     color: AppTheme.successGreen,
//                     weight: FontWeight.w600,
//                     leading: Icon(
//                       Icons.card_giftcard,
//                       size: 15,
//                       color: AppTheme.successGreen,
//                     ),
//                   ),
//                 _totalRow(
//                   'Gross Total',
//                   'Rs.${salesState.grossAmount.toStringAsFixed(2)}',
//                 ),
//                 if (salesState.totalReturnAmount > 0) ...[
//                   _totalRow(
//                     'Total Returns',
//                     '(-Rs.${salesState.totalReturnAmount.toStringAsFixed(2)})',
//                     color: AppTheme.errorRed,
//                   ),
//                   _totalRow(
//                     'Net Total',
//                     'Rs.${salesState.totalAmount.toStringAsFixed(2)}',
//                     color: AppTheme.getPrimaryTextColor(context),
//                   ),
//                 ],
//                 if (salesState.overallDiscount > 0)
//                   _totalRow(
//                     'Discount',
//                     '-Rs.${salesState.overallDiscount.toStringAsFixed(2)}',
//                     color: AppTheme.errorRed,
//                   ),
//                 const SizedBox(height: 6),
//                 Divider(color: AppTheme.getBorderColor(context)),
//                 const SizedBox(height: 6),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     Text(
//                       'Final Amount',
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700,
//                         color: AppTheme.getPrimaryTextColor(context),
//                       ),
//                     ),
//                     Text(
//                       'Rs.${salesState.finalAmount.toStringAsFixed(2)}',
//                       style: const TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.w800,
//                         letterSpacing: -0.3,
//                         color: AppTheme.primaryBlue,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(height: 20),

//           if (_isProcessing)
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//               margin: const EdgeInsets.only(bottom: 12),
//               decoration: BoxDecoration(
//                 color: AppTheme.primaryBlue.withValues(alpha: 0.08),
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(
//                   color: AppTheme.primaryBlue.withValues(alpha: 0.25),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   const SizedBox(
//                     width: 16,
//                     height: 16,
//                     child: CircularProgressIndicator(strokeWidth: 2),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: Text(
//                       _processingStatus ?? 'Processing order...',
//                       style: const TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w600,
//                         color: AppTheme.primaryBlue,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//           // Action buttons
//           PopScope(
//             canPop: !_isProcessing,
//             child: Row(
//               children: [
//                 Expanded(
//                   child: SizedBox(
//                     height: 52,
//                     child: OutlinedButton(
//                       onPressed: _isProcessing
//                           ? null
//                           : () => Navigator.pop(context),
//                       style: OutlinedButton.styleFrom(
//                         side: BorderSide(
//                           color: AppTheme.getBorderColor(context),
//                         ),
//                         foregroundColor: AppTheme.getPrimaryTextColor(context),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       child: const Text(
//                         'Back',
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   flex: 2,
//                   child: SizedBox(
//                     height: 52,
//                     child: ElevatedButton(
//                       onPressed:
//                           salesState.hasItems &&
//                               !salesState.isLoading &&
//                               !_isProcessing
//                           ? () async {
//                               setState(() {
//                                 _isProcessing = true;
//                                 _processingStatus = 'Saving order...';
//                               });
//                               try {
//                                 await widget.onConfirmOrder(salesState, (
//                                   status,
//                                 ) {
//                                   if (mounted) {
//                                     setState(() => _processingStatus = status);
//                                   }
//                                 });
//                               } finally {
//                                 if (mounted) {
//                                   setState(() {
//                                     _isProcessing = false;
//                                     _processingStatus = null;
//                                   });
//                                 }
//                               }
//                             }
//                           : null,
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         backgroundColor: AppTheme.successGreen,
//                         foregroundColor: Colors.white,
//                         disabledBackgroundColor: AppTheme.successGreen
//                             .withValues(alpha: 0.6),
//                         disabledForegroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       child: _isProcessing || salesState.isLoading
//                           ? Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 const SizedBox(
//                                   height: 18,
//                                   width: 18,
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                     valueColor: AlwaysStoppedAnimation<Color>(
//                                       Colors.white,
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(width: 8),
//                                 Flexible(
//                                   child: Text(
//                                     _processingStatus ?? 'Processing...',
//                                     overflow: TextOverflow.ellipsis,
//                                     style: const TextStyle(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             )
//                           : const Text(
//                               'Confirm',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w700,
//                               ),
//                             ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // Bottom safe area padding
//           SizedBox(height: MediaQuery.of(context).padding.bottom),
//         ],
//       ),
//     );
//   }
// }

// Cart Screen V2

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/cart_item.dart';
import 'package:mobile_sales_app/business_logic/models/stock_check_result.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/printer_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/receipt_template_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sale_order_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/core/services/location_service.dart';
import 'package:mobile_sales_app/core/utils/currency_rounding.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/ui/widgets/receipt_preview_print_dialog.dart';

const double _kContentMaxWidth = 800;

final _invalidDiscountErrorsProvider = StateProvider<Map<int, String>>(
  (ref) => {},
);

SnackBar _statusSnackBar({
  required String title,
  required List<Widget> details,
  required Color color,
  SnackBarAction? action,
}) {
  return SnackBar(
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        ...details,
      ],
    ),
    backgroundColor: color,
    duration: const Duration(seconds: 5),
    margin: const EdgeInsets.all(16),
    action: action,
  );
}

Text _snackLine(String text, {double size = 13.5, FontWeight? weight}) => Text(
  text,
  style: TextStyle(fontSize: size, fontWeight: weight, color: Colors.white),
);

class CartScreen extends ConsumerStatefulWidget {
  final String customerName;
  final String customerId;

  const CartScreen({
    super.key,
    required this.customerName,
    required this.customerId,
  });

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_initialized) {
        ref
            .read(salesProvider.notifier)
            .initializeForCustomer(widget.customerId);
        _initialized = true;
      }
    });
  }

  void _showAddProductsScreen(BuildContext context, WidgetRef ref) async {
    await ref.read(itemProvider.notifier).loadAllItems();
    if (!context.mounted) return;
    context.push(
      RouteNames.addProductsWithParams(widget.customerId, widget.customerName),
    );
  }

  Future<void> saveInvoiceAndPayment(
    BuildContext context,
    WidgetRef ref,
    SalesState salesState,
  ) async {
    try {
      final payment = ref.read(paymentProvider);
      final paymentRepo = ref.read(paymentRepositoryProvider);
      final numberService = ref.read(numberGeneratorServiceProvider);

      final numbers = await numberService.generateSalesAndInvoiceNumbers();
      ref
          .read(paymentProvider.notifier)
          .setInvoiceAndSalesNumbers(
            invoiceNo: numbers['invoiceNo']!,
            salesNo: numbers['salesNo']!,
          );

      final location = await LocationService().getCurrentLocation();

      final savedNumbers = await paymentRepo.saveInvoiceAndPayment(
        payment: payment,
        salesState: salesState,
        customerCode: widget.customerId,
        latitude: location?.latitude ?? 0.0,
        longitude: location?.longitude ?? 0.0,
      );

      await paymentRepo.confirmPayment(
        salesNo: savedNumbers['salesNo']!,
        invoiceNo: savedNumbers['invoiceNo']!,
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          _statusSnackBar(
            title: 'Payment completed',
            color: AppTheme.successGreen,
            details: [
              _snackLine('Invoice: ${savedNumbers['invoiceNo']}'),
              _snackLine('Sales: ${savedNumbers['salesNo']}'),
              _snackLine('Customer: ${widget.customerName}'),
              _snackLine(
                'Amount: Rs.${salesState.finalAmount.toStringAsFixed(2)}',
                weight: FontWeight.w600,
              ),
            ],
          ),
        );
      }

      ref.read(salesProvider.notifier).clearAllSalesData();
      ref.read(paymentProvider.notifier).reset();

      if (context.mounted) {
        context.go(RouteNames.home);
      }
    } catch (e) {
      Logger().e('Error saving payment: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          _statusSnackBar(
            title: 'Payment Failed',
            color: AppTheme.errorRed,
            details: [
              _snackLine('Error: ${e.toString()}'),
              const SizedBox(height: 4),
              _snackLine('Please try again or contact support.', size: 12),
            ],
            action: SnackBarAction(
              label: 'Dismiss',
              textColor: Colors.white,
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              },
            ),
          ),
        );
      }
    }
  }

  String _formatCheckoutError(Object error) {
    final msg = error.toString().replaceFirst('Exception: ', '').trim();
    return msg.isEmpty ? 'Something went wrong. Please try again.' : msg;
  }

  void _showCheckoutBottomSheet(BuildContext screenContext, WidgetRef ref) {
    String? savedLocalSalesNo;

    showModalBottomSheet(
      context: screenContext,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(maxWidth: 600),
      builder: (sheetContext) => Container(
        decoration: BoxDecoration(
          color: AppTheme.getCardColor(sheetContext),
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppTheme.radiusSheet),
          ),
        ),
        child: DraggableScrollableSheet(
          initialChildSize: 0.72,
          minChildSize: 0.48,
          maxChildSize: 0.92,
          expand: false,
          builder: (scrollContext, scrollController) => SingleChildScrollView(
            controller: scrollController,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
              ),
              child: _CartSummary(
                customerName: widget.customerName,
                onConfirmOrder: (salesState, onStatusUpdate) async {
                  final repository = ref.read(saleOrderRepositoryProvider);

                  if (savedLocalSalesNo == null) {
                    onStatusUpdate('Checking live stock...');
                    late final StockCheckResult stockResult;
                    try {
                      stockResult = await repository.checkOrderStock(
                        salesState: salesState,
                      );
                    } catch (error) {
                      if (sheetContext.mounted) {
                        await AppDialogs.showError(
                          context: sheetContext,
                          title: 'Stock Check Failed',
                          message: _formatCheckoutError(error),
                        );
                      }
                      return;
                    }

                    if (!stockResult.available) {
                      if (sheetContext.mounted) {
                        Navigator.of(sheetContext).pop();
                      }
                      if (screenContext.mounted) {
                        await _showInsufficientStockDialog(
                          screenContext,
                          stockResult,
                        );
                      }
                      return;
                    }
                  }

                  try {
                    if (savedLocalSalesNo == null) {
                      onStatusUpdate('Saving order...');
                      savedLocalSalesNo = await repository.saveOrderLocally(
                        salesState: salesState,
                        customerCode: widget.customerId,
                      );
                    }

                    onStatusUpdate('Uploading order...');
                    await repository.uploadOrder(
                      salesState: salesState,
                      customerCode: widget.customerId,
                      localSalesNo: savedLocalSalesNo,
                    );
                  } catch (error) {
                    if (sheetContext.mounted) {
                      await AppDialogs.showError(
                        context: sheetContext,
                        title: 'Order Upload Failed',
                        message: _formatCheckoutError(error),
                      );
                    }
                    return;
                  }

                  final localSalesNo = savedLocalSalesNo!;
                  final printerState = ref.read(printerProvider);

                  onStatusUpdate('Preparing print...');
                  final generated = await ref
                      .read(receiptTemplateProvider.notifier)
                      .generateSalesOrderReceipt(
                        salesNo: localSalesNo,
                        customerCode: widget.customerId,
                      );

                  bool immediatePrintSuccess = false;
                  String? immediatePrintError;

                  if (printerState.config.immediatePrint) {
                    if (!printerState.hasSavedPrinter) {
                      immediatePrintError =
                          'No Bluetooth printer configured in Settings.';
                    } else if (generated) {
                      onStatusUpdate('Printing sales order...');
                      immediatePrintSuccess = await ref
                          .read(receiptTemplateProvider.notifier)
                          .printCurrentReceipt();
                      if (!immediatePrintSuccess) {
                        immediatePrintError =
                            ref.read(receiptTemplateProvider).error ??
                            ref.read(printerProvider).error;
                      }
                    } else {
                      immediatePrintError = ref
                          .read(receiptTemplateProvider)
                          .error;
                    }
                  }

                  ref.read(salesProvider.notifier).clearAllSalesData();
                  ref.read(paymentProvider.notifier).reset();

                  if (sheetContext.mounted) {
                    Navigator.of(sheetContext).pop();
                  }

                  if (!screenContext.mounted) return;

                  if (printerState.config.immediatePrint) {
                    ScaffoldMessenger.of(screenContext).showSnackBar(
                      SnackBar(
                        content: Text(
                          immediatePrintSuccess
                              ? 'Sales order uploaded & printed successfully.'
                              : 'Sales order uploaded. Print skipped: ${immediatePrintError ?? 'Printer unavailable'}',
                        ),
                        backgroundColor: immediatePrintSuccess
                            ? AppTheme.successGreen
                            : AppTheme.warningAmber,
                      ),
                    );
                  } else {
                    final preview = ref
                        .read(receiptTemplateProvider)
                        .generatedReceipt;
                    if (generated && preview != null) {
                      await ReceiptPreviewPrintDialog.show(
                        screenContext,
                        receiptPreview: preview,
                        defaultDuplicate: false,
                      );
                    }
                    if (!screenContext.mounted) return;
                    ScaffoldMessenger.of(screenContext).showSnackBar(
                      const SnackBar(
                        content: Text('Sales order uploaded successfully.'),
                        backgroundColor: AppTheme.successGreen,
                      ),
                    );
                  }

                  if (!screenContext.mounted) return;
                  screenContext.go(RouteNames.home);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showInsufficientStockDialog(
    BuildContext context,
    StockCheckResult stockResult,
  ) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final error = AppTheme.getErrorColor(dialogContext);
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: AppTheme.getTonalIconDecoration(
                        dialogContext,
                        error,
                      ),
                      child: Icon(
                        Icons.inventory_2_outlined,
                        color: error,
                        size: 21,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Insufficient Stock',
                            style: Theme.of(dialogContext).textTheme.titleLarge,
                          ),
                          Text(
                            'Adjust quantities to continue',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: AppTheme.getSecondaryTextColor(
                                dialogContext,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (stockResult.insufficientItems.isEmpty)
                  Text(
                    stockResult.message,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: AppTheme.getSecondaryTextColor(dialogContext),
                    ),
                  )
                else
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.38,
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: stockResult.insufficientItems.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (_, index) {
                        final item = stockResult.insufficientItems[index];
                        final title = item.description.isNotEmpty
                            ? item.description
                            : item.code;
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13.5,
                                        color: AppTheme.getPrimaryTextColor(
                                          dialogContext,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      item.code,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: AppTheme.getTertiaryTextColor(
                                          dialogContext,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'Req: ${item.requestedQty.toStringAsFixed(0)}',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: error,
                                    ),
                                  ),
                                  Text(
                                    'Avail: ${item.balanceStock.toStringAsFixed(0)}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.getSecondaryTextColor(
                                        dialogContext,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(dialogContext).pop(),
                    child: const Text('Adjust Cart'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    final primary = AppTheme.getPrimaryColor(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_bag_outlined,
                size: 36,
                color: primary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Your cart is empty',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(
              'Add products to start building this order.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _showAddProductsScreen(context, ref),
              icon: const Icon(Icons.add_rounded, size: 20),
              label: const Text('Add Products'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartList(SalesState salesState) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
      itemCount: salesState.cartItems.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10, left: 2),
            child: Row(
              children: [
                Text(
                  '${salesState.itemCount} ${salesState.itemCount == 1 ? 'item' : 'items'} · ${salesState.totalQuantity} units',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.getSecondaryTextColor(context),
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => _showAddProductsScreen(context, ref),
                  icon: const Icon(Icons.add_rounded, size: 17),
                  label: const Text('Add more'),
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
          );
        }
        final cartItem = salesState.cartItems[index - 1];
        return _CartItemCard(
          key: ValueKey(cartItem.item.indexNo),
          cartItem: cartItem,
        );
      },
    );
  }

  Widget _buildBottomBar(SalesState salesState) {
    final negative = salesState.wouldBeNegative;
    final error = AppTheme.getErrorColor(context);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        border: Border(
          top: BorderSide(color: AppTheme.getBorderColor(context)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _kContentMaxWidth),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Net Payable',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                'Rs.${salesState.finalAmount.toStringAsFixed(2)}',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.4,
                                  color: negative
                                      ? error
                                      : AppTheme.getPrimaryTextColor(context),
                                ),
                              ),
                            ),
                            if (negative) ...[
                              const SizedBox(width: 6),
                              Icon(
                                Icons.warning_amber_rounded,
                                color: error,
                                size: 18,
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: negative
                        ? null
                        : () async {
                            final invalidErrors = ref.read(
                              _invalidDiscountErrorsProvider,
                            );
                            final activeIds = salesState.cartItems
                                .map((c) => c.item.indexNo)
                                .toSet();
                            final activeError = invalidErrors.entries
                                .where((e) => activeIds.contains(e.key))
                                .firstOrNull;
                            if (activeError != null) {
                              final badItem = salesState.cartItems.firstWhere(
                                (c) => c.item.indexNo == activeError.key,
                              );
                              await AppDialogs.showWarning(
                                context: context,
                                title: 'Invalid Item Discount',
                                message:
                                    '${badItem.item.name}\n\n${activeError.value}',
                              );
                              return;
                            }
                            _showCheckoutBottomSheet(context, ref);
                          },
                    icon: Icon(
                      negative
                          ? Icons.block_rounded
                          : Icons.arrow_forward_rounded,
                      size: 19,
                    ),
                    iconAlignment: IconAlignment.end,
                    label: Text(negative ? 'Fix Returns' : 'Proceed'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final salesState = ref.watch(salesProvider);

    Future<bool> handleBackNavigation() async {
      final salesState = ref.read(salesProvider);
      if (!salesState.hasItems) {
        ref.read(salesProvider.notifier).clearAllSalesData();
        return true;
      }

      final shouldLeave = await AppDialogs.showConfirm(
        context: context,
        title: 'Cancel Sale?',
        message:
            'You have ${salesState.itemCount} items in your cart. Canceling will clear all items and discounts.',
        confirmText: 'Cancel Sale',
        cancelText: 'Keep Editing',
      );

      if (shouldLeave == true) {
        ref.read(salesProvider.notifier).clearAllSalesData();
        return true;
      }
      return false;
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await handleBackNavigation();
        if (shouldPop && context.mounted) {
          context.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Order Cart',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.getSecondaryTextColor(context),
                ),
              ),
              Text(
                widget.customerName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                  color: AppTheme.getPrimaryTextColor(context),
                ),
              ),
            ],
          ),
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(1),
            child: Divider(height: 1),
          ),
        ),
        body: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _kContentMaxWidth),
            child: salesState.cartItems.isEmpty
                ? _buildEmptyState()
                : _buildCartList(salesState),
          ),
        ),
        bottomNavigationBar: salesState.hasItems
            ? _buildBottomBar(salesState)
            : null,
      ),
    );
  }
}

class _CartItemCard extends ConsumerStatefulWidget {
  final SalesCartItem cartItem;

  const _CartItemCard({super.key, required this.cartItem});

  @override
  ConsumerState<_CartItemCard> createState() => _CartItemCardState();
}

class _CartItemCardState extends ConsumerState<_CartItemCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.cartItem;
    final primary = AppTheme.getPrimaryColor(context);
    final success = AppTheme.getSuccessColor(context);
    final warning = AppTheme.getWarningColor(context);
    final error = AppTheme.getErrorColor(context);
    final isPriceModified = (item.sellPrice - item.item.maxPrice).abs() > 0.009;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: AppTheme.getCardDecoration(context, isSelected: _isExpanded),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            borderRadius: BorderRadius.circular(AppTheme.radiusCard),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 10, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.item.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            height: 1.3,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        tooltip: 'Remove item',
                        onPressed: () => ref
                            .read(salesProvider.notifier)
                            .removeItemFromCart(item.item.indexNo),
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          size: 19,
                        ),
                        color: AppTheme.getTertiaryTextColor(context),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        item.item.code,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.getTertiaryTextColor(context),
                        ),
                      ),
                      Text(
                        '·',
                        style: TextStyle(
                          color: AppTheme.getTertiaryTextColor(context),
                        ),
                      ),
                      Text(
                        'Rs.${item.sellPrice.toStringAsFixed(2)} × ${item.quantity}',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: isPriceModified
                              ? warning
                              : AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                      if (item.discountAmount > 0) ...[
                        Text(
                          '·',
                          style: TextStyle(
                            color: AppTheme.getTertiaryTextColor(context),
                          ),
                        ),
                        Text(
                          item.discountPercent > 0
                              ? '-${item.discountPercent.toStringAsFixed(1)}% (Rs.${item.discountAmount.toStringAsFixed(2)}/u)'
                              : '-Rs.${item.discountAmount.toStringAsFixed(2)}/u',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.successGreen,
                          ),
                        ),
                      ],
                      if (item.freeQty > 0) ...[
                        Text(
                          '·',
                          style: TextStyle(
                            color: AppTheme.getTertiaryTextColor(context),
                          ),
                        ),
                        Text(
                          '+${item.freeQty} free',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: success,
                          ),
                        ),
                      ],
                      if (item.returnQuantity > 0) ...[
                        Text(
                          '·',
                          style: TextStyle(
                            color: AppTheme.getTertiaryTextColor(context),
                          ),
                        ),
                        Text(
                          'Return ${item.returnQuantity} (-Rs.${item.returnAmount.toStringAsFixed(2)})',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: error,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Row(
                      children: [
                        Text(
                          _isExpanded ? 'Hide controls' : 'Edit qty or price',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: primary,
                          ),
                        ),
                        const SizedBox(width: 2),
                        AnimatedRotation(
                          turns: _isExpanded ? 0.5 : 0,
                          duration: const Duration(milliseconds: 180),
                          child: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 18,
                            color: primary,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'Rs.${item.totalAmount.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.2,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _isExpanded
                ? Column(
                    children: [
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _QuantityControl(cartItem: item),
                            const SizedBox(height: 14),
                            _PriceControl(cartItem: item),
                            const SizedBox(height: 14),
                            _ItemDiscountControl(cartItem: item),
                          ],
                        ),
                      ),
                    ],
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color color;

  const _StepButton({
    required this.icon,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final disabledColor = AppTheme.getDisabledTextColor(context);

    return Material(
      color: enabled
          ? color.withValues(alpha: 0.1)
          : AppTheme.getSurfaceColor(context),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, color: enabled ? color : disabledColor, size: 20),
        ),
      ),
    );
  }
}

class _QuantityControl extends ConsumerStatefulWidget {
  final SalesCartItem cartItem;

  const _QuantityControl({required this.cartItem});

  @override
  ConsumerState<_QuantityControl> createState() => _QuantityControlState();
}

class _QuantityControlState extends ConsumerState<_QuantityControl> {
  late TextEditingController _controller;
  bool _showError = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.cartItem.quantity.toString(),
    );
  }

  @override
  void didUpdateWidget(_QuantityControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cartItem.quantity != widget.cartItem.quantity) {
      _controller.text = widget.cartItem.quantity.toString();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateQuantity(int newQuantity) {
    if (newQuantity < 0) {
      setState(() {
        _showError = true;
        _errorMessage = 'Quantity cannot be negative';
      });
      return;
    }
    setState(() {
      _showError = false;
      _errorMessage = null;
    });
    ref
        .read(salesProvider.notifier)
        .updateItemQuantity(widget.cartItem.item.indexNo, newQuantity);
  }

  @override
  Widget build(BuildContext context) {
    final primary = AppTheme.getPrimaryColor(context);
    final error = AppTheme.getErrorColor(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Quantity',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _StepButton(
              icon: Icons.remove_rounded,
              color: AppTheme.getPrimaryTextColor(context),
              onTap: widget.cartItem.quantity > 1
                  ? () => _updateQuantity(widget.cartItem.quantity - 1)
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: SizedBox(
                height: 44,
                child: TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 11,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _showError
                            ? error
                            : AppTheme.getBorderColor(context),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _showError ? error : primary,
                        width: 1.5,
                      ),
                    ),
                  ),
                  onChanged: (val) {
                    final qty = int.tryParse(val);
                    if (qty != null) {
                      _updateQuantity(qty);
                    } else {
                      setState(() {
                        _showError = true;
                        _errorMessage = val.isEmpty
                            ? 'Enter quantity'
                            : 'Invalid quantity';
                      });
                    }
                  },
                  onSubmitted: (val) {
                    final qty = int.tryParse(val);
                    if (qty != null) {
                      _updateQuantity(qty);
                    } else {
                      _controller.text = widget.cartItem.quantity.toString();
                      setState(() {
                        _showError = false;
                        _errorMessage = null;
                      });
                    }
                  },
                ),
              ),
            ),
            const SizedBox(width: 10),
            _StepButton(
              icon: Icons.add_rounded,
              color: primary,
              onTap: widget.cartItem.quantity < 999999
                  ? () => _updateQuantity(widget.cartItem.quantity + 1)
                  : null,
            ),
          ],
        ),
        if (_showError && _errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              _errorMessage!,
              style: TextStyle(fontSize: 11.5, color: error),
            ),
          ),
      ],
    );
  }
}

class _PriceControl extends ConsumerStatefulWidget {
  final SalesCartItem cartItem;

  const _PriceControl({required this.cartItem});

  @override
  ConsumerState<_PriceControl> createState() => _PriceControlState();
}

class _PriceControlState extends ConsumerState<_PriceControl> {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _showError = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.cartItem.sellPrice.toStringAsFixed(2),
    );
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(_PriceControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_focusNode.hasFocus &&
        (oldWidget.cartItem.sellPrice - widget.cartItem.sellPrice).abs() >
            0.009) {
      _controller.text = widget.cartItem.sellPrice.toStringAsFixed(2);
      _showError = false;
      _errorMessage = null;
    }
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus) {
      _applyPrice(_controller.text, resetOnInvalid: true);
      if (mounted) {
        _controller.text = widget.cartItem.sellPrice.toStringAsFixed(2);
      }
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _applyPrice(String raw, {bool resetOnInvalid = false}) {
    final parsed = double.tryParse(raw.trim());
    if (parsed == null) {
      if (resetOnInvalid) {
        _controller.text = widget.cartItem.sellPrice.toStringAsFixed(2);
        setState(() {
          _showError = false;
          _errorMessage = null;
        });
      } else {
        setState(() {
          _showError = true;
          _errorMessage = raw.trim().isEmpty ? 'Enter price' : 'Invalid price';
        });
      }
      return;
    }

    final validationError = SalesNotifier.validateItemPrice(
      widget.cartItem.item,
      parsed,
    );
    if (validationError != null) {
      if (resetOnInvalid) {
        _controller.text = widget.cartItem.sellPrice.toStringAsFixed(2);
        setState(() {
          _showError = false;
          _errorMessage = null;
        });
      } else {
        setState(() {
          _showError = true;
          _errorMessage = validationError;
        });
      }
      return;
    }

    setState(() {
      _showError = false;
      _errorMessage = null;
    });

    ref
        .read(salesProvider.notifier)
        .updateItemPrice(widget.cartItem.item.indexNo, parsed);
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.cartItem.item;
    final primary = AppTheme.getPrimaryColor(context);
    final error = AppTheme.getErrorColor(context);
    final isModified =
        (widget.cartItem.sellPrice - item.maxPrice).abs() > 0.009;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Unit Price',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
            const Spacer(),
            Text(
              'Rs.${item.minPrice.toStringAsFixed(2)} – Rs.${item.maxPrice.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 11.5,
                color: AppTheme.getTertiaryTextColor(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 44,
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d*\.?\d{0,2}'),
                    ),
                  ],
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                  decoration: InputDecoration(
                    prefixText: 'Rs. ',
                    prefixStyle: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 11,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _showError
                            ? error
                            : AppTheme.getBorderColor(context),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _showError ? error : primary,
                        width: 1.5,
                      ),
                    ),
                  ),
                  onChanged: (val) => _applyPrice(val),
                  onSubmitted: (val) => _applyPrice(val, resetOnInvalid: true),
                ),
              ),
            ),
            if (isModified) ...[
              const SizedBox(width: 8),
              Tooltip(
                message: 'Reset to Rs.${item.maxPrice.toStringAsFixed(2)}',
                child: IconButton(
                  onPressed: () {
                    _controller.text = item.maxPrice.toStringAsFixed(2);
                    _applyPrice(_controller.text);
                  },
                  icon: const Icon(Icons.restart_alt_rounded, size: 20),
                  color: primary,
                  style: IconButton.styleFrom(
                    backgroundColor: primary.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        if (_showError && _errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              _errorMessage!,
              style: TextStyle(fontSize: 11.5, color: error),
            ),
          ),
      ],
    );
  }
}

class _ItemDiscountControl extends ConsumerStatefulWidget {
  final SalesCartItem cartItem;

  const _ItemDiscountControl({required this.cartItem});

  @override
  ConsumerState<_ItemDiscountControl> createState() =>
      _ItemDiscountControlState();
}

class _ItemDiscountControlState extends ConsumerState<_ItemDiscountControl> {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _isPercentage = false;
  bool _showError = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _syncControllerFromCart();
    _focusNode.addListener(_onFocusChange);
  }

  void _syncControllerFromCart() {
    final item = widget.cartItem;
    final val = _isPercentage ? item.discountPercent : item.discountAmount;
    _controller = TextEditingController(
      text: val > 0 ? val.toStringAsFixed(2) : '',
    );
  }

  @override
  void didUpdateWidget(_ItemDiscountControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_focusNode.hasFocus) {
      final changed =
          (oldWidget.cartItem.discountAmount - widget.cartItem.discountAmount)
                  .abs() >
              0.009 ||
          (oldWidget.cartItem.sellPrice - widget.cartItem.sellPrice).abs() >
              0.009;
      if (changed) {
        final val = _isPercentage
            ? widget.cartItem.discountPercent
            : widget.cartItem.discountAmount;
        _controller.text = val > 0 ? val.toStringAsFixed(2) : '';
        _showError = false;
        _errorMessage = null;
      }
    }
  }

  void _setInvalidError(String? message) {
    final current = Map<int, String>.from(
      ref.read(_invalidDiscountErrorsProvider),
    );
    if (message == null) {
      if (current.remove(widget.cartItem.item.indexNo) != null) {
        ref.read(_invalidDiscountErrorsProvider.notifier).state = current;
      }
    } else {
      current[widget.cartItem.item.indexNo] = message;
      ref.read(_invalidDiscountErrorsProvider.notifier).state = current;
    }
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus) {
      _applyDiscount(_controller.text);
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _applyDiscount(String raw, {bool resetOnInvalid = false}) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      setState(() {
        _showError = false;
        _errorMessage = null;
      });
      _setInvalidError(null);
      ref.read(salesProvider.notifier).updateItemDiscount(
            widget.cartItem.item.indexNo,
            value: 0.0,
            isPercentage: _isPercentage,
          );
      return;
    }

    final parsed = double.tryParse(trimmed);
    if (parsed == null) {
      if (resetOnInvalid) {
        final current = _isPercentage
            ? widget.cartItem.discountPercent
            : widget.cartItem.discountAmount;
        _controller.text = current > 0 ? current.toStringAsFixed(2) : '';
        setState(() {
          _showError = false;
          _errorMessage = null;
        });
        _setInvalidError(null);
      } else {
        setState(() {
          _showError = true;
          _errorMessage = 'Invalid discount';
        });
        _setInvalidError('Invalid discount');
      }
      return;
    }

    final validationError = SalesNotifier.validateItemDiscount(
      widget.cartItem.item,
      widget.cartItem.sellPrice,
      value: parsed,
      isPercentage: _isPercentage,
    );
    if (validationError != null) {
      if (resetOnInvalid) {
        final current = _isPercentage
            ? widget.cartItem.discountPercent
            : widget.cartItem.discountAmount;
        _controller.text = current > 0 ? current.toStringAsFixed(2) : '';
        setState(() {
          _showError = false;
          _errorMessage = null;
        });
        _setInvalidError(null);
      } else {
        setState(() {
          _showError = true;
          _errorMessage = validationError;
        });
        _setInvalidError(validationError);
      }
      return;
    }

    setState(() {
      _showError = false;
      _errorMessage = null;
    });
    _setInvalidError(null);

    ref.read(salesProvider.notifier).updateItemDiscount(
          widget.cartItem.item.indexNo,
          value: parsed,
          isPercentage: _isPercentage,
        );
  }

  void _toggleMode(bool nextIsPercentage) {
    if (_isPercentage == nextIsPercentage) return;
    setState(() {
      _isPercentage = nextIsPercentage;
      _showError = false;
      _errorMessage = null;
      _setInvalidError(null);
      final val = _isPercentage
          ? widget.cartItem.discountPercent
          : widget.cartItem.discountAmount;
      _controller.text = val > 0 ? val.toStringAsFixed(2) : '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final primary = colorScheme.primary;
    final error = colorScheme.error;
    final item = widget.cartItem.item;
    final sellPrice = widget.cartItem.sellPrice;
    final maxAllowedRs = item.minPrice > 0
        ? (sellPrice - item.minPrice).clamp(0.0, sellPrice)
        : sellPrice;
    final maxAllowedPct = sellPrice > 0 ? (maxAllowedRs / sellPrice) * 100 : 0.0;
    final hasDiscount = widget.cartItem.discountAmount > 0;
    final borderColor = _showError ? error : colorScheme.outlineVariant;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Item Discount',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
            const Spacer(),
            Text(
              _isPercentage
                  ? 'Max: ${maxAllowedPct.toStringAsFixed(1)}%'
                  : 'Max: Rs.${maxAllowedRs.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 11.5,
                color: AppTheme.getTertiaryTextColor(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              height: 44,
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.45,
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _DiscountModeTab(
                    label: 'Rs.',
                    selected: !_isPercentage,
                    onTap: () => _toggleMode(false),
                  ),
                  _DiscountModeTab(
                    label: '%',
                    selected: _isPercentage,
                    onTap: () => _toggleMode(true),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SizedBox(
                height: 44,
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d*\.?\d{0,2}'),
                    ),
                  ],
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                  decoration: InputDecoration(
                    hintText: _isPercentage ? '0.00 %' : '0.00 / unit',
                    prefixText: _isPercentage ? null : 'Rs. ',
                    suffixText: _isPercentage ? '%' : null,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: borderColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _showError ? error : primary,
                        width: 1.5,
                      ),
                    ),
                  ),
                  onChanged: (val) => _applyDiscount(val),
                  onSubmitted: (val) =>
                      _applyDiscount(val, resetOnInvalid: true),
                ),
              ),
            ),
            if (hasDiscount) ...[
              const SizedBox(width: 8),
              Tooltip(
                message: 'Clear discount',
                child: IconButton(
                  onPressed: () {
                    _controller.clear();
                    _applyDiscount('');
                  },
                  icon: const Icon(Icons.close_rounded, size: 20),
                  color: error,
                  style: IconButton.styleFrom(
                    backgroundColor: error.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        if (hasDiscount) ...[
          const SizedBox(height: 6),
          Text(
            'Effective price: Rs.${widget.cartItem.effectiveUnitPrice.toStringAsFixed(2)} / unit · Total discount: Rs.${widget.cartItem.totalDiscount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: AppTheme.successGreen,
            ),
          ),
        ],
        if (_showError && _errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              _errorMessage!,
              style: TextStyle(fontSize: 11.5, color: error),
            ),
          ),
      ],
    );
  }
}

class _DiscountModeTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _DiscountModeTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? primary : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: selected
                ? Colors.white
                : AppTheme.getSecondaryTextColor(context),
          ),
        ),
      ),
    );
  }
}

class _CartSummary extends ConsumerStatefulWidget {
  final String customerName;
  final Future<void> Function(
    SalesState salesState,
    void Function(String status) onStatusUpdate,
  )
  onConfirmOrder;

  const _CartSummary({
    required this.customerName,
    required this.onConfirmOrder,
  });

  @override
  ConsumerState<_CartSummary> createState() => _CartSummaryState();
}

class _CartSummaryState extends ConsumerState<_CartSummary> {
  bool _isProcessing = false;
  String? _processingStatus;

  Widget _totalRow(
    BuildContext context,
    String label,
    String value, {
    Color? color,
    FontWeight? weight,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: weight ?? FontWeight.w500,
              color: color ?? AppTheme.getSecondaryTextColor(context),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: weight ?? FontWeight.w600,
              color: color ?? AppTheme.getPrimaryTextColor(context),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final salesState = ref.watch(salesProvider);
    final finalAmount = round2(salesState.finalAmount);
    final primary = AppTheme.getPrimaryColor(context);
    final success = AppTheme.getSuccessColor(context);
    final error = AppTheme.getErrorColor(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.getBorderColor(context),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Order Summary',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: AppTheme.getTonalIconDecoration(context, primary),
                child: Icon(Icons.storefront_rounded, color: primary, size: 19),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Customer',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppTheme.getTertiaryTextColor(context),
                      ),
                    ),
                    Text(
                      widget.customerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(height: 1),
          const SizedBox(height: 10),

          _totalRow(
            context,
            'Items',
            '${salesState.itemCount} (${salesState.totalQuantity} units)',
          ),
          if (salesState.totalFreeQuantity > 0)
            _totalRow(
              context,
              'Free Issue',
              '${salesState.totalFreeQuantity} units',
              color: success,
              weight: FontWeight.w600,
            ),
          _totalRow(
            context,
            'Gross Total',
            'Rs.${salesState.grossAmount.toStringAsFixed(2)}',
          ),
          if (salesState.totalReturnAmount > 0) ...[
            _totalRow(
              context,
              'Returns',
              '-Rs.${salesState.totalReturnAmount.toStringAsFixed(2)}',
              color: error,
            ),
            _totalRow(
              context,
              'Net Total',
              'Rs.${salesState.totalAmount.toStringAsFixed(2)}',
              color: AppTheme.getPrimaryTextColor(context),
            ),
          ],
          if (salesState.overallDiscount > 0)
            _totalRow(
              context,
              'Discount',
              '-Rs.${salesState.overallDiscount.toStringAsFixed(2)}',
              color: error,
            ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'Final Amount',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.getPrimaryTextColor(context),
                ),
              ),
              Text(
                'Rs.${finalAmount.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  color: primary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          if (_isProcessing)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              margin: const EdgeInsets.only(bottom: 14),
              decoration: AppTheme.getTonalIconDecoration(
                context,
                primary,
                radius: AppTheme.radiusMd,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _processingStatus ?? 'Processing order...',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          PopScope(
            canPop: !_isProcessing,
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isProcessing
                        ? null
                        : () => Navigator.pop(context),
                    child: const Text('Back'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed:
                        salesState.hasItems &&
                            !salesState.isLoading &&
                            !_isProcessing
                        ? () async {
                            setState(() {
                              _isProcessing = true;
                              _processingStatus = 'Saving order...';
                            });
                            try {
                              await widget.onConfirmOrder(salesState, (status) {
                                if (mounted) {
                                  setState(() => _processingStatus = status);
                                }
                              });
                            } finally {
                              if (mounted) {
                                setState(() {
                                  _isProcessing = false;
                                  _processingStatus = null;
                                });
                              }
                            }
                          }
                        : null,
                    child: _isProcessing || salesState.isLoading
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(
                                height: 16,
                                width: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  _processingStatus ?? 'Processing...',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          )
                        : const Text('Confirm Order'),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }
}
