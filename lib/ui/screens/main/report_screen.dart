import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
// import 'package:mobile_sales_app/business_logic/models/report_models.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/ui/screens/main/report_view_screen.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reports = [
      {
        'title': 'Sales Summary',
        'subtitle': 'Daily sales summary',
        'icon': Icons.bar_chart,
        'color': AppTheme.primaryBlue,
        'onTap': () => _navigateToReport(context, ReportType.salesSummary),
      },
      {
        'title': 'Collection Summary',
        'subtitle': 'Receipt collections & payments',
        'icon': Icons.account_balance_wallet,
        'color': AppTheme.successGreen,
        'onTap': () => _navigateToReport(context, ReportType.collectionSummary),
      },
      {
        'title': 'Stock in Hand',
        'subtitle': 'Current inventory & stock values',
        'icon': Icons.inventory,
        'color': AppTheme.accentOrange,
        'onTap': () => _navigateToReport(context, ReportType.stockInHand),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primaryBlue.withValues(alpha: 0.1),
                    AppTheme.primaryBlueLight.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.analytics, color: AppTheme.primaryBlue, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Business Reports',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryBlue,
                          ),
                        ),
                        Text(
                          'View your sales, collections & inventory reports',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Reports Grid
            Expanded(
              child: GridView.count(
                crossAxisCount: 1,
                mainAxisSpacing: 16,
                childAspectRatio: 3.5,
                children: reports.map((report) {
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: report['onTap'] as void Function(),
                    child: Container(
                      decoration: AppTheme.getBusinessCardDecoration(context),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: (report['color'] as Color)
                                  .withValues(alpha: 0.15),
                              radius: 28,
                              child: Icon(
                                report['icon'] as IconData,
                                color: report['color'] as Color,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    report['title'] as String,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.getPrimaryTextColor(context),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    report['subtitle'] as String,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppTheme.getSecondaryTextColor(context),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: AppTheme.getSecondaryTextColor(context),
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToReport(BuildContext context, ReportType reportType) {
    // Use GoRouter's push method with the reportView route and query parameter
    context.push(RouteNames.reportViewWithType(reportType.toString().split('.').last));
  }
}
