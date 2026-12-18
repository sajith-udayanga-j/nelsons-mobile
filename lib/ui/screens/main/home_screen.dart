// import 'package:fl_chart/fl_chart.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:intl/intl.dart';
// import 'package:logger/logger.dart';
// import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/dashboard_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/downloads_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
// import 'package:mobile_sales_app/core/routing/route_names.dart';
// import 'package:mobile_sales_app/repository/dashboard_repository.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
// import 'package:mobile_sales_app/ui/widgets/app_drawer.dart';
// import 'package:mobile_sales_app/ui/widgets/custom_button.dart';
// import 'package:mobile_sales_app/ui/widgets/new_day_checklist_sheet.dart';

// class HomeScreen extends ConsumerStatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   ConsumerState<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends ConsumerState<HomeScreen>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   final NumberFormat _currencyFormat = NumberFormat('#,##0.00', 'en_US');

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       ref.read(dayEndProvider.notifier).initialize();
//       ref.invalidate(dashboardSummaryProvider);
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   String _formatRs(double amount) => 'Rs. ${_currencyFormat.format(amount)}';

//   String _formatCompactRs(double amount) {
//     if (amount >= 1000000) {
//       return 'Rs. ${(amount / 1000000).toStringAsFixed(2)}M';
//     }
//     if (amount >= 1000) {
//       return 'Rs. ${(amount / 1000).toStringAsFixed(1)}K';
//     }
//     return 'Rs. ${amount.toStringAsFixed(0)}';
//   }

//   Future<void> _refreshDashboard() async {
//     ref.invalidate(dashboardSummaryProvider);
//     await ref.read(dashboardSummaryProvider.future);
//   }

//   Future<void> _openDayEnd() async {
//     await context.push(RouteNames.dayEnd);
//     if (!mounted) return;
//     await ref.read(dayEndProvider.notifier).initialize();
//     ref.invalidate(dashboardSummaryProvider);
//   }

//   Future<void> _startNewBusinessDay() async {
//     final readiness =
//         await ref.read(dayEndProvider.notifier).checkNewDayReadiness();
//     if (!mounted) return;

//     final action = await NewDayChecklistSheet.show(
//       context,
//       readiness: readiness,
//       salesLabel: 'Sale Orders',
//     );
//     if (!mounted || action == NewDaySheetAction.none) return;

//     if (action == NewDaySheetAction.goToDayEnd) {
//       await _openDayEnd();
//       return;
//     }

//     try {
//       final success =
//           await ref.read(dayEndProvider.notifier).startNewBusinessDay();

//       if (mounted) {
//         if (success) {
//           ref.read(masterDataProvider.notifier).resetDownloadStates();
//           await ref.read(collectionProvider.notifier).resetDownloadStates();
//           await ref.read(itemProvider.notifier).resetDownloadStates();
//           ref.read(downloadsProvider.notifier).resetSelections();
//           ref.invalidate(dayEndProvider);
//           ref.invalidate(dashboardSummaryProvider);

//           if (!mounted) return;
//           await context.push(RouteNames.downloads);
//           if (!mounted) return;
//           await ref.read(dayEndProvider.notifier).initialize();
//           ref.invalidate(dashboardSummaryProvider);
//         } else {
//           final error = ref.read(dayEndProvider).error;
//           AppDialogs.showError(
//             context: context,
//             title: 'Failed to Start New Day',
//             message:
//                 error ?? 'Failed to start new business day. Please try again.',
//           );
//         }
//       }
//     } catch (e) {
//       if (mounted) {
//         AppDialogs.showError(
//           context: context,
//           title: 'Error',
//           message:
//               'An error occurred while starting new business day: ${e.toString()}',
//         );
//       }
//       Logger().e('Error starting new business day: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final dayEndState = ref.watch(dayEndProvider);
//     final dashboardAsync = ref.watch(dashboardSummaryProvider);
//     final summaryData = dashboardAsync.valueOrNull;
//     final hasActiveData =
//         summaryData != null &&
//         (summaryData.orderCount > 0 ||
//             summaryData.downloadedItems > 0 ||
//             summaryData.receiptCount > 0 ||
//             summaryData.totalAccounts > 0);
//     final isReadyToStartNewDay =
//         (dayEndState.todayStatus?.isFullyCompleted ?? false) ||
//         (summaryData != null && !hasActiveData);

