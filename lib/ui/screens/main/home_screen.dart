import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/downloads_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/ui/widgets/app_drawer.dart';
import 'package:mobile_sales_app/ui/widgets/custom_button.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late Future<DashboardMetrics> _metricsFuture;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _metricsFuture = ref.read(appDatabaseProvider).getDashboardMetrics();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _startNewBusinessDay() async {
    // Show confirmation dialog
    final confirm = await AppDialogs.showConfirm(
      context: context,
      title: 'Start New Business Day?',
      message:
          'This will clear today\'s day-end completion status and reset all download statuses. You will be able to download fresh data and perform new day-end processes. Are you sure?',
      confirmText: 'Start New Day',
      cancelText: 'Cancel',
    );

    if (confirm != true) return;

    // AppDialogs.showLoading(
    //   context: context,
    //   message: 'Starting new business day...',
    // );

    try {
      final success =
          await ref.read(dayEndProvider.notifier).startNewBusinessDay();

      if (mounted) {
        // AppDialogs.hideLoading(context);

        if (success) {
          // Reset all provider states to reflect the new business day
          ref.read(masterDataProvider.notifier).resetDownloadStates();
          await ref.read(collectionProvider.notifier).resetDownloadStates();
          await ref.read(itemProvider.notifier).resetDownloadStates();
          ref.read(downloadsProvider.notifier).resetSelections();
          ref.invalidate(dayEndProvider);

          // Show success dialog, then navigate to Downloads
          if (!mounted) return;
          await AppDialogs.showSuccess(
            context: context,
            title: 'New Business Day Started',
            message:
                'Day-end completion status has been cleared. You can now download fresh data and perform new transactions.',
          );
          if (mounted) {
            context.push(RouteNames.downloads); // <-- Navigate to Downloads
          }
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
        // AppDialogs.hideLoading(context);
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
    final canStartNewDay = dayEndState.todayStatus?.isFullyCompleted ?? false;
    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Dashboard'),
        elevation: 0,
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.cardWhite,
      ),
      drawer: const AppDrawer(
        currentRoute: RouteNames.home,
        // userName: 'John Doe',
        // userRole: 'Sales Manager',
      ),
      body: Column(
        children: [
          // Custom Tab Bar Container
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.getCardColor(context),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.getPrimaryTextColor(
                    context,
                  ).withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.getSurfaceColor(context),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(4),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppTheme.primaryBlue,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: AppTheme.cardWhite,
                unselectedLabelColor: AppTheme.getSecondaryTextColor(context),
                labelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                tabs: const [
                  Tab(
                    text: 'Sales Target',
                    icon: Icon(Icons.trending_up, size: 20),
                  ),
                  Tab(
                    text: 'Collections',
                    icon: Icon(Icons.pie_chart, size: 20),
                  ),
                ],
              ),
            ),
          ),

          // Tab Bar View Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildDashboardChart(isCollections: false),
                  _buildDashboardChart(isCollections: true),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'New Day',
                    prefixIcon: Icons.play_circle_fill,
                    backgroundColor: AppTheme.primaryBlue,
                    onPressed: () {
                      _startNewBusinessDay();
                    },
                  ),
                ),
                if (canStartNewDay) ...[
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      label: 'Start New Business Day',
                      prefixIcon: Icons.refresh,
                      backgroundColor: AppTheme.successGreen,
                      onPressed: _startNewBusinessDay,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                const SizedBox(width: 16),
                Expanded(
                  child: CustomButton(
                    label: 'Day End',
                    backgroundColor: AppTheme.accentOrange,
                    prefixIcon: Icons.flag,
                    onPressed: () {
                      context.push(RouteNames.dayEnd);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardChart({required bool isCollections}) {
    return FutureBuilder<DashboardMetrics>(
      future: _metricsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError || !snapshot.hasData) {
          return Center(
            child: Text(
              'Dashboard data is unavailable',
              style: TextStyle(color: AppTheme.getSecondaryTextColor(context)),
            ),
          );
        }
        final metrics = snapshot.data!;
        final values =
            isCollections ? metrics.dailyCollections : metrics.dailySales;
        final total =
            isCollections ? metrics.totalCollections : metrics.totalSales;
        final maxValue = values.fold<double>(
          0,
          (maximum, value) => value > maximum ? value : maximum,
        );
        final chartMax = maxValue == 0 ? 1.0 : maxValue * 1.25;
        final today = DateTime.now();
        final start = DateTime(
          today.year,
          today.month,
          today.day,
        ).subtract(const Duration(days: 6));
        return Container(
          decoration: AppTheme.getBusinessCardDecoration(context),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isCollections
                    ? 'Collections (Last 7 Days)'
                    : 'Sales (Last 7 Days)',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.getPrimaryTextColor(context),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${isCollections ? 'Collected' : 'Sales'}: ${total.toStringAsFixed(2)}',
                style: TextStyle(
                  color: AppTheme.getTertiaryTextColor(context),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: BarChart(
                  BarChartData(
                    maxY: chartMax,
                    borderData: FlBorderData(show: false),
                    gridData: const FlGridData(show: false),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final date = start.add(
                              Duration(days: value.toInt()),
                            );
                            return SideTitleWidget(
                              meta: meta,
                              child: Text(
                                '${date.day}/${date.month}',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: AppTheme.getTertiaryTextColor(context),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    barGroups:
                        values.asMap().entries.map((entry) {
                          return BarChartGroupData(
                            x: entry.key,
                            barRods: [
                              BarChartRodData(
                                toY: entry.value,
                                width: 22,
                                color:
                                    isCollections
                                        ? AppTheme.successGreen
                                        : AppTheme.primaryBlue,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(6),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                isCollections
                    ? 'Receipts recorded: ${metrics.dailyCollections.where((value) => value > 0).length}'
                    : 'Orders recorded: ${metrics.orderCount}',
                style: TextStyle(
                  color: AppTheme.getSecondaryTextColor(context),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ignore: unused_element
  Widget _buildCollectionsChart() {
    return Container(
      decoration: AppTheme.getBusinessCardDecoration(
        context,
      ), // Fixed: Using context-aware method
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Collections Overview',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.getPrimaryTextColor(context),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: AppTheme.statusBadgeDecoration(
                  AppTheme.successGreen,
                ),
                child: Text(
                  '↑ 12%',
                  style: TextStyle(
                    color: AppTheme.successGreen,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Monthly performance',
            style: TextStyle(
              color: AppTheme.getTertiaryTextColor(context),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 280,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 16,
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      tooltipBorderRadius: BorderRadius.circular(8),
                      getTooltipColor:
                          (group) => AppTheme.getPrimaryTextColor(
                            context,
                          ).withValues(alpha: 0.8),
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '\$${rod.toY.round()}K',
                          TextStyle(
                            color: AppTheme.cardWhite,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          final style = TextStyle(
                            color: AppTheme.getTertiaryTextColor(context),
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          );
                          Widget text;
                          switch (value.toInt()) {
                            case 0:
                              text = Text('Jan', style: style);
                              break;
                            case 1:
                              text = Text('Feb', style: style);
                              break;
                            case 2:
                              text = Text('Mar', style: style);
                              break;
                            case 3:
                              text = Text('Apr', style: style);
                              break;
                            case 4:
                              text = Text('May', style: style);
                              break;
                            case 5:
                              text = Text('Jun', style: style);
                              break;
                            default:
                              text = Text('', style: style);
                              break;
                          }
                          return SideTitleWidget(
                            meta: meta,
                            space: 8,
                            child: text,
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        interval: 4,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          return SideTitleWidget(
                            meta: meta,
                            space: 8,
                            child: Text(
                              '\$${value.toInt()}K',
                              style: TextStyle(
                                color: AppTheme.getTertiaryTextColor(context),
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    BarChartGroupData(
                      x: 0,
                      barRods: [
                        BarChartRodData(
                          toY: 8,
                          color: AppTheme.primaryBlue,
                          width: 22,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 1,
                      barRods: [
                        BarChartRodData(
                          toY: 10,
                          color: AppTheme.primaryBlueLight,
                          width: 22,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 2,
                      barRods: [
                        BarChartRodData(
                          toY: 14,
                          color: AppTheme.primaryBlue,
                          width: 22,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 3,
                      barRods: [
                        BarChartRodData(
                          toY: 12,
                          color: AppTheme.primaryBlueLight,
                          width: 22,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 4,
                      barRods: [
                        BarChartRodData(
                          toY: 9,
                          color: AppTheme.primaryBlue,
                          width: 22,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 5,
                      barRods: [
                        BarChartRodData(
                          toY: 15,
                          color: AppTheme.primaryBlueLight,
                          width: 22,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ],
                    ),
                  ],
                  gridData: FlGridData(
                    show: true,
                    drawHorizontalLine: true,
                    drawVerticalLine: false,
                    horizontalInterval: 4,
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: AppTheme.getBorderColor(
                          context,
                        ).withValues(alpha: 0.5),
                        strokeWidth: 1,
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ignore: unused_element
  Widget _buildSalesTargetChart() {
    return Container(
      decoration: AppTheme.getBusinessCardDecoration(
        context,
      ), // Fixed: Using context-aware method
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sales Target',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.getPrimaryTextColor(context),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: AppTheme.statusBadgeDecoration(
                  AppTheme.successGreen,
                ),
                child: Text(
                  '70% Complete',
                  style: TextStyle(
                    color: AppTheme.successGreen,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Current month progress',
            style: TextStyle(
              color: AppTheme.getTertiaryTextColor(context),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    sections: [
                      PieChartSectionData(
                        value: 70,
                        color: AppTheme.successGreen,
                        title: '',
                        radius: 60,
                      ),
                      PieChartSectionData(
                        value: 30,
                        color: AppTheme.getBorderColor(context),
                        title: '',
                        radius: 60,
                      ),
                    ],
                    sectionsSpace: 4,
                    centerSpaceRadius: 80,
                    startDegreeOffset: -90,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '70%',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    Text(
                      'Achieved',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.getTertiaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildLegendItem('Achieved', AppTheme.successGreen, '\$35K'),
              _buildLegendItem(
                'Remaining',
                AppTheme.getBorderColor(context),
                '\$15K',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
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
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.getTertiaryTextColor(context),
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
