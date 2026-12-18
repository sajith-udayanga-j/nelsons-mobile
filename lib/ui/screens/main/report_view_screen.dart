// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:intl/intl.dart';
// import 'package:mobile_sales_app/business_logic/models/report_models.dart';
// import 'package:mobile_sales_app/business_logic/providers/reports_provider.dart';
// import 'package:mobile_sales_app/core/constants/app_constants.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';

// class ReportViewScreen extends ConsumerStatefulWidget {
//   final ReportType reportType;
//   final DateTime? selectedDate;

//   const ReportViewScreen({
//     super.key,
//     required this.reportType,
//     this.selectedDate,
//   });

//   @override
//   ConsumerState<ReportViewScreen> createState() => _ReportViewScreenState();
// }

// class _ReportViewScreenState extends ConsumerState<ReportViewScreen> {
//   DateTime? _selectedDate;
//   late DateTime _startDate;
//   late DateTime _endDate;
//   String? _selectedCustomerCode;
//   String? _selectedStoreCode;

//   @override
//   void initState() {
//     super.initState();
//     final initial = widget.selectedDate ?? DateTime.now();
//     _selectedDate = initial;
//     _startDate = DateTime(initial.year, initial.month, initial.day);
//     _endDate = DateTime(initial.year, initial.month, initial.day);
//   }

//   SalesSummaryFilter get _salesFilter => SalesSummaryFilter(
//     startDate: _startDate,
//     endDate: _endDate,
//     customerCode: _selectedCustomerCode,
//   );

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(_getReportTitle()),
//         actions: [
//           if (widget.reportType == ReportType.salesSummary)
//             IconButton(
//               tooltip: 'Select Date Range',
//               onPressed: _selectDateRange,
//               icon: const Icon(Icons.date_range),
//             )
//           else if (widget.reportType == ReportType.collectionSummary)
//             IconButton(
//               tooltip: 'Select Date',
//               onPressed: _selectDate,
//               icon: const Icon(Icons.calendar_today),
//             ),
//         ],
//       ),
//       body: _buildReportContent(),
//     );
//   }

//   String _getReportTitle() {
//     switch (widget.reportType) {
//       case ReportType.salesSummary:
//         return 'Sales Summary';
//       case ReportType.collectionSummary:
//         return 'Collection Summary';
//       case ReportType.stockInHand:
//         return 'Stock in Hand';
//     }
//   }

//   Widget _buildReportContent() {
//     switch (widget.reportType) {
//       case ReportType.salesSummary:
//         return _buildSalesSummary();
//       case ReportType.collectionSummary:
//         return _buildCollectionSummary();
//       case ReportType.stockInHand:
//         return _buildStockInHand();
//     }
//   }

//   Widget _buildSalesSummary() {
//     final filter = _salesFilter;
//     final salesSummaryAsync = ref.watch(salesSummaryFilteredProvider(filter));

//     return salesSummaryAsync.when(
//       data: (summary) => _buildSalesSummaryContent(summary),
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stack) => Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.error, size: 64, color: AppTheme.errorRed),
//             const SizedBox(height: 16),
//             Text('Error loading sales summary: $error'),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () => ref.refresh(salesSummaryFilteredProvider(filter)),
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSalesSummaryContent(SalesSummaryData summary) {
//     final customerOptions = summary.availableCustomers;
//     final hasSelectedCustomer =
//         _selectedCustomerCode != null &&
//         customerOptions.any((c) => c.code == _selectedCustomerCode);
//     final dropdownValue = hasSelectedCustomer ? _selectedCustomerCode : null;

//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Date Range Filter Card
//           Card(
//             child: InkWell(
//               borderRadius: BorderRadius.circular(12),
//               onTap: _selectDateRange,
//               child: Padding(
//                 padding: const EdgeInsets.all(14),
//                 child: Row(
//                   children: [
//                     Icon(Icons.date_range, color: AppTheme.primaryBlue),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Date Range',
//                             style: Theme.of(context).textTheme.bodySmall,
//                           ),
//                           Text(
//                             summary.date,
//                             style: Theme.of(context).textTheme.titleMedium
//                                 ?.copyWith(fontWeight: FontWeight.w600),
//                           ),
//                         ],
//                       ),
//                     ),
//                     TextButton(
//                       onPressed: _selectDateRange,
//                       child: const Text('Change'),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),

//           const SizedBox(height: 10),

//           // Customer Filter Dropdown (Customer-Wise Analysis)
//           Card(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
//               child: DropdownButtonFormField<String?>(
//                 value: dropdownValue,
//                 isExpanded: true,
//                 decoration: const InputDecoration(
//                   labelText: 'Customer Filter',
//                   prefixIcon: Icon(Icons.person_outline),
//                   border: InputBorder.none,
//                 ),
//                 items: [
//                   const DropdownMenuItem<String?>(
//                     value: null,
//                     child: Text('All Customers'),
//                   ),
//                   ...customerOptions.map(
//                     (c) => DropdownMenuItem<String?>(
//                       value: c.code,
//                       child: Text(
//                         '${c.name} (${c.code})',
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ),
//                 ],
//                 onChanged: (val) {
//                   setState(() {
//                     _selectedCustomerCode = val;
//                   });
//                 },
//               ),
//             ),
//           ),

