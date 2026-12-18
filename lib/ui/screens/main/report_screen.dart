// import 'package:material_ui/material_ui.dart';
// import 'package:go_router/go_router.dart';
// // import 'package:mobile_sales_app/business_logic/models/report_models.dart';
// import 'package:mobile_sales_app/core/constants/app_constants.dart';
// import 'package:mobile_sales_app/core/routing/route_names.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';
// // import 'package:mobile_sales_app/ui/screens/main/report_view_screen.dart';

// class ReportScreen extends StatelessWidget {
//   const ReportScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final reports = [
//       {
//         'title': 'Sales Summary',
//         'subtitle': 'Daily sales summary',
//         'icon': Icons.bar_chart,
//         'color': AppTheme.primaryBlue,
//         'onTap': () => _navigateToReport(context, ReportType.salesSummary),
//       },
//       {
//         'title': 'Collection Summary',
//         'subtitle': 'Receipt collections & payments',
//         'icon': Icons.account_balance_wallet,
//         'color': AppTheme.successGreen,
//         'onTap': () => _navigateToReport(context, ReportType.collectionSummary),
//       },
//       // {
//       //   'title': 'Stock in Hand',
//       //   'subtitle': 'Current inventory & stock values',
//       //   'icon': Icons.inventory,
//       //   'color': AppTheme.accentOrange,
//       //   'onTap': () => _navigateToReport(context, ReportType.stockInHand),
//       // },
//     ];

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Reports'),
//         backgroundColor: AppTheme.primaryBlue,
//         foregroundColor: Colors.white,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // Header
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     AppTheme.primaryBlue.withValues(alpha: 0.1),
//                     AppTheme.primaryBlueLight.withValues(alpha: 0.05),
//                   ],
//                 ),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.analytics, color: AppTheme.primaryBlue, size: 32),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Business Reports',
//                           style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             color: AppTheme.primaryBlue,
//                           ),
//                         ),
//                         Text(
//                           'View your sales, collections & inventory reports',
//                           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                             color: AppTheme.getSecondaryTextColor(context),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 24),

//             // Reports Grid
//             Expanded(
//               child: GridView.count(
//                 crossAxisCount: 1,
//                 mainAxisSpacing: 16,
//                 childAspectRatio: 3.5,
//                 children: reports.map((report) {
//                   return InkWell(
//                     borderRadius: BorderRadius.circular(16),
//                     onTap: report['onTap'] as void Function(),
//                     child: Container(
//                       decoration: AppTheme.getBusinessCardDecoration(context),
//                       child: Padding(
//                         padding: const EdgeInsets.all(20),
//                         child: Row(
//                           children: [
//                             CircleAvatar(
//                               backgroundColor: (report['color'] as Color)
//                                   .withValues(alpha: 0.15),
//                               radius: 28,
//                               child: Icon(
//                                 report['icon'] as IconData,
//                                 color: report['color'] as Color,
//                                 size: 28,
//                               ),
//                             ),
//                             const SizedBox(width: 20),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Text(
//                                     report['title'] as String,
//                                     style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                                       fontWeight: FontWeight.bold,
//                                       color: AppTheme.getPrimaryTextColor(context),
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     report['subtitle'] as String,
//                                     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                                       color: AppTheme.getSecondaryTextColor(context),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Icon(
//                               Icons.arrow_forward_ios,
//                               color: AppTheme.getSecondaryTextColor(context),
//                               size: 16,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _navigateToReport(BuildContext context, ReportType reportType) {
//     // Use GoRouter's push method with the reportView route and query parameter
//     context.push(RouteNames.reportViewWithType(reportType.toString().split('.').last));
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class _ReportOption {
  final String title;
  final String subtitle;
  final String meta;
  final IconData icon;
  final Color color;
  final ReportType type;

  const _ReportOption({
    required this.title,
    required this.subtitle,
    required this.meta,
    required this.icon,
    required this.color,
    required this.type,
  });
}

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final successColor = AppTheme.getSuccessColor(context);

    final reports = <_ReportOption>[
      _ReportOption(
        title: 'Sales Summary',
        subtitle: 'Daily sales totals, discounts & order counts',
        meta: 'Orders · Net Value',
        icon: Icons.bar_chart_rounded,
        color: primaryColor,
        type: ReportType.salesSummary,
      ),
      _ReportOption(
        title: 'Collection Summary',
        subtitle: 'Receipt collections, cash & cheque breakdowns',
        meta: 'Cash · Cheque · Receipts',
        icon: Icons.account_balance_wallet_outlined,
        color: successColor,
        type: ReportType.collectionSummary,
      ),
      // _ReportOption(
      //   title: 'Stock in Hand',
      //   subtitle: 'Current inventory quantities & stock valuation',
      //   meta: 'Inventory · Valuation',
      //   icon: Icons.inventory_2_outlined,
      //   color: AppTheme.getAccentColor(context),
      //   type: ReportType.stockInHand,
      // ),
    ];

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Reports'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: AppTheme.getBorderColor(context),
          ),
        ),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
              children: [
                // Clean Editorial Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Business Reports',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Select a report to view detailed daily sales and route collection figures.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.getSecondaryTextColor(context),
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Available Reports List
                for (var i = 0; i < reports.length; i++) ...[
                  if (i > 0) const SizedBox(height: 12),
                  _ReportCard(
                    option: reports[i],
                    onTap: () => _navigateToReport(context, reports[i].type),
                  ),
                ],

                const SizedBox(height: 20),

                // Subtle Tonal Note
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.getSurfaceColor(context),
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    border: Border.all(color: AppTheme.getBorderColor(context)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 18,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Reports include all confirmed orders and collections recorded in your active trading session.',
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.4,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToReport(BuildContext context, ReportType reportType) {
    context.push(
      RouteNames.reportViewWithType(reportType.toString().split('.').last),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final _ReportOption option;
  final VoidCallback onTap;

  const _ReportCard({required this.option, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.getCardDecoration(context),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: AppTheme.getTonalIconDecoration(
                    context,
                    option.color,
                    radius: AppTheme.radiusMd,
                  ),
                  child: Icon(option.icon, color: option.color, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        option.title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        option.subtitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.getSecondaryTextColor(context),
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        option.meta,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: option.color,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right_rounded,
                  color: AppTheme.getTertiaryTextColor(context),
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
