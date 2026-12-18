// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:mobile_sales_app/business_logic/providers/printer_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/receipt_template_provider.dart';
// import 'package:mobile_sales_app/repository/receipt_template_repository.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/ui/widgets/receipt_preview_print_dialog.dart';

// class PrintHistoryScreen extends ConsumerStatefulWidget {
//   const PrintHistoryScreen({super.key});

//   @override
//   ConsumerState<PrintHistoryScreen> createState() => _PrintHistoryScreenState();
// }

// class _PrintHistoryScreenState extends ConsumerState<PrintHistoryScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   bool _isLoading = true;
//   String? _error;
//   List<SalesOrderHistoryItem> _salesOrders = [];
//   List<CollectionReceiptHistoryItem> _collectionReceipts = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadHistory();
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   Future<void> _loadHistory() async {
//     setState(() {
//       _isLoading = true;
//       _error = null;
//     });

//     try {
//       final repo = ref.read(receiptTemplateRepositoryProvider);
//       final query = _searchController.text;
//       final results = await Future.wait([
//         repo.getSalesOrderHistory(query: query),
//         repo.getCollectionReceiptHistory(query: query),
//       ]);

//       if (!mounted) return;
//       setState(() {
//         _salesOrders = results[0] as List<SalesOrderHistoryItem>;
//         _collectionReceipts = results[1] as List<CollectionReceiptHistoryItem>;
//         _isLoading = false;
//       });
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _error = e.toString();
//         _isLoading = false;
//       });
//     }
//   }

//   Future<void> _reprintSalesOrder(SalesOrderHistoryItem order) async {
//     final notifier = ref.read(receiptTemplateProvider.notifier);
//     final ok = await notifier.generateSalesOrderReceipt(
//       salesNo: order.salesNo,
//       customerCode: order.customerCode,
//     );

//     if (!mounted) return;
//     if (!ok) {
//       _showSnack(
//         ref.read(receiptTemplateProvider).error ??
//             'Unable to load Sales Order #${order.salesNo}',
//         AppTheme.errorRed,
//       );
//       return;
//     }

//     await _dispatchPrintOrPreview(isDuplicate: true);
//   }

//   Future<void> _reprintCollectionReceipt(
//     CollectionReceiptHistoryItem item,
//   ) async {
//     final notifier = ref.read(receiptTemplateProvider.notifier);
//     final ok = await notifier.loadCollectionReceiptForReprint(
//       receiptNo: item.receiptNo,
//       fallbackCustomerName: item.customerName,
//     );

//     if (!mounted) return;
//     if (!ok) {
//       _showSnack(
//         ref.read(receiptTemplateProvider).error ??
//             'Unable to load Receipt #${item.receiptNo}',
//         AppTheme.errorRed,
//       );
//       return;
//     }

//     await _dispatchPrintOrPreview(isDuplicate: true);
//   }

//   Future<void> _dispatchPrintOrPreview({required bool isDuplicate}) async {
//     final printerState = ref.read(printerProvider);
//     final preview = ref.read(receiptTemplateProvider).generatedReceipt;

//     if (printerState.config.immediatePrint && printerState.hasSavedPrinter) {
//       final printed = await ref
//           .read(receiptTemplateProvider.notifier)
//           .printCurrentReceipt(isDuplicate: isDuplicate);
//       if (!mounted) return;

//       if (printed) {
//         _showSnack('Receipt reprinted successfully!', AppTheme.successGreen);
//       } else {
//         final err =
//             ref.read(receiptTemplateProvider).error ??
//             ref.read(printerProvider).error ??
//             'Failed to print receipt.';
//         _showSnack(err, AppTheme.errorRed);
//       }
//       return;
//     }

//     if (preview != null) {
//       await ReceiptPreviewPrintDialog.show(
//         context,
//         receiptPreview: preview,
//         defaultDuplicate: isDuplicate,
//       );
//     }
//   }

//   void _showSnack(String message, Color color) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: color,
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 2,
//       child: Scaffold(
//         backgroundColor: AppTheme.getBackgroundColor(context),
//         appBar: AppBar(
//           title: const Text('Print History'),
//           backgroundColor: AppTheme.primaryBlue,
//           foregroundColor: Colors.white,
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.refresh),
//               tooltip: 'Refresh',
//               onPressed: _loadHistory,
//             ),
//           ],
//           bottom: TabBar(
//             labelColor: Colors.white,
//             unselectedLabelColor: Colors.white70,
//             indicatorColor: Colors.white,
//             tabs: [
//               Tab(
//                 icon: const Icon(Icons.shopping_bag_outlined, size: 18),
//                 text: 'Sales Orders (${_salesOrders.length})',
//               ),
//               Tab(
//                 icon: const Icon(Icons.receipt_long_outlined, size: 18),
//                 text: 'Receipts (${_collectionReceipts.length})',
//               ),
//             ],
//           ),
//         ),
//         body: Column(
//           children: [
//             // Search Bar
//             Container(
//               padding: const EdgeInsets.all(12),
//               color: AppTheme.getCardColor(context),
//               child: TextField(
//                 controller: _searchController,
//                 onChanged: (_) => _loadHistory(),
//                 decoration: InputDecoration(
//                   hintText: 'Search by customer name, order or receipt no...',
//                   prefixIcon: const Icon(Icons.search),
//                   suffixIcon:
//                       _searchController.text.isNotEmpty
//                           ? IconButton(
//                             icon: const Icon(Icons.clear),
//                             onPressed: () {
//                               _searchController.clear();
//                               _loadHistory();
//                             },
//                           )
//                           : null,
//                   isDense: true,
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),
//             ),

