import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mobile_sales_app/business_logic/providers/customer_statement_provider.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class CustomerStatementScreen extends ConsumerStatefulWidget {
  final String customerId;
  final String customerName;

  const CustomerStatementScreen({
    super.key,
    required this.customerId,
    required this.customerName,
  });

  @override
  ConsumerState<CustomerStatementScreen> createState() => _CustomerStatementScreenState();
}

class _CustomerStatementScreenState extends ConsumerState<CustomerStatementScreen> {
  final NumberFormat _currencyFormat = NumberFormat('#,##0.00');

  @override
  Widget build(BuildContext context) {
    final statementAsync = ref.watch(customerStatementProvider(widget.customerId));

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Customer Statement'),
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.cardWhite,
        elevation: 0,
      ),
      body: statementAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
        data: (data) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderCard(context, data),
                const SizedBox(height: 20),
                
                // Ageing Analysis
                _buildSectionHeader('Ageing Analysis'),
                _buildAgeingCard(context, data.ageing),
                const SizedBox(height: 24),
                
                // Outstanding Invoices
                _buildSectionHeader('Outstanding Bills (${data.outstandingInvoices.length})'),
                if (data.outstandingInvoices.isEmpty)
                  _buildEmptyState('No outstanding bills')
                else
                  ...data.outstandingInvoices.map((inv) => _buildInvoiceItem(context, inv)),
                const SizedBox(height: 24),

                // Recent Payments
                _buildSectionHeader('Recent Payments'),
                if (data.recentPayments.isEmpty)
                  _buildEmptyState('No recent payments')
                else
                  ...data.recentPayments.map((receipt) => _buildPaymentItem(context, receipt)),
                const SizedBox(height: 24),

                // Recent Invoices
                _buildSectionHeader('Recent Invoices'),
                if (data.recentInvoices.isEmpty)
                  _buildEmptyState('No recent invoices')
                else
                  ...data.recentInvoices.map((inv) => _buildRecentInvoiceItem(context, inv)),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, CustomerStatementData data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryBlue, AppTheme.primaryBlue.withValues(alpha: 0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryBlue.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.white24,
                child: Text(
                  data.customerName.isNotEmpty ? data.customerName[0].toUpperCase() : 'C',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.customerName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      data.customerId,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Total Outstanding Balance',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            'Rs.${_currencyFormat.format(data.totalOutstanding)}',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.getBusinessCardDecoration(context),
      child: Center(
        child: Text(
          message,
          style: TextStyle(color: AppTheme.getSecondaryTextColor(context)),
        ),
      ),
    );
  }

  Widget _buildAgeingCard(BuildContext context, AgeingData ageing) {
    return Container(
      decoration: AppTheme.getBusinessCardDecoration(context),
      child: Column(
        children: [
          _buildAgeingRow('0 - 30 Days', ageing.current, AppTheme.successGreen),
          const Divider(height: 1),
          _buildAgeingRow('31 - 60 Days', ageing.thirtyDays, AppTheme.warningAmber),
          const Divider(height: 1),
          _buildAgeingRow('61 - 90 Days', ageing.sixtyDays, Colors.orange),
          const Divider(height: 1),
          _buildAgeingRow('91 - 120 Days', ageing.ninetyDays, AppTheme.errorRed),
          const Divider(height: 1),
          _buildAgeingRow('120+ Days', ageing.overOneTwentyDays, Colors.red[900]!),
        ],
      ),
    );
  }

  Widget _buildAgeingRow(String label, double amount, Color dotColor) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          const Spacer(),
          Text(
            'Rs.${_currencyFormat.format(amount)}',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: amount > 0 ? AppTheme.getPrimaryTextColor(context) : AppTheme.getSecondaryTextColor(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceItem(BuildContext context, dynamic inv) {
    final balance = double.tryParse(inv.balance ?? '0') ?? 0.0;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: AppTheme.getBusinessCardDecoration(context),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.errorRed.withValues(alpha: 0.1),
          child: const Icon(Icons.receipt_long, color: AppTheme.errorRed),
        ),
        title: Text('Invoice #${inv.nno ?? 'Unknown'}', style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: const Text('Pending Payment'),
        trailing: Text(
          'Rs.${_currencyFormat.format(balance)}',
          style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.errorRed),
        ),
      ),
    );
  }

  Widget _buildPaymentItem(BuildContext context, dynamic receipt) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: AppTheme.getBusinessCardDecoration(context),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.successGreen.withValues(alpha: 0.1),
          child: const Icon(Icons.payment, color: AppTheme.successGreen),
        ),
        title: Text('Receipt #${receipt.receiptNo}', style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('Date: ${receipt.date ?? '-'}'),
        trailing: Text(
          'Rs.${_currencyFormat.format(receipt.paidAmount ?? 0)}',
          style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.successGreen),
        ),
      ),
    );
  }

  Widget _buildRecentInvoiceItem(BuildContext context, dynamic inv) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: AppTheme.getBusinessCardDecoration(context),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.primaryBlue.withValues(alpha: 0.1),
          child: const Icon(Icons.shopping_bag, color: AppTheme.primaryBlue),
        ),
        title: Text('Sales #${inv.slNo}', style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('Date: ${inv.slDate}'),
        trailing: Text(
          'Rs.${_currencyFormat.format(inv.netAmount)}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