//     return Scaffold(
//       backgroundColor: AppTheme.getBackgroundColor(context),
//       appBar: AppBar(
//         title: const Text('Dashboard'),
//         elevation: 0,
//         backgroundColor: AppTheme.primaryBlue,
//         foregroundColor: AppTheme.cardWhite,
//         actions: [
//           IconButton(
//             tooltip: 'Refresh Dashboard',
//             icon: const Icon(Icons.refresh),
//             onPressed: _refreshDashboard,
//           ),
//         ],
//       ),
//       drawer: const AppDrawer(currentRoute: RouteNames.home),
//       body: Column(
//         children: [
//           Container(
//             margin: const EdgeInsets.fromLTRB(16, 16, 16, 12),
//             decoration: BoxDecoration(
//               color: AppTheme.getCardColor(context),
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppTheme.getPrimaryTextColor(
//                     context,
//                   ).withValues(alpha: 0.08),
//                   blurRadius: 10,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: AppTheme.getSurfaceColor(context),
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               padding: const EdgeInsets.all(4),
//               child: TabBar(
//                 controller: _tabController,
//                 indicator: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   color: AppTheme.primaryBlue,
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppTheme.primaryBlue.withValues(alpha: 0.3),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 indicatorSize: TabBarIndicatorSize.tab,
//                 dividerColor: Colors.transparent,
//                 labelColor: AppTheme.cardWhite,
//                 unselectedLabelColor: AppTheme.getSecondaryTextColor(context),
//                 labelStyle: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 unselectedLabelStyle: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 tabs: const [
//                   Tab(
//                     text: 'Sale Orders',
//                     icon: Icon(Icons.shopping_bag_outlined, size: 20),
//                   ),
//                   Tab(
//                     text: 'Collections',
//                     icon: Icon(Icons.pie_chart, size: 20),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: dashboardAsync.when(
//                 loading: () => const Center(child: CircularProgressIndicator()),
//                 error:
//                     (error, _) => Center(
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(
//                             Icons.error_outline,
//                             size: 40,
//                             color: AppTheme.errorRed,
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             'Failed to load dashboard data',
//                             style: TextStyle(
//                               color: AppTheme.getPrimaryTextColor(context),
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           TextButton.icon(
//                             onPressed: _refreshDashboard,
//                             icon: const Icon(Icons.refresh),
//                             label: const Text('Retry'),
//                           ),
//                         ],
//                       ),
//                     ),
//                 data:
//                     (summary) => TabBarView(
//                       controller: _tabController,
//                       children: [
//                         _buildSaleOrdersTab(summary, dayEndState),
//                         _buildCollectionsTab(summary, dayEndState),
//                       ],
//                     ),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 16.0,
//               vertical: 12.0,
//             ),
//             child:
//                 isReadyToStartNewDay
//                     ? CustomButton(
//                       label: 'Start New Day',
//                       prefixIcon: Icons.play_circle_fill,
//                       backgroundColor: AppTheme.successGreen,
//                       onPressed: _startNewBusinessDay,
//                     )
//                     : Row(
//                       children: [
//                         Expanded(
//                           child: OutlinedButton.icon(
//                             onPressed: _startNewBusinessDay,
//                             icon: const Icon(Icons.refresh, size: 18),
//                             label: const Text('New Day'),
//                             style: OutlinedButton.styleFrom(
//                               padding: const EdgeInsets.symmetric(vertical: 14),
//                               foregroundColor: AppTheme.primaryBlue,
//                               side: BorderSide(color: AppTheme.primaryBlue),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           flex: 2,
//                           child: CustomButton(
//                             label: 'Day End',
//                             backgroundColor: AppTheme.accentOrange,
//                             prefixIcon: Icons.flag,
//                             onPressed: _openDayEnd,
//                           ),
//                         ),
//                       ],
//                     ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSaleOrdersTab(
//     DashboardSummary summary,
//     DayEndState dayEndState,
//   ) {
//     final hasOrderData =
//         summary.uploadedOrders > 0 || summary.pendingOrders > 0;
//     final ordersDayEndDone = dayEndState.todayStatus?.salesCompleted ?? false;

//     return RefreshIndicator(
//       onRefresh: _refreshDashboard,
//       child: SingleChildScrollView(
//         physics: const AlwaysScrollableScrollPhysics(),
//         child: Container(
//           decoration: AppTheme.getBusinessCardDecoration(context),
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Sale Orders Overview',
//                     style: TextStyle(
//                       fontSize: 19,
//                       fontWeight: FontWeight.w600,
//                       color: AppTheme.getPrimaryTextColor(context),
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 5,
//                     ),
//                     decoration: AppTheme.statusBadgeDecoration(
//                       summary.pendingOrders > 0
//                           ? AppTheme.accentOrange
//                           : AppTheme.successGreen,
//                     ),
//                     child: Text(
//                       '${summary.orderCount} Orders',
//                       style: TextStyle(
//                         color:
//                             summary.pendingOrders > 0
//                                 ? AppTheme.accentOrange
//                                 : AppTheme.successGreen,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 ordersDayEndDone
//                     ? 'Current session • Day End Completed'
//                     : 'Current session • ${summary.pendingOrders} pending upload',
//                 style: TextStyle(
//                   color: AppTheme.getTertiaryTextColor(context),
//                   fontSize: 13,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               SizedBox(
//                 height: 220,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     PieChart(
//                       PieChartData(
//                         sections:
//                             hasOrderData
//                                 ? [
//                                   if (summary.uploadedOrders > 0)
//                                     PieChartSectionData(
//                                       value: summary.uploadedOrders.toDouble(),
//                                       color: AppTheme.successGreen,
//                                       title: '',
//                                       radius: 42,
//                                     ),
//                                   if (summary.pendingOrders > 0)
//                                     PieChartSectionData(
//                                       value: summary.pendingOrders.toDouble(),
//                                       color: AppTheme.accentOrange,
//                                       title: '',
//                                       radius: 42,
//                                     ),
//                                 ]
//                                 : [
//                                   PieChartSectionData(
//                                     value: 1,
//                                     color: AppTheme.getBorderColor(context),
//                                     title: '',
//                                     radius: 42,
//                                   ),
//                                 ],
//                         sectionsSpace: hasOrderData ? 3 : 0,
//                         centerSpaceRadius: 68,
//                         startDegreeOffset: -90,
//                       ),
//                     ),
//                     Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(
//                           _formatCompactRs(summary.totalOrderAmount),
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: AppTheme.getPrimaryTextColor(context),
//                           ),
//                         ),
//                         const SizedBox(height: 2),
//                         Text(
//                           'Order Value',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: AppTheme.getTertiaryTextColor(context),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   Expanded(
//                     child: _buildKpiTile(
//                       label: 'Uploaded',
//                       value: '${summary.uploadedOrders} orders',
//                       color: AppTheme.successGreen,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: _buildKpiTile(
//                       label: 'Pending Sync',
//                       value: '${summary.pendingOrders} orders',
//                       color: AppTheme.accentOrange,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//               Row(
//                 children: [
//                   Expanded(
//                     child: _buildKpiTile(
//                       label: 'Total Orders',
//                       value: _formatRs(summary.totalOrderAmount),
//                       color: AppTheme.primaryBlue,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: _buildKpiTile(
//                       label: 'Discounts',
//                       value: _formatRs(summary.discountTotal),
//                       color: AppTheme.errorRed,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 14),
//               _buildFooterStrip(
//                 items: [
//                   ('Customers', '${summary.downloadedCustomers}'),
//                   ('Items', '${summary.downloadedItems}'),
//                   ('Pending Sync', '${summary.pendingOrders}'),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildCollectionsTab(
//     DashboardSummary summary,
//     DayEndState dayEndState,
//   ) {
//     final progress = summary.collectionProgressPercent;
//     final hasData = summary.totalCollected > 0 || summary.remainingArrears > 0;
//     final collectionsDayEndDone =
//         dayEndState.todayStatus?.collectionsCompleted ?? false;

//     return RefreshIndicator(
//       onRefresh: _refreshDashboard,
//       child: SingleChildScrollView(
//         physics: const AlwaysScrollableScrollPhysics(),
//         child: Container(
//           decoration: AppTheme.getBusinessCardDecoration(context),
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Collections Overview',
//                     style: TextStyle(
//                       fontSize: 19,
//                       fontWeight: FontWeight.w600,
//                       color: AppTheme.getPrimaryTextColor(context),
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 5,
//                     ),
//                     decoration: AppTheme.statusBadgeDecoration(
//                       AppTheme.successGreen,
//                     ),
//                     child: Text(
//                       '${progress.toStringAsFixed(0)}% Collected',
//                       style: TextStyle(
//                         color: AppTheme.successGreen,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 collectionsDayEndDone
//                     ? 'Current session • Day End Completed'
//                     : 'Current session • ${summary.accountsCollected}/${summary.totalAccounts} accounts paid',
//                 style: TextStyle(
//                   color: AppTheme.getTertiaryTextColor(context),
//                   fontSize: 13,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               SizedBox(
//                 height: 220,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     PieChart(
//                       PieChartData(
//                         sections:
//                             hasData
//                                 ? [
//                                   if (summary.totalCollected > 0)
//                                     PieChartSectionData(
//                                       value: summary.totalCollected,
//                                       color: AppTheme.successGreen,
//                                       title: '',
//                                       radius: 42,
//                                     ),
//                                   if (summary.remainingArrears > 0)
//                                     PieChartSectionData(
//                                       value: summary.remainingArrears,
//                                       color: AppTheme.getBorderColor(context),
//                                       title: '',
//                                       radius: 42,
//                                     ),
//                                 ]
//                                 : [
//                                   PieChartSectionData(
//                                     value: 1,
//                                     color: AppTheme.getBorderColor(context),
//                                     title: '',
//                                     radius: 42,
//                                   ),
//                                 ],
//                         sectionsSpace: hasData ? 3 : 0,
//                         centerSpaceRadius: 68,
//                         startDegreeOffset: -90,
//                       ),
//                     ),
//                     Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(
//                           '${progress.toStringAsFixed(0)}%',
//                           style: TextStyle(
//                             fontSize: 26,
//                             fontWeight: FontWeight.bold,
//                             color: AppTheme.getPrimaryTextColor(context),
//                           ),
//                         ),
//                         Text(
//                           'Collected',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: AppTheme.getTertiaryTextColor(context),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   Expanded(
//                     child: _buildKpiTile(
//                       label: 'Collected',
//                       value: _formatRs(summary.totalCollected),
//                       color: AppTheme.successGreen,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: _buildKpiTile(
//                       label: 'Remaining',
//                       value: _formatRs(summary.remainingArrears),
//                       color: AppTheme.getTertiaryTextColor(context),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//               Row(
//                 children: [
//                   Expanded(
//                     child: _buildKpiTile(
//                       label: 'Cash',
//                       value: _formatRs(summary.cashCollected),
//                       color: AppTheme.primaryBlue,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: _buildKpiTile(
//                       label: 'Cheque',
//                       value: _formatRs(summary.chequeCollected),
//                       color: AppTheme.accentOrange,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 14),
//               _buildFooterStrip(
//                 items: [
//                   ('Receipts', '${summary.receiptCount}'),
//                   ('Accounts', '${summary.totalAccounts}'),
//                   ('Target', _formatCompactRs(summary.totalArrearsTarget)),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildKpiTile({
//     required String label,
//     required String value,
//     required Color color,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         color: AppTheme.getSurfaceColor(context),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: AppTheme.getBorderColor(context).withValues(alpha: 0.6),
//         ),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 10,
//             height: 10,
//             decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   label,
//                   style: TextStyle(
//                     fontSize: 11,
//                     color: AppTheme.getTertiaryTextColor(context),
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   value,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w600,
//                     color: AppTheme.getPrimaryTextColor(context),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFooterStrip({required List<(String, String)> items}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         color: AppTheme.getSurfaceColor(context),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children:
//             items
//                 .map(
//                   (item) => Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         item.$1,
//                         style: TextStyle(
//                           fontSize: 11,
//                           color: AppTheme.getTertiaryTextColor(context),
//                         ),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         item.$2,
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.bold,
//                           color: AppTheme.getPrimaryTextColor(context),
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//                 .toList(),
//       ),
//     );
//   }
// }

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/dashboard_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/downloads_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/repository/dashboard_repository.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/ui/widgets/app_drawer.dart';
import 'package:mobile_sales_app/ui/widgets/custom_button.dart';
import 'package:mobile_sales_app/ui/widgets/new_day_checklist_sheet.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final NumberFormat _currencyFormat = NumberFormat('#,##0.00', 'en_US');

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dayEndProvider.notifier).initialize();
      ref.invalidate(dashboardSummaryProvider);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _formatRs(double amount) => 'Rs. ${_currencyFormat.format(amount)}';

  String _formatCompactRs(double amount) {
    if (amount >= 1000000) {
      return 'Rs. ${(amount / 1000000).toStringAsFixed(2)}M';
    }
    if (amount >= 1000) {
      return 'Rs. ${(amount / 1000).toStringAsFixed(1)}K';
    }
    return 'Rs. ${amount.toStringAsFixed(0)}';
  }

  Future<void> _refreshDashboard() async {
    ref.invalidate(dashboardSummaryProvider);
    await ref.read(dashboardSummaryProvider.future);
  }

  Future<void> _openDayEnd() async {
    await context.push(RouteNames.dayEnd);
    if (!mounted) return;
    await ref.read(dayEndProvider.notifier).initialize();
    ref.invalidate(dashboardSummaryProvider);
  }

  Future<void> _startNewBusinessDay() async {
    final readiness = await ref
        .read(dayEndProvider.notifier)
        .checkNewDayReadiness();
    if (!mounted) return;

    final action = await NewDayChecklistSheet.show(
      context,
      readiness: readiness,
      salesLabel: 'Sale Orders',
    );
    if (!mounted || action == NewDaySheetAction.none) return;

    if (action == NewDaySheetAction.goToDayEnd) {
      await _openDayEnd();
      return;
    }

    try {
      final success = await ref
          .read(dayEndProvider.notifier)
          .startNewBusinessDay();

      if (mounted) {
        if (success) {
          ref.read(masterDataProvider.notifier).resetDownloadStates();
          await ref.read(collectionProvider.notifier).resetDownloadStates();
          await ref.read(itemProvider.notifier).resetDownloadStates();
          ref.read(downloadsProvider.notifier).resetSelections();
          ref.invalidate(dayEndProvider);
          ref.invalidate(dashboardSummaryProvider);

          if (!mounted) return;
          await context.push(RouteNames.downloads);
          if (!mounted) return;
          await ref.read(dayEndProvider.notifier).initialize();
          ref.invalidate(dashboardSummaryProvider);
        } else {
          final error = ref.read(dayEndProvider).error;
          AppDialogs.showError(
            context: context,
            title: 'Failed to Start New Day',
            message:
                error ?? 'Failed to start new business day. Please try again.',
          );
        }
      }
    } catch (e) {
      if (mounted) {
        AppDialogs.showError(
          context: context,
          title: 'Error',
          message:
              'An error occurred while starting new business day: ${e.toString()}',
        );
      }
      Logger().e('Error starting new business day: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final dayEndState = ref.watch(dayEndProvider);
    final dashboardAsync = ref.watch(dashboardSummaryProvider);
    final summaryData = dashboardAsync.valueOrNull;
    final hasActiveData =
        summaryData != null &&
        (summaryData.orderCount > 0 ||
            summaryData.downloadedItems > 0 ||
            summaryData.receiptCount > 0 ||
            summaryData.totalAccounts > 0);
    final isReadyToStartNewDay =
        (dayEndState.todayStatus?.isFullyCompleted ?? false) ||
        (summaryData != null && !hasActiveData);

    final primary = AppTheme.getPrimaryColor(context);
    final error = AppTheme.getErrorColor(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Dashboard'),
            Text(
              DateFormat('EEE, d MMM yyyy').format(DateTime.now()),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh Dashboard',
            icon: Icon(
              Icons.refresh_rounded,
              color: AppTheme.getSecondaryTextColor(context),
            ),
            onPressed: _refreshDashboard,
          ),
          const SizedBox(width: 4),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      drawer: const AppDrawer(currentRoute: RouteNames.home),
      body: Column(
        children: [
          // Clean single-layer segmented tab switcher
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Container(
              height: 46,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppTheme.getSurfaceColor(context),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                  color: AppTheme.getCardColor(context),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: primary,
                unselectedLabelColor: AppTheme.getSecondaryTextColor(context),
                labelStyle: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                ),
                tabs: const [
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_bag_outlined, size: 17),
                        SizedBox(width: 6),
                        Text('Sale Orders'),
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.pie_chart_outline_rounded, size: 17),
                        SizedBox(width: 6),
                        Text('Collections'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: dashboardAsync.when(
                loading: () => Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: primary,
                  ),
                ),
                error: (_, __) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: AppTheme.getTonalIconDecoration(
                          context,
                          error,
                          radius: 16,
                        ),
                        child: Icon(
                          Icons.error_outline_rounded,
                          size: 28,
                          color: error,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Failed to load dashboard data',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      TextButton.icon(
                        onPressed: _refreshDashboard,
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
                data: (summary) => TabBarView(
                  controller: _tabController,
                  children: [
                    _buildSaleOrdersTab(summary, dayEndState),
                    _buildCollectionsTab(summary, dayEndState),
                  ],
                ),
              ),
            ),
          ),

          // Sticky modern action footer
          Container(
            decoration: BoxDecoration(
              color: AppTheme.getCardColor(context),
              border: Border(
                top: BorderSide(color: AppTheme.getBorderColor(context)),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: isReadyToStartNewDay
                    ? CustomButton(
                        label: 'Start New Day',
                        fullWidth: true,
                        prefixIcon: Icons.play_arrow_rounded,
                        backgroundColor: AppTheme.successGreen,
                        onPressed: _startNewBusinessDay,
                      )
                    : Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              label: 'New Day',
                              style: ButtonType.outlined,
                              prefixIcon: Icons.refresh_rounded,
                              onPressed: _startNewBusinessDay,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 2,
                            child: CustomButton(
                              label: 'Day End',
                              backgroundColor: AppTheme.accentOrange,
                              prefixIcon: Icons.flag_rounded,
                              onPressed: _openDayEnd,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSaleOrdersTab(
    DashboardSummary summary,
    DayEndState dayEndState,
  ) {
    final hasOrderData =
        summary.uploadedOrders > 0 || summary.pendingOrders > 0;
    final ordersDayEndDone = dayEndState.todayStatus?.salesCompleted ?? false;

    final primary = AppTheme.getPrimaryColor(context);
    final success = AppTheme.getSuccessColor(context);
    final accent = AppTheme.getAccentColor(context);
    final error = AppTheme.getErrorColor(context);
    final hasPending = summary.pendingOrders > 0;

    return RefreshIndicator(
      onRefresh: _refreshDashboard,
      color: primary,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 16),
        child: Container(
          decoration: AppTheme.getCardDecoration(context),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Expanded(
                    child: Text(
                      'Sale Orders Overview',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  Text(
                    '${summary.orderCount} Orders',
                    style: TextStyle(
                      color: hasPending ? accent : success,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                ordersDayEndDone
                    ? 'Current session · Day End completed'
                    : 'Current session · ${summary.pendingOrders} pending upload',
                style: TextStyle(
                  color: AppTheme.getTertiaryTextColor(context),
                  fontSize: 12.5,
                ),
              ),
              const SizedBox(height: 20),

              // Refined slimmer donut ring
              SizedBox(
                height: 200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    PieChart(
                      PieChartData(
                        sections: hasOrderData
                            ? [
                                if (summary.uploadedOrders > 0)
                                  PieChartSectionData(
                                    value: summary.uploadedOrders.toDouble(),
                                    color: success,
                                    title: '',
                                    radius: 26,
                                  ),
                                if (summary.pendingOrders > 0)
                                  PieChartSectionData(
                                    value: summary.pendingOrders.toDouble(),
                                    color: accent,
                                    title: '',
                                    radius: 26,
                                  ),
                              ]
                            : [
                                PieChartSectionData(
                                  value: 1,
                                  color: AppTheme.getBorderColor(context),
                                  title: '',
                                  radius: 26,
                                ),
                              ],
                        sectionsSpace: hasOrderData ? 3 : 0,
                        centerSpaceRadius: 68,
                        startDegreeOffset: -90,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _formatCompactRs(summary.totalOrderAmount),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Order Value',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.getTertiaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Clean 2x2 metric matrix (no nested boxes or dot clutter)
              const Divider(height: 1),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCell(
                      label: 'Uploaded',
                      value: '${summary.uploadedOrders} orders',
                      accentColor: success,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMetricCell(
                      label: 'Pending Sync',
                      value: '${summary.pendingOrders} orders',
                      accentColor: accent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCell(
                      label: 'Total Orders',
                      value: _formatRs(summary.totalOrderAmount),
                      accentColor: primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMetricCell(
                      label: 'Discounts',
                      value: _formatRs(summary.discountTotal),
                      accentColor: error,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              _buildFooterStrip(
                items: [
                  ('Customers', '${summary.downloadedCustomers}'),
                  ('Items', '${summary.downloadedItems}'),
                  ('Pending Sync', '${summary.pendingOrders}'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCollectionsTab(
    DashboardSummary summary,
    DayEndState dayEndState,
  ) {
    final progress = summary.collectionProgressPercent;
    final hasData = summary.totalCollected > 0 || summary.remainingArrears > 0;
    final collectionsDayEndDone =
        dayEndState.todayStatus?.collectionsCompleted ?? false;

    final primary = AppTheme.getPrimaryColor(context);
    final success = AppTheme.getSuccessColor(context);
    final accent = AppTheme.getAccentColor(context);

    return RefreshIndicator(
      onRefresh: _refreshDashboard,
      color: primary,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 16),
        child: Container(
          decoration: AppTheme.getCardDecoration(context),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Expanded(
                    child: Text(
                      'Collections Overview',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  Text(
                    '${progress.toStringAsFixed(0)}% Collected',
                    style: TextStyle(
                      color: success,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                collectionsDayEndDone
                    ? 'Current session · Day End completed'
                    : 'Current session · ${summary.accountsCollected}/${summary.totalAccounts} accounts paid',
                style: TextStyle(
                  color: AppTheme.getTertiaryTextColor(context),
                  fontSize: 12.5,
                ),
              ),
              const SizedBox(height: 20),

              SizedBox(
                height: 200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    PieChart(
                      PieChartData(
                        sections: hasData
                            ? [
                                if (summary.totalCollected > 0)
                                  PieChartSectionData(
                                    value: summary.totalCollected,
                                    color: success,
                                    title: '',
                                    radius: 26,
                                  ),
                                if (summary.remainingArrears > 0)
                                  PieChartSectionData(
                                    value: summary.remainingArrears,
                                    color: AppTheme.getBorderColor(context),
                                    title: '',
                                    radius: 26,
                                  ),
                              ]
                            : [
                                PieChartSectionData(
                                  value: 1,
                                  color: AppTheme.getBorderColor(context),
                                  title: '',
                                  radius: 26,
                                ),
                              ],
                        sectionsSpace: hasData ? 3 : 0,
                        centerSpaceRadius: 68,
                        startDegreeOffset: -90,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${progress.toStringAsFixed(0)}%',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                        Text(
                          'Collected',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.getTertiaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const Divider(height: 1),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCell(
                      label: 'Collected',
                      value: _formatRs(summary.totalCollected),
                      accentColor: success,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMetricCell(
                      label: 'Remaining',
                      value: _formatRs(summary.remainingArrears),
                      accentColor: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCell(
                      label: 'Cash',
                      value: _formatRs(summary.cashCollected),
                      accentColor: primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMetricCell(
                      label: 'Cheque',
                      value: _formatRs(summary.chequeCollected),
                      accentColor: accent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              _buildFooterStrip(
                items: [
                  ('Receipts', '${summary.receiptCount}'),
                  ('Accounts', '${summary.totalAccounts}'),
                  ('Target', _formatCompactRs(summary.totalArrearsTarget)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCell({
    required String label,
    required String value,
    required Color accentColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: AppTheme.getTertiaryTextColor(context),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: accentColor,
          ),
        ),
      ],
    );
  }

  Widget _buildFooterStrip({required List<(String, String)> items}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.getSurfaceColor(context),
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            for (int i = 0; i < items.length; i++) ...[
              if (i > 0)
                VerticalDivider(
                  width: 16,
                  thickness: 1,
                  color: AppTheme.getBorderColor(context),
                ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      items[i].$1,
                      style: TextStyle(
                        fontSize: 11,
                        color: AppTheme.getTertiaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      items[i].$2,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