//             // Tab Contents
//             Expanded(
//               child:
//                   _isLoading
//                       ? const Center(child: CircularProgressIndicator())
//                       : _error != null
//                       ? Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(24),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               const Icon(
//                                 Icons.error_outline,
//                                 size: 48,
//                                 color: AppTheme.errorRed,
//                               ),
//                               const SizedBox(height: 12),
//                               Text(_error!, textAlign: TextAlign.center),
//                               const SizedBox(height: 12),
//                               ElevatedButton(
//                                 onPressed: _loadHistory,
//                                 child: const Text('Retry'),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                       : TabBarView(
//                         children: [
//                           _buildSalesOrdersList(),
//                           _buildCollectionReceiptsList(),
//                         ],
//                       ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSalesOrdersList() {
//     if (_salesOrders.isEmpty) {
//       return _buildEmptyState(
//         icon: Icons.shopping_bag_outlined,
//         title: 'No Sales Orders Found',
//         subtitle: 'Confirmed Sales Orders will appear here for reprinting.',
//       );
//     }

//     return RefreshIndicator(
//       onRefresh: _loadHistory,
//       child: ListView.separated(
//         padding: const EdgeInsets.all(12),
//         itemCount: _salesOrders.length,
//         separatorBuilder: (_, _) => const SizedBox(height: 8),
//         itemBuilder: (context, index) {
//           final order = _salesOrders[index];
//           return Container(
//             padding: const EdgeInsets.all(14),
//             decoration: AppTheme.getBusinessCardDecoration(context),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: AppTheme.primaryBlue.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: const Icon(
//                     Icons.shopping_bag_outlined,
//                     color: AppTheme.primaryBlue,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         order.customerName,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 14,
//                           color: AppTheme.getPrimaryTextColor(context),
//                         ),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         'Order #${order.salesNo} • ${order.date}',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: AppTheme.getSecondaryTextColor(context),
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Row(
//                         children: [
//                           Text(
//                             'Rs.${order.netAmount.toStringAsFixed(2)}',
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 13,
//                               color: AppTheme.primaryBlue,
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 6,
//                               vertical: 2,
//                             ),
//                             decoration: BoxDecoration(
//                               color:
//                                   order.isUploaded
//                                       ? AppTheme.successGreen.withValues(
//                                         alpha: 0.12,
//                                       )
//                                       : AppTheme.warningAmber.withValues(
//                                         alpha: 0.12,
//                                       ),
//                               borderRadius: BorderRadius.circular(6),
//                             ),
//                             child: Text(
//                               order.isUploaded ? 'Uploaded' : 'Local',
//                               style: TextStyle(
//                                 fontSize: 10,
//                                 fontWeight: FontWeight.w600,
//                                 color:
//                                     order.isUploaded
//                                         ? AppTheme.successGreen
//                                         : AppTheme.warningAmber,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 ElevatedButton.icon(
//                   onPressed: () => _reprintSalesOrder(order),
//                   icon: const Icon(Icons.print_outlined, size: 16),
//                   label: const Text('Print', style: TextStyle(fontSize: 12)),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppTheme.primaryBlue,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 8,
//                     ),
//                     minimumSize: Size.zero,
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildCollectionReceiptsList() {
//     if (_collectionReceipts.isEmpty) {
//       return _buildEmptyState(
//         icon: Icons.receipt_long_outlined,
//         title: 'No Collection Receipts Found',
//         subtitle:
//             'Recorded Collection Receipts will appear here for reprinting.',
//       );
//     }

//     return RefreshIndicator(
//       onRefresh: _loadHistory,
//       child: ListView.separated(
//         padding: const EdgeInsets.all(12),
//         itemCount: _collectionReceipts.length,
//         separatorBuilder: (_, _) => const SizedBox(height: 8),
//         itemBuilder: (context, index) {
//           final item = _collectionReceipts[index];
//           return Container(
//             padding: const EdgeInsets.all(14),
//             decoration: AppTheme.getBusinessCardDecoration(context),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: AppTheme.successGreen.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: const Icon(
//                     Icons.receipt_long_outlined,
//                     color: AppTheme.successGreen,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         item.customerName,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 14,
//                           color: AppTheme.getPrimaryTextColor(context),
//                         ),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         'Receipt #${item.receiptNo} • ${item.date} ${item.time}',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: AppTheme.getSecondaryTextColor(context),
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Row(
//                         children: [
//                           Text(
//                             'Rs.${item.paidAmount.toStringAsFixed(2)}',
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 13,
//                               color: AppTheme.successGreen,
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 6,
//                               vertical: 2,
//                             ),
//                             decoration: BoxDecoration(
//                               color: AppTheme.primaryBlue.withValues(
//                                 alpha: 0.1,
//                               ),
//                               borderRadius: BorderRadius.circular(6),
//                             ),
//                             child: Text(
//                               item.payType,
//                               style: const TextStyle(
//                                 fontSize: 10,
//                                 fontWeight: FontWeight.w600,
//                                 color: AppTheme.primaryBlue,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 ElevatedButton.icon(
//                   onPressed: () => _reprintCollectionReceipt(item),
//                   icon: const Icon(Icons.print_outlined, size: 16),
//                   label: const Text('Reprint', style: TextStyle(fontSize: 12)),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppTheme.primaryBlue,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 8,
//                     ),
//                     minimumSize: Size.zero,
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildEmptyState({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//   }) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               icon,
//               size: 56,
//               color: AppTheme.getSecondaryTextColor(context),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: AppTheme.getPrimaryTextColor(context),
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               subtitle,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 13,
//                 color: AppTheme.getSecondaryTextColor(context),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/printer_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/receipt_template_provider.dart';
import 'package:mobile_sales_app/repository/receipt_template_repository.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/receipt_preview_print_dialog.dart';

class PrintHistoryScreen extends ConsumerStatefulWidget {
  const PrintHistoryScreen({super.key});

  @override
  ConsumerState<PrintHistoryScreen> createState() => _PrintHistoryScreenState();
}

class _PrintHistoryScreenState extends ConsumerState<PrintHistoryScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late final TabController _tabController;
  Timer? _searchDebounce;

  bool _isLoading = true;
  bool _isRefreshing = false;
  String? _error;
  String? _printingKey;

  List<SalesOrderHistoryItem> _salesOrders = [];
  List<CollectionReceiptHistoryItem> _collectionReceipts = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadHistory();
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String _) {
    setState(() {});
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 220), () {
      _loadHistory(silent: true);
    });
  }

  Future<void> _loadHistory({bool silent = false}) async {
    setState(() {
      if (!silent) {
        _isLoading = true;
      } else {
        _isRefreshing = true;
      }
      _error = null;
    });

    try {
      final repo = ref.read(receiptTemplateRepositoryProvider);
      final query = _searchController.text.trim();
      final results = await Future.wait([
        repo.getSalesOrderHistory(query: query),
        repo.getCollectionReceiptHistory(query: query),
      ]);

      if (!mounted) return;
      setState(() {
        _salesOrders = results[0] as List<SalesOrderHistoryItem>;
        _collectionReceipts = results[1] as List<CollectionReceiptHistoryItem>;
        _isLoading = false;
        _isRefreshing = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _isLoading = false;
        _isRefreshing = false;
      });
    }
  }

  Future<void> _reprintSalesOrder(SalesOrderHistoryItem order) async {
    final key = 'order_${order.salesNo}';
    if (_printingKey != null) return;
    setState(() => _printingKey = key);

    try {
      final notifier = ref.read(receiptTemplateProvider.notifier);
      final ok = await notifier.generateSalesOrderReceipt(
        salesNo: order.salesNo,
        customerCode: order.customerCode,
      );

      if (!mounted) return;
      if (!ok) {
        _showSnack(
          ref.read(receiptTemplateProvider).error ??
              'Unable to load Sales Order #${order.salesNo}',
          isError: true,
        );
        return;
      }

      await _dispatchPrintOrPreview(isDuplicate: true);
    } finally {
      if (mounted) {
        setState(() => _printingKey = null);
      }
    }
  }

  Future<void> _reprintCollectionReceipt(
    CollectionReceiptHistoryItem item,
  ) async {
    final key = 'receipt_${item.receiptNo}';
    if (_printingKey != null) return;
    setState(() => _printingKey = key);

    try {
      final notifier = ref.read(receiptTemplateProvider.notifier);
      final ok = await notifier.loadCollectionReceiptForReprint(
        receiptNo: item.receiptNo,
        fallbackCustomerName: item.customerName,
      );

      if (!mounted) return;
      if (!ok) {
        _showSnack(
          ref.read(receiptTemplateProvider).error ??
              'Unable to load Receipt #${item.receiptNo}',
          isError: true,
        );
        return;
      }

      await _dispatchPrintOrPreview(isDuplicate: true);
    } finally {
      if (mounted) {
        setState(() => _printingKey = null);
      }
    }
  }

  Future<void> _dispatchPrintOrPreview({required bool isDuplicate}) async {
    final printerState = ref.read(printerProvider);
    final preview = ref.read(receiptTemplateProvider).generatedReceipt;

    if (printerState.config.immediatePrint && printerState.hasSavedPrinter) {
      final printed = await ref
          .read(receiptTemplateProvider.notifier)
          .printCurrentReceipt(isDuplicate: isDuplicate);
      if (!mounted) return;

      if (printed) {
        _showSnack('Receipt reprinted successfully!');
      } else {
        final err =
            ref.read(receiptTemplateProvider).error ??
            ref.read(printerProvider).error ??
            'Failed to print receipt.';
        _showSnack(err, isError: true);
      }
      return;
    }

    if (preview != null) {
      await ReceiptPreviewPrintDialog.show(
        context,
        receiptPreview: preview,
        defaultDuplicate: isDuplicate,
      );
    }
  }

  void _showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppTheme.errorRed : AppTheme.successGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final cardColor = AppTheme.getCardColor(context);
    final borderColor = AppTheme.getBorderColor(context);
    final totalRecords = _salesOrders.length + _collectionReceipts.length;

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Print History'),
            Text(
              '$totalRecords saved records',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: _isRefreshing
                ? SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: primaryColor,
                    ),
                  )
                : Icon(Icons.refresh_rounded, color: primaryColor),
            tooltip: 'Refresh',
            onPressed: _isLoading ? null : () => _loadHistory(silent: true),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          // Unified Surface Header: Segmented TabBar + Soft Search Field
          Container(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            decoration: BoxDecoration(
              color: cardColor,
              border: Border(bottom: BorderSide(color: borderColor)),
            ),
            child: Column(
              children: [
                // Flat Single-Layer Segmented TabBar
                Container(
                  height: 44,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppTheme.getSurfaceColor(context),
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      border: Border.all(
                        color: borderColor.withValues(alpha: 0.7),
                      ),
                    ),
                    labelColor: primaryColor,
                    unselectedLabelColor: AppTheme.getSecondaryTextColor(
                      context,
                    ),
                    labelStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                    unselectedLabelStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    tabs: [
                      Tab(text: 'Sales Orders (${_salesOrders.length})'),
                      Tab(text: 'Receipts (${_collectionReceipts.length})'),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Soft-Filled Search Input (inherits AppTheme InputDecorationTheme)
                TextField(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search customer, order or receipt no...',
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      size: 20,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.close_rounded,
                              size: 18,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                            onPressed: () {
                              _searchController.clear();
                              _loadHistory(silent: true);
                            },
                          )
                        : null,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Tab Contents
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator(color: primaryColor))
                : _error != null
                ? _buildErrorState()
                : TabBarView(
                    controller: _tabController,
                    children: [
                      _buildSalesOrdersList(),
                      _buildCollectionReceiptsList(),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesOrdersList() {
    if (_salesOrders.isEmpty) {
      return _buildEmptyState(
        icon: Icons.shopping_bag_outlined,
        title: 'No Sales Orders Found',
        subtitle: _searchController.text.trim().isNotEmpty
            ? 'Try a different customer name or order number.'
            : 'Confirmed Sales Orders will appear here for reprinting.',
      );
    }

    return RefreshIndicator(
      color: AppTheme.getPrimaryColor(context),
      onRefresh: () => _loadHistory(silent: true),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
        itemCount: _salesOrders.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final order = _salesOrders[index];
          final primaryColor = AppTheme.getPrimaryColor(context);
          final statusColor = order.isUploaded
              ? AppTheme.getSuccessColor(context)
              : AppTheme.getWarningColor(context);
          final isPrinting = _printingKey == 'order_${order.salesNo}';

          return _buildHistoryCard(
            icon: Icons.shopping_bag_outlined,
            iconColor: primaryColor,
            customerName: order.customerName,
            amountText: 'Rs. ${order.netAmount.toStringAsFixed(2)}',
            amountColor: primaryColor,
            referenceText: 'Order #${order.salesNo} · ${order.date}',
            statusLabel: order.isUploaded ? 'Uploaded' : 'Local',
            statusColor: statusColor,
            buttonLabel: 'Reprint',
            isPrinting: isPrinting,
            onPrint: () => _reprintSalesOrder(order),
          );
        },
      ),
    );
  }

  Widget _buildCollectionReceiptsList() {
    if (_collectionReceipts.isEmpty) {
      return _buildEmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'No Collection Receipts Found',
        subtitle: _searchController.text.trim().isNotEmpty
            ? 'Try a different customer name or receipt number.'
            : 'Recorded Collection Receipts will appear here for reprinting.',
      );
    }

    return RefreshIndicator(
      color: AppTheme.getPrimaryColor(context),
      onRefresh: () => _loadHistory(silent: true),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
        itemCount: _collectionReceipts.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = _collectionReceipts[index];
          final successColor = AppTheme.getSuccessColor(context);
          final primaryColor = AppTheme.getPrimaryColor(context);
          final isPrinting = _printingKey == 'receipt_${item.receiptNo}';

          return _buildHistoryCard(
            icon: Icons.receipt_long_outlined,
            iconColor: successColor,
            customerName: item.customerName,
            amountText: 'Rs. ${item.paidAmount.toStringAsFixed(2)}',
            amountColor: successColor,
            referenceText:
                'Receipt #${item.receiptNo} · ${item.date} ${item.time}',
            statusLabel: item.payType,
            statusColor: primaryColor,
            buttonLabel: 'Reprint',
            isPrinting: isPrinting,
            onPrint: () => _reprintCollectionReceipt(item),
          );
        },
      ),
    );
  }

  Widget _buildHistoryCard({
    required IconData icon,
    required Color iconColor,
    required String customerName,
    required String amountText,
    required Color amountColor,
    required String referenceText,
    required String statusLabel,
    required Color statusColor,
    required String buttonLabel,
    required bool isPrinting,
    required VoidCallback onPrint,
  }) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final textPrimary = AppTheme.getPrimaryTextColor(context);
    final textSecondary = AppTheme.getSecondaryTextColor(context);
    final borderColor = AppTheme.getBorderColor(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppTheme.getCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: AppTheme.getTonalIconDecoration(
                  context,
                  iconColor,
                  radius: 12,
                ),
                child: Icon(icon, size: 20, color: iconColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            customerName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.5,
                              color: textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          amountText,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            color: amountColor,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text.rich(
                      TextSpan(
                        style: TextStyle(fontSize: 12, color: textSecondary),
                        children: [
                          TextSpan(text: referenceText),
                          const TextSpan(text: ' · '),
                          TextSpan(
                            text: statusLabel,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: borderColor),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: _printingKey != null ? null : onPrint,
                icon: isPrinting
                    ? SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: primaryColor,
                        ),
                      )
                    : Icon(Icons.print_outlined, size: 16, color: primaryColor),
                label: Text(
                  isPrinting ? 'Preparing...' : buttonLabel,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: primaryColor,
                  ),
                ),
                style: TextButton.styleFrom(
                  backgroundColor: primaryColor.withValues(alpha: 0.09),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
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
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    final errorColor = AppTheme.getErrorColor(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: AppTheme.getTonalIconDecoration(
                context,
                errorColor,
                radius: 20,
              ),
              child: Icon(
                Icons.error_outline_rounded,
                size: 30,
                color: errorColor,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Unable to Load History',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _error ?? 'Something went wrong.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.5,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: _loadHistory,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final secondaryColor = AppTheme.getSecondaryTextColor(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: AppTheme.getTonalIconDecoration(
                context,
                secondaryColor,
                radius: 20,
              ),
              child: Icon(icon, size: 30, color: secondaryColor),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.45,
                color: secondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