//           const SizedBox(height: 14),

//           // Summary Cards
//           Row(
//             children: [
//               Expanded(
//                 child: _buildSummaryCard(
//                   'Total Sales',
//                   'Rs.${summary.totalSales.toStringAsFixed(2)}',
//                   Icons.trending_up,
//                   AppTheme.primaryBlue,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: _buildSummaryCard(
//                   'Invoices',
//                   '${summary.invoiceCount}',
//                   Icons.receipt,
//                   AppTheme.accentOrange,
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 16),

//           // Payment Breakdown
//           Card(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Payment Breakdown',
//                     style: Theme.of(context).textTheme.titleMedium,
//                   ),
//                   const SizedBox(height: 16),
//                   _buildPaymentRow('Cash', summary.totalCash, AppTheme.successGreen),
//                   const SizedBox(height: 8),
//                   _buildPaymentRow('Credit', summary.totalCredit, AppTheme.warningAmber),
//                   const SizedBox(height: 8),
//                   _buildPaymentRow('Cheque', summary.totalCheque, AppTheme.primaryBlue),
//                 ],
//               ),
//             ),
//           ),

//           if (summary.topProducts.isNotEmpty) ...[
//             const SizedBox(height: 16),
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Item Breakdown (${summary.topProducts.length})',
//                       style: Theme.of(context).textTheme.titleMedium,
//                     ),
//                     const SizedBox(height: 12),
//                     ...summary.topProducts.map((product) => _buildProductRow(product)),
//                   ],
//                 ),
//               ),
//             ),
//           ],

//           if (summary.customerSummaries.isNotEmpty) ...[
//             const SizedBox(height: 16),
//             Text(
//               'Customer-Wise Analysis (${summary.customerSummaries.length})',
//               style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             const SizedBox(height: 8),
//             ...summary.customerSummaries.map(
//               (customer) => _buildCustomerSummaryCard(customer),
//             ),
//           ] else ...[
//             const SizedBox(height: 24),
//             Center(
//               child: Text(
//                 'No sales found for the selected filter.',
//                 style: TextStyle(color: AppTheme.getSecondaryTextColor(context)),
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildCustomerSummaryCard(CustomerSalesSummary customer) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 10),
//       child: ExpansionTile(
//         tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//         childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
//         title: Text(
//           customer.customerName,
//           style: const TextStyle(fontWeight: FontWeight.w600),
//         ),
//         subtitle: Text(
//           '${customer.customerCode} • ${customer.invoiceCount} invoice(s)',
//           style: Theme.of(context).textTheme.bodySmall,
//         ),
//         trailing: Text(
//           'Rs.${customer.totalSales.toStringAsFixed(2)}',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: AppTheme.primaryBlue,
//           ),
//         ),
//         children: [
//           const Divider(height: 12),
//           _buildPaymentRow('Cash', customer.totalCash, AppTheme.successGreen),
//           const SizedBox(height: 4),
//           _buildPaymentRow('Credit', customer.totalCredit, AppTheme.warningAmber),
//           const SizedBox(height: 4),
//           _buildPaymentRow('Cheque', customer.totalCheque, AppTheme.primaryBlue),
//           if (customer.items.isNotEmpty) ...[
//             const Divider(height: 16),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Items (${customer.items.length})',
//                 style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 6),
//             ...customer.items.map(_buildProductRow),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildCollectionSummary() {
//     final collectionSummaryAsync = ref.watch(collectionSummaryProvider(_selectedDate));

//     return collectionSummaryAsync.when(
//       data: (summary) => _buildCollectionSummaryContent(summary),
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stack) => Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.error, size: 64, color: AppTheme.errorRed),
//             const SizedBox(height: 16),
//             Text('Error loading collection summary: $error'),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () => ref.refresh(collectionSummaryProvider(_selectedDate)),
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildCollectionSummaryContent(CollectionSummaryData summary) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Date Header
//           Card(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 children: [
//                   Icon(Icons.calendar_today, color: AppTheme.primaryBlue),
//                   const SizedBox(width: 12),
//                   Text(
//                     'Collections for ${summary.date}',
//                     style: Theme.of(context).textTheme.titleLarge,
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           const SizedBox(height: 16),

//           // Summary Cards
//           Row(
//             children: [
//               Expanded(
//                 child: _buildSummaryCard(
//                   'Total Collected',
//                   'Rs.${summary.totalCollected.toStringAsFixed(2)}',
//                   Icons.account_balance_wallet,
//                   AppTheme.successGreen,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: _buildSummaryCard(
//                   'Receipts',
//                   '${summary.receiptCount}',
//                   Icons.receipt_long,
//                   AppTheme.accentOrange,
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 16),

