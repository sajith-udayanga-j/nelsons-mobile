import 'package:flutter/material.dart';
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

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.selectedDate ?? DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getReportTitle()),
        actions: [
          if (widget.reportType != ReportType.stockInHand)
            IconButton(
              onPressed: _selectDate,
              icon: const Icon(Icons.calendar_today),
            ),
        ],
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

  Widget _buildSalesSummary() {
    final salesSummaryAsync = ref.watch(salesSummaryProvider(_selectedDate));

    return salesSummaryAsync.when(
      data: (summary) => _buildSalesSummaryContent(summary),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error, size: 64, color: AppTheme.errorRed),
            const SizedBox(height: 16),
            Text('Error loading sales summary: $error'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.refresh(salesSummaryProvider(_selectedDate)),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSalesSummaryContent(SalesSummaryData summary) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date Header
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: AppTheme.primaryBlue),
                  const SizedBox(width: 12),
                  Text(
                    'Sales for ${summary.date}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Summary Cards
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  'Total Sales',
                  'Rs.${summary.totalSales.toStringAsFixed(2)}',
                  Icons.trending_up,
                  AppTheme.primaryBlue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  'Invoices',
                  '${summary.invoiceCount}',
                  Icons.receipt,
                  AppTheme.accentOrange,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Payment Breakdown
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Payment Breakdown',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  _buildPaymentRow('Cash', summary.totalCash, AppTheme.successGreen),
                  const SizedBox(height: 8),
                  _buildPaymentRow('Credit', summary.totalCredit, AppTheme.warningAmber),
                  const SizedBox(height: 8),
                  _buildPaymentRow('Cheque', summary.totalCheque, AppTheme.primaryBlue),
                ],
              ),
            ),
          ),

          if (summary.topProducts.isNotEmpty) ...[
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Top Products',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    ...summary.topProducts.map((product) => _buildProductRow(product)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCollectionSummary() {
    final collectionSummaryAsync = ref.watch(collectionSummaryProvider(_selectedDate));

    return collectionSummaryAsync.when(
      data: (summary) => _buildCollectionSummaryContent(summary),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error, size: 64, color: AppTheme.errorRed),
            const SizedBox(height: 16),
            Text('Error loading collection summary: $error'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.refresh(collectionSummaryProvider(_selectedDate)),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollectionSummaryContent(CollectionSummaryData summary) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date Header
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: AppTheme.primaryBlue),
                  const SizedBox(width: 12),
                  Text(
                    'Collections for ${summary.date}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Summary Cards
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  'Total Collected',
                  'Rs.${summary.totalCollected.toStringAsFixed(2)}',
                  Icons.account_balance_wallet,
                  AppTheme.successGreen,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  'Receipts',
                  '${summary.receiptCount}',
                  Icons.receipt_long,
                  AppTheme.accentOrange,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Collection Breakdown
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Collection Breakdown',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  _buildPaymentRow('Cash', summary.cashCollected, AppTheme.successGreen),
                  const SizedBox(height: 8),
                  _buildPaymentRow('Cheque', summary.chequeCollected, AppTheme.primaryBlue),
                ],
              ),
            ),
          ),

          if (summary.topPayments.isNotEmpty) ...[
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Top Customer Payments',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    ...summary.topPayments.map((payment) => _buildCustomerPaymentRow(payment)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStockInHand() {
    final stockAsync = ref.watch(stockInHandProvider);

    return stockAsync.when(
      data: (stockData) => _buildStockInHandContent(stockData),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error, size: 64, color: AppTheme.errorRed),
            const SizedBox(height: 16),
            Text('Error loading stock data: $error'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.refresh(stockInHandProvider),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildStockInHandContent(List<StockInHandData> stockData) {
  //   final totalStockValue = stockData.fold(0.0, (sum, item) => sum + item.stockValue);

  //   return Column(
  //     children: [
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

  Widget _buildStockInHandContent(List<StockInHandData> stockData) {
  final totalStockValue = stockData.fold(0.0, (sum, item) => sum + item.stockValue);

  // Format today's date as yyyy-MM-dd
  final todayString = DateFormat('yyyy-MM-dd').format(DateTime.now());

  return Column(
    children: [
      // As at Date Header
      Container(
        margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.calendar_today, color: AppTheme.primaryBlue),
                const SizedBox(width: 12),
                Text(
                  'As at $todayString',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
          ),
        ),
      ),

      // Total Stock Value Card
      Container(
        margin: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.inventory, color: AppTheme.primaryBlue, size: 32),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Stock Value',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'Rs.${totalStockValue.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppTheme.primaryBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${stockData.length} Items',
                    style: TextStyle(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // Stock List
      Expanded(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: stockData.length,
          itemBuilder: (context, index) => _buildStockItem(stockData[index]),
        ),
      ),
    ],
  );
}

  Widget _buildSummaryCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentRow(String type, double amount, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            const SizedBox(width: 8),
            Text(type),
          ],
        ),
        Text(
          'Rs.${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildProductRow(ProductSalesItem product) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.productName,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  product.productCode,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Qty: ${product.quantitySold}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              Text(
                'Rs.${product.totalAmount.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerPaymentRow(CustomerPaymentItem payment) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  payment.customerName,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  payment.customerId,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Rs.${payment.amountPaid.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: _getPaymentTypeColor(payment.paymentType).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  payment.paymentType,
                  style: TextStyle(
                    fontSize: 10,
                    color: _getPaymentTypeColor(payment.paymentType),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStockItem(StockInHandData stock) {
    final isLowStock = stock.currentStock < 10; // Define low stock threshold

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isLowStock 
              ? AppTheme.errorRed.withValues(alpha: 0.1)
              : AppTheme.successGreen.withValues(alpha: 0.1),
          child: Icon(
            isLowStock ? Icons.warning : Icons.inventory_2,
            color: isLowStock ? AppTheme.errorRed : AppTheme.successGreen,
          ),
        ),
        title: Text(
          stock.productName,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Code: ${stock.productCode}'),
            if (stock.category.isNotEmpty)
              Text('Category: ${stock.category}'),
          ],
        ),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Stock: ${stock.currentStock}',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isLowStock ? AppTheme.errorRed : AppTheme.successGreen,
              ),
            ),
            Text(
              'Rs.${stock.stockValue.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Color _getPaymentTypeColor(String paymentType) {
    switch (paymentType.toUpperCase()) {
      case 'CASH':
        return AppTheme.successGreen;
      case 'CHEQUE':
        return AppTheme.primaryBlue;
      case 'MIXED':
        return AppTheme.warningAmber;
      default:
        return AppTheme.primaryBlue;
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
      setState(() {
        _selectedDate = picked;
      });
    }
  }
}