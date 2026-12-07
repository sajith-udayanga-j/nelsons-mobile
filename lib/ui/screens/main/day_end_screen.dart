import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/custom_button.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class DayEndScreen extends ConsumerStatefulWidget {
  const DayEndScreen({super.key});

  @override
  ConsumerState<DayEndScreen> createState() => _DayEndScreenState();
}

class _DayEndScreenState extends ConsumerState<DayEndScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dayEndProvider.notifier).initialize();
    });
  }

  Future<void> _handleDayEnd() async {
    final state = ref.read(dayEndProvider);

    final String typeTitle;
    if (state.selectedType == DayEndType.all) {
      typeTitle = 'Day End (Sales & Receipts)';
    } else if (state.selectedType == DayEndType.sales) {
      typeTitle = 'Sales Day End';
    } else {
      typeTitle = 'Collections Day End';
    }

    final confirm = await AppDialogs.showConfirm(
      context: context,
      title: 'Confirm $typeTitle',
      message:
          'This will upload all pending records using save-sale-orders and save-sale-receipts, and complete the day end process. Are you sure you want to proceed?',
      confirmText: 'Proceed',
      cancelText: 'Cancel',
    );

    if (confirm != true) return;

    bool success;
    if (state.selectedType == DayEndType.all) {
      success = await ref.read(dayEndProvider.notifier).completeAllDayEnd();
    } else if (state.selectedType == DayEndType.sales) {
      success = await ref.read(dayEndProvider.notifier).completeSalesDayEnd();
    } else {
      success =
          await ref.read(dayEndProvider.notifier).completeCollectionsDayEnd();
    }

    if (success) {
      try {
        await ref.read(dayEndProvider.notifier).resetAllProviderStates();
      } catch (e) {
        Logger().e('Error resetting provider states: $e');
      }

      if (!mounted) return;

      await AppDialogs.showSuccess(
        context: context,
        title: '$typeTitle Completed',
        message:
            'Pending data has been successfully uploaded to the server and local data has been cleared.',
        onPressed: () {
          Navigator.of(context).pop(); // Close dialog
          if (state.hasCompletedToday) {
            Navigator.of(context).pop(); // Close screen
          }
        },
      );
    } else {
      final error = ref.read(dayEndProvider).error;
      if (!mounted) return;

      await AppDialogs.showError(
        context: context,
        title: '$typeTitle Failed',
        message: error ??
            'Failed to complete $typeTitle process. Please try again.',
      );
    }
  }

  Future<void> _startNewBusinessDay() async {
    final confirm = await AppDialogs.showConfirm(
      context: context,
      title: 'Start New Business Day?',
      message:
          'This will clear today\'s day-end completion status and reset all download statuses. You will be able to download fresh data and perform new day-end processes.\n\nAre you sure you want to start a new business day?',
      confirmText: 'Start New Day',
      cancelText: 'Cancel',
    );

    if (confirm != true) return;
    if (!mounted) return;

    AppDialogs.showLoading(
      context: context,
      message: 'Starting new business day...',
    );

    try {
      final success =
          await ref.read(dayEndProvider.notifier).startNewBusinessDay();

      if (mounted) {
        AppDialogs.hideLoading(context);

        if (success) {
          AppDialogs.showSuccess(
            context: context,
            title: 'New Business Day Started',
            message:
                'Day-end completion status has been cleared successfully. You can now download fresh data and perform new transactions.',
            onPressed: () {
              Navigator.of(context).pop();
            },
          );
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
        AppDialogs.hideLoading(context);
        AppDialogs.showError(
          context: context,
          title: 'Error',
          message:
              'An error occurred while starting new business day: ${e.toString()}',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(dayEndProvider);

    if (!state.isInitialized) {
      return Scaffold(
        backgroundColor: AppTheme.getBackgroundColor(context),
        appBar: AppBar(
          title: const Text('Day End'),
          elevation: 0,
          backgroundColor: AppTheme.primaryBlue,
          foregroundColor: AppTheme.cardWhite,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Day End'),
        elevation: 0,
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.cardWhite,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.cloud_upload_outlined,
                      size: 48,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Day End Summary',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Upload pending sales orders and receipts to conclude your day',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Completion status card (if any completed today)
            if (state.hasCompletedToday) ...[
              _buildCompletionStatusCard(),
              const SizedBox(height: 24),
            ],

            // Pending records status card
            _buildPendingRecordsCard(state),
            const SizedBox(height: 24),

            // Day End Type Selector
            _buildDayEndTypeSelector(),
            const SizedBox(height: 24),

            // Upload Progress (shown only when uploading)
            if (state.isUploading) ...[
              _buildUploadProgressCard(state),
              const SizedBox(height: 24),
            ],

            // Action Buttons
            _buildActionButtons(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildPendingRecordsCard(DayEndState state) {
    final pendingSales = state.pendingSalesCount;
    final pendingReceipts = state.pendingReceiptsCount;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.inventory_2_outlined, color: AppTheme.primaryBlue),
                const SizedBox(width: 10),
                Text(
                  'Pending Uploads',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildPendingCounterItem(
                    title: 'Sale Orders',
                    count: pendingSales,
                    icon: Icons.shopping_bag_outlined,
                    context: context,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildPendingCounterItem(
                    title: 'Sale Receipts',
                    count: pendingReceipts,
                    icon: Icons.receipt_long_outlined,
                    context: context,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPendingCounterItem({
    required String title,
    required int count,
    required IconData icon,
    required BuildContext context,
  }) {
    final bool hasPending = count > 0;
    final Color badgeColor =
        hasPending ? AppTheme.warningAmber : AppTheme.successGreen;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: badgeColor.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: badgeColor, size: 28),
          const SizedBox(height: 8),
          Text(
            count.toString(),
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: badgeColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.getPrimaryTextColor(context),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            hasPending ? 'Pending' : 'All Uploaded',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: badgeColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletionStatusCard() {
    final state = ref.watch(dayEndProvider);
    final todayStatus = state.todayStatus;

    if (todayStatus == null) return const SizedBox.shrink();

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.successGreen.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.successGreen.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Icon(
              Icons.check_circle,
              size: 48,
              color: AppTheme.successGreen,
            ),
            const SizedBox(height: 12),
            Text(
              'Day End Status for ${todayStatus.date}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.successGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatusItem(
                    'Sales',
                    todayStatus.salesCompleted,
                    todayStatus.salesCompletionTime,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatusItem(
                    'Collections',
                    todayStatus.collectionsCompleted,
                    todayStatus.collectionsCompletionTime,
                  ),
                ),
              ],
            ),
            if (todayStatus.isFullyCompleted) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.successGreen.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.celebration, color: AppTheme.successGreen),
                        const SizedBox(width: 8),
                        Text(
                          'Day End Fully Completed!',
                          style: TextStyle(
                            color: AppTheme.successGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _startNewBusinessDay,
                      icon: const Icon(Icons.refresh, color: Colors.white, size: 18),
                      label: const Text(
                        'Start New Business Day',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryBlue,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 2,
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

  Widget _buildStatusItem(
    String title,
    bool isCompleted,
    String? completionTime,
  ) {
    return Column(
      children: [
        Icon(
          isCompleted ? Icons.check_circle : Icons.pending,
          color: isCompleted
              ? AppTheme.successGreen
              : AppTheme.getSecondaryTextColor(context),
          size: 24,
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isCompleted
                ? AppTheme.successGreen
                : AppTheme.getSecondaryTextColor(context),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          isCompleted ? completionTime ?? 'Completed' : 'Pending',
          style: TextStyle(
            fontSize: 12,
            color: isCompleted
                ? AppTheme.successGreen
                : AppTheme.getSecondaryTextColor(context),
          ),
        ),
      ],
    );
  }

  Widget _buildDayEndTypeSelector() {
    final state = ref.watch(dayEndProvider);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Day End Scope',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.getPrimaryTextColor(context),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            // Option 1: Full Day End (Both)
            _buildDayEndOption(
              type: DayEndType.all,
              title: 'Full Day End (Sales & Receipts)',
              subtitle: 'Upload all pending sale orders and receipts at once',
              icon: Icons.sync,
              isCompleted: state.isFullyCompleted,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildDayEndOption(
                    type: DayEndType.sales,
                    title: 'Sales Only',
                    subtitle: 'Upload pending sales orders',
                    icon: Icons.shopping_bag_outlined,
                    isCompleted: state.salesCompleted,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDayEndOption(
                    type: DayEndType.collections,
                    title: 'Collections Only',
                    subtitle: 'Upload pending sale receipts',
                    icon: Icons.receipt_long_outlined,
                    isCompleted: state.collectionsCompleted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayEndOption({
    required DayEndType type,
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isCompleted,
  }) {
    final state = ref.watch(dayEndProvider);
    final isSelected = state.selectedType == type;
    final todayStatus = state.todayStatus;

    bool completedToday = false;
    String? completionTime;

    if (todayStatus != null) {
      if (type == DayEndType.all) {
        completedToday = todayStatus.isFullyCompleted;
      } else if (type == DayEndType.sales) {
        completedToday = todayStatus.salesCompleted;
        completionTime = todayStatus.salesCompletionTime;
      } else {
        completedToday = todayStatus.collectionsCompleted;
        completionTime = todayStatus.collectionsCompletionTime;
      }
    }

    final canSelect = !state.isUploading && !completedToday;

    return GestureDetector(
      onTap: canSelect
          ? () => ref.read(dayEndProvider.notifier).selectDayEndType(type)
          : null,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: completedToday
                ? AppTheme.successGreen
                : isSelected
                    ? AppTheme.primaryBlue
                    : AppTheme.getBorderColor(context),
            width: 2,
          ),
          color: completedToday
              ? AppTheme.successGreen.withValues(alpha: 0.08)
              : isSelected
                  ? AppTheme.primaryBlue.withValues(alpha: 0.08)
                  : Colors.transparent,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              completedToday ? Icons.check_circle : icon,
              color: completedToday
                  ? AppTheme.successGreen
                  : isSelected
                      ? AppTheme.primaryBlue
                      : AppTheme.getSecondaryTextColor(context),
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: completedToday
                    ? AppTheme.successGreen
                    : isSelected
                        ? AppTheme.primaryBlue
                        : AppTheme.getPrimaryTextColor(context),
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              completedToday
                  ? 'Completed ${completionTime ?? ''}'
                  : subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: completedToday
                    ? AppTheme.successGreen
                    : AppTheme.getSecondaryTextColor(context),
                fontSize: 11,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadProgressCard(DayEndState state) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.cloud_upload, color: AppTheme.primaryBlue),
                const SizedBox(width: 12),
                Text(
                  'Uploading Data',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: state.uploadProgress,
              backgroundColor: AppTheme.getBorderColor(context),
              valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
            ),
            const SizedBox(height: 12),
            Text(
              '${(state.uploadProgress * 100).toInt()}% Complete',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: AppTheme.primaryBlue,
              ),
            ),
            if (state.uploadStatus != null) ...[
              const SizedBox(height: 8),
              Text(
                state.uploadStatus!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.getSecondaryTextColor(context),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    final state = ref.watch(dayEndProvider);
    final bool canComplete;
    if (state.selectedType == DayEndType.all) {
      canComplete = state.canCompleteAll;
    } else if (state.selectedType == DayEndType.sales) {
      canComplete = state.canCompleteSales;
    } else {
      canComplete = state.canCompleteCollections;
    }

    final buttonLabel = state.isUploading ? 'Uploading...' : 'Complete Day End';

    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed:
                state.isUploading ? null : () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close),
            label: const Text('Cancel'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: BorderSide(color: AppTheme.getBorderColor(context)),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: CustomButton(
            label: buttonLabel,
            onPressed: canComplete ? _handleDayEnd : null,
            isDisabled: !canComplete,
            prefix: Icon(
              state.isUploading ? Icons.cloud_upload : Icons.check_circle,
            ),
          ),
        ),
      ],
    );
  }
}