//           // Collection Breakdown
//           Card(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Collection Breakdown',
//                     style: Theme.of(context).textTheme.titleMedium,
//                   ),
//                   const SizedBox(height: 16),
//                   _buildPaymentRow('Cash', summary.cashCollected, AppTheme.successGreen),
//                   const SizedBox(height: 8),
//                   _buildPaymentRow('Cheque', summary.chequeCollected, AppTheme.primaryBlue),
//                 ],
//               ),
//             ),
//           ),

//           if (summary.topPayments.isNotEmpty) ...[
//             const SizedBox(height: 16),
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Top Customer Payments',
//                       style: Theme.of(context).textTheme.titleMedium,
//                     ),
//                     const SizedBox(height: 16),
//                     ...summary.topPayments.map((payment) => _buildCustomerPaymentRow(payment)),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildStockInHand() {
//     final stockAsync = ref.watch(stockInHandByStoreProvider(_selectedStoreCode));

//     return stockAsync.when(
//       data: (stockData) => _buildStockInHandContent(stockData),
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stack) => Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.error, size: 64, color: AppTheme.errorRed),
//             const SizedBox(height: 16),
//             Text('Error loading stock data: $error'),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () => ref.refresh(stockInHandByStoreProvider(_selectedStoreCode)),
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Widget _buildStockInHandContent(List<StockInHandData> stockData) {
//   //   final totalStockValue = stockData.fold(0.0, (sum, item) => sum + item.stockValue);

//   //   return Column(
//   //     children: [
//   //       // Total Stock Value Card
//   //       Container(
//   //         margin: const EdgeInsets.all(16),
//   //         child: Card(
//   //           child: Padding(
//   //             padding: const EdgeInsets.all(16),
//   //             child: Row(
//   //               children: [
//   //                 Icon(Icons.inventory, color: AppTheme.primaryBlue, size: 32),
//   //                 const SizedBox(width: 16),
//   //                 Expanded(
//   //                   child: Column(
//   //                     crossAxisAlignment: CrossAxisAlignment.start,
//   //                     children: [
//   //                       Text(
//   //                         'Total Stock Value',
//   //                         style: Theme.of(context).textTheme.titleMedium,
//   //                       ),
//   //                       Text(
//   //                         'Rs.${totalStockValue.toStringAsFixed(2)}',
//   //                         style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//   //                           color: AppTheme.primaryBlue,
//   //                           fontWeight: FontWeight.bold,
//   //                         ),
//   //                       ),
//   //                     ],
//   //                   ),
//   //                 ),
//   //                 Container(
//   //                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//   //                   decoration: BoxDecoration(
//   //                     color: AppTheme.primaryBlue.withValues(alpha: 0.1),
//   //                     borderRadius: BorderRadius.circular(12),
//   //                   ),
//   //                   child: Text(
//   //                     '${stockData.length} Items',
//   //                     style: TextStyle(
//   //                       color: AppTheme.primaryBlue,
//   //                       fontWeight: FontWeight.w600,
//   //                     ),
//   //                   ),
//   //                 ),
//   //               ],
//   //             ),
//   //           ),
//   //         ),
//   //       ),

//   //       // Stock List
//   //       Expanded(
//   //         child: ListView.builder(
//   //           padding: const EdgeInsets.symmetric(horizontal: 16),
//   //           itemCount: stockData.length,
//   //           itemBuilder: (context, index) => _buildStockItem(stockData[index]),
//   //         ),
//   //       ),
//   //     ],
//   //   );
//   // }

//   Widget _buildStockInHandContent(List<StockInHandData> stockData) {
//   final totalStockValue = stockData.fold(0.0, (sum, item) => sum + item.stockValue);
//   final storesAsync = ref.watch(reportStoresProvider);

//   // Format today's date as yyyy-MM-dd
//   final todayString = DateFormat('yyyy-MM-dd').format(DateTime.now());

//   return Column(
//     children: [
//       // As at Date Header
//       Container(
//         margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
//         child: Card(
//           child: Padding(
//             padding: const EdgeInsets.all(14),
//             child: Row(
//               children: [
//                 Icon(Icons.calendar_today, color: AppTheme.primaryBlue),
//                 const SizedBox(width: 12),
//                 Text(
//                   'As at $todayString',
//                   style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),

//       // Store Selector Dropdown
//       storesAsync.maybeWhen(
//         data: (stores) {
//           if (stores.isEmpty) return const SizedBox.shrink();
//           final validValue =
//               _selectedStoreCode != null &&
//                       stores.any((s) => s.code == _selectedStoreCode)
//                   ? _selectedStoreCode
//                   : null;
//           return Container(
//             margin: const EdgeInsets.only(top: 8, left: 16, right: 16),
//             child: Card(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
//                 child: DropdownButtonFormField<String?>(
//                   value: validValue,
//                   isExpanded: true,
//                   decoration: const InputDecoration(
//                     labelText: 'Select Store',
//                     prefixIcon: Icon(Icons.store_outlined),
//                     border: InputBorder.none,
//                   ),
//                   items: [
//                     const DropdownMenuItem<String?>(
//                       value: null,
//                       child: Text('All Stores'),
//                     ),
//                     ...stores.map(
//                       (s) => DropdownMenuItem<String?>(
//                         value: s.code,
//                         child: Text(
//                           '${s.name} (${s.code})',
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                     ),
//                   ],
//                   onChanged: (val) {
//                     setState(() {
//                       _selectedStoreCode = val;
//                     });
//                   },
//                 ),
//               ),
//             ),
//           );
//         },
//         orElse: () => const SizedBox.shrink(),
//       ),

//       // Total Stock Value Card
//       Container(
//         margin: const EdgeInsets.all(16),
//         child: Card(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               children: [
//                 Icon(Icons.inventory, color: AppTheme.primaryBlue, size: 32),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Total Stock Value',
//                         style: Theme.of(context).textTheme.titleMedium,
//                       ),
//                       Text(
//                         'Rs.${totalStockValue.toStringAsFixed(2)}',
//                         style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                           color: AppTheme.primaryBlue,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: AppTheme.primaryBlue.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(
//                     '${stockData.length} Items',
//                     style: TextStyle(
//                       color: AppTheme.primaryBlue,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),

//       // Stock List
//       Expanded(
//         child: ListView.builder(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           itemCount: stockData.length,
//           itemBuilder: (context, index) => _buildStockItem(stockData[index]),
//         ),
//       ),
//     ],
//   );
// }

//   Widget _buildSummaryCard(String title, String value, IconData icon, Color color) {
//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Icon(icon, color: color, size: 32),
//             const SizedBox(height: 8),
//             Text(
//               title,
//               style: Theme.of(context).textTheme.bodyMedium,
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 4),
//             Text(
//               value,
//               style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                 color: color,
//                 fontWeight: FontWeight.bold,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildPaymentRow(String type, double amount, Color color) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Row(
//           children: [
//             Container(
//               width: 12,
//               height: 12,
//               decoration: BoxDecoration(
//                 color: color,
//                 borderRadius: BorderRadius.circular(6),
//               ),
//             ),
//             const SizedBox(width: 8),
//             Text(type),
//           ],
//         ),
//         Text(
//           'Rs.${amount.toStringAsFixed(2)}',
//           style: TextStyle(
//             fontWeight: FontWeight.w600,
//             color: color,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildProductRow(ProductSalesItem product) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   product.productName,
//                   style: const TextStyle(fontWeight: FontWeight.w500),
//                 ),
//                 Text(
//                   product.productCode,
//                   style: Theme.of(context).textTheme.bodySmall,
//                 ),
//               ],
//             ),
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text(
//                 product.freeQty > 0
//                     ? 'Qty: ${product.quantitySold} (+${product.freeQty} FOC)'
//                     : 'Qty: ${product.quantitySold}',
//                 style: const TextStyle(fontWeight: FontWeight.w500),
//               ),
//               Text(
//                 'Rs.${product.totalAmount.toStringAsFixed(2)}',
//                 style: Theme.of(context).textTheme.bodySmall,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCustomerPaymentRow(CustomerPaymentItem payment) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   payment.customerName,
//                   style: const TextStyle(fontWeight: FontWeight.w500),
//                 ),
//                 Text(
//                   payment.customerId,
//                   style: Theme.of(context).textTheme.bodySmall,
//                 ),
//               ],
//             ),
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text(
//                 'Rs.${payment.amountPaid.toStringAsFixed(2)}',
//                 style: const TextStyle(fontWeight: FontWeight.w500),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: _getPaymentTypeColor(payment.paymentType).withValues(alpha: 0.1),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Text(
//                   payment.paymentType,
//                   style: TextStyle(
//                     fontSize: 10,
//                     color: _getPaymentTypeColor(payment.paymentType),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStockItem(StockInHandData stock) {
//     final isLowStock = stock.currentStock < 10; // Define low stock threshold

//     return Card(
//       margin: const EdgeInsets.only(bottom: 8),
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: isLowStock
//               ? AppTheme.errorRed.withValues(alpha: 0.1)
//               : AppTheme.successGreen.withValues(alpha: 0.1),
//           child: Icon(
//             isLowStock ? Icons.warning : Icons.inventory_2,
//             color: isLowStock ? AppTheme.errorRed : AppTheme.successGreen,
//           ),
//         ),
//         title: Text(
//           stock.productName,
//           style: const TextStyle(fontWeight: FontWeight.w500),
//         ),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text('Code: ${stock.productCode}'),
//             if (stock.category.isNotEmpty)
//               Text('Category: ${stock.category}'),
//           ],
//         ),
//         trailing: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               'Stock: ${stock.currentStock}',
//               style: TextStyle(
//                 fontWeight: FontWeight.w600,
//                 color: isLowStock ? AppTheme.errorRed : AppTheme.successGreen,
//               ),
//             ),
//             Text(
//               'Rs.${stock.stockValue.toStringAsFixed(2)}',
//               style: const TextStyle(fontWeight: FontWeight.w500),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Color _getPaymentTypeColor(String paymentType) {
//     switch (paymentType.toUpperCase()) {
//       case 'CASH':
//         return AppTheme.successGreen;
//       case 'CHEQUE':
//         return AppTheme.primaryBlue;
//       case 'MIXED':
//         return AppTheme.warningAmber;
//       default:
//         return AppTheme.primaryBlue;
//     }
//   }

//   Future<void> _selectDate() async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: _selectedDate ?? DateTime.now(),
//       firstDate: DateTime.now().subtract(const Duration(days: 365)),
//       lastDate: DateTime.now(),
//     );

//     if (picked != null && picked != _selectedDate) {
//       setState(() {
//         _selectedDate = picked;
//       });
//     }
//   }

//   Future<void> _selectDateRange() async {
//     final now = DateTime.now();
//     final picked = await showDateRangePicker(
//       context: context,
//       firstDate: now.subtract(const Duration(days: 365)),
//       lastDate: now,
//       initialDateRange: DateTimeRange(start: _startDate, end: _endDate),
//     );

//     if (picked != null) {
//       setState(() {
//         _startDate = picked.start;
//         _endDate = picked.end;
//       });
//     }
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mobile_sales_app/business_logic/models/report_models.dart';
import 'package:mobile_sales_app/business_logic/providers/reports_provider.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class ReportViewScreen extends ConsumerStatefulWidget {
  final ReportType reportType;
  final DateTime? selectedDate;

  const ReportViewScreen({
    super.key,
    required this.reportType,
    this.selectedDate,
  });

  @override
  ConsumerState<ReportViewScreen> createState() => _ReportViewScreenState();
}

class _ReportViewScreenState extends ConsumerState<ReportViewScreen> {
  DateTime? _selectedDate;
  late DateTime _startDate;
  late DateTime _endDate;
  String? _selectedCustomerCode;
  String? _selectedStoreCode;

  @override
  void initState() {
    super.initState();
    final initial = widget.selectedDate ?? DateTime.now();
    _selectedDate = initial;
    _startDate = DateTime(initial.year, initial.month, initial.day);
    _endDate = DateTime(initial.year, initial.month, initial.day);
  }

  SalesSummaryFilter get _salesFilter => SalesSummaryFilter(
    startDate: _startDate,
    endDate: _endDate,
    customerCode: _selectedCustomerCode,
  );

  String _formatCurrency(double amount) => 'Rs. ${amount.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppTheme.getPrimaryColor(context);

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: Text(_getReportTitle()),
        actions: [
          if (widget.reportType == ReportType.salesSummary)
            IconButton(
              tooltip: 'Select Date Range',
              onPressed: _selectDateRange,
              icon: Icon(Icons.date_range_rounded, color: primaryColor),
            )
          else if (widget.reportType == ReportType.collectionSummary)
            IconButton(
              tooltip: 'Select Date',
              onPressed: _selectDate,
              icon: Icon(
                Icons.calendar_today_rounded,
                color: primaryColor,
                size: 20,
              ),
            ),
          const SizedBox(width: 4),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: AppTheme.getBorderColor(context),
          ),
        ),
      ),
      body: _buildReportContent(),
    );
  }

  String _getReportTitle() {
    switch (widget.reportType) {
      case ReportType.salesSummary:
        return 'Sales Summary';
      case ReportType.collectionSummary:
        return 'Collection Summary';
      case ReportType.stockInHand:
        return 'Stock in Hand';
    }
  }

  Widget _buildReportContent() {
    switch (widget.reportType) {
      case ReportType.salesSummary:
        return _buildSalesSummary();
      case ReportType.collectionSummary:
        return _buildCollectionSummary();
      case ReportType.stockInHand:
        return _buildStockInHand();
    }
  }

  // ───────────────────────── Sales Summary ─────────────────────────

  Widget _buildSalesSummary() {
    final filter = _salesFilter;
    final salesSummaryAsync = ref.watch(salesSummaryFilteredProvider(filter));

    return salesSummaryAsync.when(
      data: (summary) => _buildSalesSummaryContent(summary),
      loading: () => Center(
        child: CircularProgressIndicator(
          color: AppTheme.getPrimaryColor(context),
        ),
      ),
      error: (error, _) => _buildErrorState(
        title: 'Unable to Load Sales Summary',
        message: error.toString(),
        onRetry: () => ref.invalidate(salesSummaryFilteredProvider(filter)),
      ),
    );
  }

  Widget _buildSalesSummaryContent(SalesSummaryData summary) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final accentColor = AppTheme.getAccentColor(context);
    final successColor = AppTheme.getSuccessColor(context);
    final warningColor = AppTheme.getWarningColor(context);
    final borderColor = AppTheme.getBorderColor(context);

    final customerOptions = summary.availableCustomers;
    final hasSelectedCustomer =
        _selectedCustomerCode != null &&
        customerOptions.any((c) => c.code == _selectedCustomerCode);
    final dropdownValue = hasSelectedCustomer ? _selectedCustomerCode : null;

    final totalPayments =
        summary.totalCash + summary.totalCredit + summary.totalCheque;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Unified Filter Card (Date Range + Customer)
          Container(
            decoration: AppTheme.getCardDecoration(context),
            child: Column(
              children: [
                InkWell(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppTheme.radiusCard),
                  ),
                  onTap: _selectDateRange,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 13, 12, 13),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: AppTheme.getTonalIconDecoration(
                            context,
                            primaryColor,
                            radius: AppTheme.radiusSm,
                          ),
                          child: Icon(
                            Icons.date_range_rounded,
                            size: 18,
                            color: primaryColor,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Date Range',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w500,
                                  color: AppTheme.getSecondaryTextColor(
                                    context,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                summary.date,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.getPrimaryTextColor(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: _selectDateRange,
                          child: const Text('Change'),
                        ),
                      ],
                    ),
                  ),
                ),
                Divider(height: 1, color: borderColor),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  child: DropdownButtonFormField<String?>(
                    value: dropdownValue,
                    isExpanded: true,
                    dropdownColor: AppTheme.getCardColor(context),
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                    decoration: InputDecoration(
                      labelText: 'Customer Filter',
                      prefixIcon: Icon(
                        Icons.person_outline_rounded,
                        size: 20,
                        color: primaryColor,
                      ),
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text('All Customers'),
                      ),
                      ...customerOptions.map(
                        (c) => DropdownMenuItem<String?>(
                          value: c.code,
                          child: Text(
                            '${c.name} (${c.code})',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                    onChanged: (val) {
                      setState(() => _selectedCustomerCode = val);
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Primary KPI Row
          Row(
            children: [
              Expanded(
                child: _buildKpiCard(
                  label: 'Total Sales',
                  value: _formatCurrency(summary.totalSales),
                  icon: Icons.trending_up_rounded,
                  color: primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildKpiCard(
                  label: 'Invoices',
                  value: '${summary.invoiceCount}',
                  icon: Icons.receipt_outlined,
                  color: accentColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Payment Breakdown Card with Proportional Bars
          _buildSectionCard(
            title: 'Payment Breakdown',
            child: Column(
              children: [
                _buildPaymentProgressRow(
                  label: 'Cash',
                  amount: summary.totalCash,
                  total: totalPayments,
                  color: successColor,
                ),
                const SizedBox(height: 12),
                _buildPaymentProgressRow(
                  label: 'Credit',
                  amount: summary.totalCredit,
                  total: totalPayments,
                  color: warningColor,
                ),
                const SizedBox(height: 12),
                _buildPaymentProgressRow(
                  label: 'Cheque',
                  amount: summary.totalCheque,
                  total: totalPayments,
                  color: primaryColor,
                ),
              ],
            ),
          ),

          // Item Breakdown
          if (summary.topProducts.isNotEmpty) ...[
            const SizedBox(height: 14),
            _buildSectionCard(
              title: 'Item Breakdown',
              trailingText: '${summary.topProducts.length} items',
              padding: EdgeInsets.zero,
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: summary.topProducts.length,
                separatorBuilder: (_, _) =>
                    Divider(height: 1, color: borderColor),
                itemBuilder: (_, i) => _buildProductRow(summary.topProducts[i]),
              ),
            ),
          ],

          // Customer-Wise Analysis
          if (summary.customerSummaries.isNotEmpty) ...[
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Customer-Wise Analysis',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                  Text(
                    '${summary.customerSummaries.length} customers',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ...summary.customerSummaries.map(_buildCustomerSummaryCard),
          ] else ...[
            const SizedBox(height: 20),
            _buildEmptyInlineState('No sales found for the selected filter.'),
          ],
        ],
      ),
    );
  }

  Widget _buildCustomerSummaryCard(CustomerSalesSummary customer) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final successColor = AppTheme.getSuccessColor(context);
    final warningColor = AppTheme.getWarningColor(context);
    final borderColor = AppTheme.getBorderColor(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: AppTheme.getCardDecoration(context),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          iconColor: primaryColor,
          collapsedIconColor: AppTheme.getTertiaryTextColor(context),
          title: Text(
            customer.customerName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              color: AppTheme.getPrimaryTextColor(context),
            ),
          ),
          subtitle: Text(
            '${customer.customerCode} · ${customer.invoiceCount} invoice(s)',
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ),
          trailing: Text(
            _formatCurrency(customer.totalSales),
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 13.5,
              color: primaryColor,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          children: [
            Divider(height: 1, color: borderColor),
            const SizedBox(height: 10),
            _buildPaymentLine('Cash', customer.totalCash, successColor),
            const SizedBox(height: 6),
            _buildPaymentLine('Credit', customer.totalCredit, warningColor),
            const SizedBox(height: 6),
            _buildPaymentLine('Cheque', customer.totalCheque, primaryColor),
            if (customer.items.isNotEmpty) ...[
              const SizedBox(height: 12),
              Divider(height: 1, color: borderColor),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Items (${customer.items.length})',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.getSecondaryTextColor(context),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              ...customer.items.map(
                (item) => _buildProductRow(item, compact: true),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ───────────────────────── Collection Summary ─────────────────────────

  Widget _buildCollectionSummary() {
    final collectionSummaryAsync = ref.watch(
      collectionSummaryProvider(_selectedDate),
    );

    return collectionSummaryAsync.when(
      data: (summary) => _buildCollectionSummaryContent(summary),
      loading: () => Center(
        child: CircularProgressIndicator(
          color: AppTheme.getPrimaryColor(context),
        ),
      ),
      error: (error, _) => _buildErrorState(
        title: 'Unable to Load Collections',
        message: error.toString(),
        onRetry: () => ref.invalidate(collectionSummaryProvider(_selectedDate)),
      ),
    );
  }

  Widget _buildCollectionSummaryContent(CollectionSummaryData summary) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final successColor = AppTheme.getSuccessColor(context);
    final accentColor = AppTheme.getAccentColor(context);
    final borderColor = AppTheme.getBorderColor(context);
    final total = summary.cashCollected + summary.chequeCollected;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Tappable Date Filter Card
          Container(
            decoration: AppTheme.getCardDecoration(context),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppTheme.radiusCard),
              onTap: _selectDate,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 13, 12, 13),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: AppTheme.getTonalIconDecoration(
                        context,
                        primaryColor,
                        radius: AppTheme.radiusSm,
                      ),
                      child: Icon(
                        Icons.calendar_today_rounded,
                        size: 17,
                        color: primaryColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Collection Date',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            summary.date,
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: _selectDate,
                      child: const Text('Change'),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _buildKpiCard(
                  label: 'Total Collected',
                  value: _formatCurrency(summary.totalCollected),
                  icon: Icons.account_balance_wallet_outlined,
                  color: successColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildKpiCard(
                  label: 'Receipts',
                  value: '${summary.receiptCount}',
                  icon: Icons.receipt_long_outlined,
                  color: accentColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          _buildSectionCard(
            title: 'Collection Breakdown',
            child: Column(
              children: [
                _buildPaymentProgressRow(
                  label: 'Cash',
                  amount: summary.cashCollected,
                  total: total,
                  color: successColor,
                ),
                const SizedBox(height: 12),
                _buildPaymentProgressRow(
                  label: 'Cheque',
                  amount: summary.chequeCollected,
                  total: total,
                  color: primaryColor,
                ),
              ],
            ),
          ),

          if (summary.topPayments.isNotEmpty) ...[
            const SizedBox(height: 14),
            _buildSectionCard(
              title: 'Customer Payments',
              trailingText: '${summary.topPayments.length} receipts',
              padding: EdgeInsets.zero,
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: summary.topPayments.length,
                separatorBuilder: (_, _) =>
                    Divider(height: 1, color: borderColor),
                itemBuilder: (_, i) =>
                    _buildCustomerPaymentRow(summary.topPayments[i]),
              ),
            ),
          ] else ...[
            const SizedBox(height: 20),
            _buildEmptyInlineState('No collections recorded for this date.'),
          ],
        ],
      ),
    );
  }

  // ───────────────────────── Stock in Hand ─────────────────────────

  Widget _buildStockInHand() {
    final stockAsync = ref.watch(
      stockInHandByStoreProvider(_selectedStoreCode),
    );

    return stockAsync.when(
      data: (stockData) => _buildStockInHandContent(stockData),
      loading: () => Center(
        child: CircularProgressIndicator(
          color: AppTheme.getPrimaryColor(context),
        ),
      ),
      error: (error, _) => _buildErrorState(
        title: 'Unable to Load Stock',
        message: error.toString(),
        onRetry: () =>
            ref.invalidate(stockInHandByStoreProvider(_selectedStoreCode)),
      ),
    );
  }

  Widget _buildStockInHandContent(List<StockInHandData> stockData) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final borderColor = AppTheme.getBorderColor(context);
    final totalStockValue = stockData.fold(
      0.0,
      (sum, item) => sum + item.stockValue,
    );
    final storesAsync = ref.watch(reportStoresProvider);
    final todayString = DateFormat('yyyy-MM-dd').format(DateTime.now());

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            children: [
              // Unified As-at Date + Store Filter Card
              Container(
                decoration: AppTheme.getCardDecoration(context),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.calendar_today_rounded,
                            size: 16,
                            color: primaryColor,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'As at $todayString',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    storesAsync.maybeWhen(
                      data: (stores) {
                        if (stores.isEmpty) return const SizedBox.shrink();
                        final validValue =
                            _selectedStoreCode != null &&
                                stores.any((s) => s.code == _selectedStoreCode)
                            ? _selectedStoreCode
                            : null;
                        return Column(
                          children: [
                            Divider(height: 1, color: borderColor),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              child: DropdownButtonFormField<String?>(
                                value: validValue,
                                isExpanded: true,
                                dropdownColor: AppTheme.getCardColor(context),
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.getPrimaryTextColor(context),
                                ),
                                decoration: InputDecoration(
                                  labelText: 'Store Filter',
                                  prefixIcon: Icon(
                                    Icons.store_outlined,
                                    size: 20,
                                    color: primaryColor,
                                  ),
                                  filled: false,
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                                items: [
                                  const DropdownMenuItem<String?>(
                                    value: null,
                                    child: Text('All Stores'),
                                  ),
                                  ...stores.map(
                                    (s) => DropdownMenuItem<String?>(
                                      value: s.code,
                                      child: Text(
                                        '${s.name} (${s.code})',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ],
                                onChanged: (val) {
                                  setState(() => _selectedStoreCode = val);
                                },
                              ),
                            ),
                          ],
                        );
                      },
                      orElse: () => const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Total Stock Value Banner Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: AppTheme.getCardDecoration(context),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: AppTheme.getTonalIconDecoration(
                        context,
                        primaryColor,
                        radius: AppTheme.radiusMd,
                      ),
                      child: Icon(
                        Icons.inventory_2_outlined,
                        color: primaryColor,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Stock Value',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _formatCurrency(totalStockValue),
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: primaryColor,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${stockData.length} Items',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        Expanded(
          child: stockData.isEmpty
              ? Center(
                  child: _buildEmptyInlineState('No stock items available.'),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  itemCount: stockData.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) =>
                      _buildStockItem(stockData[index]),
                ),
        ),
      ],
    );
  }

  // ───────────────────────── Shared Modern Components ─────────────────────────

  Widget _buildKpiCard({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppTheme.getCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: AppTheme.getTonalIconDecoration(
              context,
              color,
              radius: AppTheme.radiusSm,
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ),
          const SizedBox(height: 3),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: color,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    String? trailingText,
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(16),
  }) {
    return Container(
      decoration: AppTheme.getCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
                if (trailingText != null)
                  Text(
                    trailingText,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
              ],
            ),
          ),
          Divider(height: 1, color: AppTheme.getBorderColor(context)),
          Padding(padding: padding, child: child),
        ],
      ),
    );
  }

  Widget _buildPaymentProgressRow({
    required String label,
    required double amount,
    required double total,
    required Color color,
  }) {
    final double ratio = total > 0 ? (amount / total).clamp(0.0, 1.0) : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            Text(
              _formatCurrency(amount),
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: color,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 6,
            backgroundColor: AppTheme.getSurfaceColor(context),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentLine(String type, double amount, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          type,
          style: TextStyle(
            fontSize: 13,
            color: AppTheme.getSecondaryTextColor(context),
          ),
        ),
        Text(
          _formatCurrency(amount),
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: color,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }

  Widget _buildProductRow(ProductSalesItem product, {bool compact = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 0 : 16,
        vertical: compact ? 6 : 12,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.productName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.5,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  product.productCode,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppTheme.getTertiaryTextColor(context),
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
                _formatCurrency(product.totalAmount),
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: AppTheme.getPrimaryTextColor(context),
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                product.freeQty > 0
                    ? 'Qty ${product.quantitySold} (+${product.freeQty} FOC)'
                    : 'Qty ${product.quantitySold}',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.getSecondaryTextColor(context),
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerPaymentRow(CustomerPaymentItem payment) {
    final typeColor = _getPaymentTypeColor(context, payment.paymentType);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  payment.customerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.5,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${payment.customerId} · ${payment.paymentType}',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: typeColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            _formatCurrency(payment.amountPaid),
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13.5,
              color: AppTheme.getPrimaryTextColor(context),
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStockItem(StockInHandData stock) {
    final isLowStock = stock.currentStock < 10;
    final statusColor = isLowStock
        ? AppTheme.getErrorColor(context)
        : AppTheme.getSuccessColor(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppTheme.getCardDecoration(context, isError: isLowStock),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: AppTheme.getTonalIconDecoration(
              context,
              statusColor,
              radius: 12,
            ),
            child: Icon(
              isLowStock
                  ? Icons.warning_amber_rounded
                  : Icons.inventory_2_outlined,
              size: 20,
              color: statusColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stock.productName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  stock.category.isNotEmpty
                      ? '${stock.productCode} · ${stock.category}'
                      : stock.productCode,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppTheme.getSecondaryTextColor(context),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Qty ${stock.currentStock}',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  color: statusColor,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _formatCurrency(stock.stockValue),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 11.5,
                  color: AppTheme.getSecondaryTextColor(context),
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyInlineState(String message) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: AppTheme.getCardDecoration(context),
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            color: AppTheme.getSecondaryTextColor(context),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState({
    required String title,
    required String message,
    required VoidCallback onRetry,
  }) {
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
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.5,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Color _getPaymentTypeColor(BuildContext context, String paymentType) {
    switch (paymentType.toUpperCase()) {
      case 'CASH':
        return AppTheme.getSuccessColor(context);
      case 'CHEQUE':
        return AppTheme.getPrimaryColor(context);
      case 'MIXED':
        return AppTheme.getWarningColor(context);
      default:
        return AppTheme.getPrimaryColor(context);
    }
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _selectDateRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now,
      initialDateRange: DateTimeRange(start: _startDate, end: _endDate),
    );

    if (picked != null) {
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
      });
    }
  }
}
