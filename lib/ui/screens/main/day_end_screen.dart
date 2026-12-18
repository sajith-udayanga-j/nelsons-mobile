import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/ui/widgets/custom_button.dart';
import 'package:mobile_sales_app/ui/widgets/custom_textfield.dart';

class DayEndScreen extends ConsumerStatefulWidget {
  const DayEndScreen({super.key});

  @override
  ConsumerState<DayEndScreen> createState() => _DayEndScreenState();
}

class _DayEndScreenState extends ConsumerState<DayEndScreen> {
  final _cashInHandController = TextEditingController();
  final _cashInHandFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _cashInHandController.addListener(_onCashInHandChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dayEndProvider.notifier).initialize();
    });
  }

  @override
  void dispose() {
    _cashInHandController.dispose();
    _cashInHandFocus.dispose();
    super.dispose();
  }

  void _onCashInHandChanged() {
    ref
        .read(dayEndProvider.notifier)
        .updateCashInHand(_cashInHandController.text);
  }

  Future<void> _handleUnifiedDayEnd() async {
    final notifier = ref.read(dayEndProvider.notifier);
    final state = ref.read(dayEndProvider);
    final salesCompleted = state.todayStatus?.salesCompleted ?? false;
    final collectionsCompleted =
        state.todayStatus?.collectionsCompleted ?? false;

    if (salesCompleted && collectionsCompleted) return;

    // 1. Validate POS Blind Close cash count BEFORE uploading anything
    if (!collectionsCompleted) {
      if (_cashInHandController.text.trim().isEmpty) {
        await AppDialogs.showError(
          context: context,
          title: 'Cash Count Required',
          message: 'Please count your physical cash and enter the Cash in Hand amount.',
        );
        return;
      }

      notifier.selectDayEndType(DayEndType.collections);
      final blindOk = await notifier.validateBlindClose();
      if (!mounted) return;
      if (!blindOk) {
        await AppDialogs.showError(
          context: context,
          title: 'Cash Count Mismatch',
          message: ref.read(dayEndProvider).error ?? 'Entered cash in hand is less than recorded collections. Please recount and try again.',
        );
        return;
      }
    }

    // 2. Single confirmation for the entire Day End flow
    final confirm = await AppDialogs.showConfirm(
      context: context,
      title: 'Confirm Day End',
      message: 'This will upload all pending sale orders and collection receipts to the server and clear local data for today. Are you sure you want to proceed?',
      confirmText: 'Complete Day End',
      cancelText: 'Cancel',
    );

    if (confirm != true) return;
    if (!mounted) return;

    // 3. Upload Sale Orders first (if not already completed)
    if (!salesCompleted && ref.read(dayEndProvider).canCompleteSales) {
      notifier.selectDayEndType(DayEndType.sales);
      final salesOk = await notifier.completeSalesDayEnd();
      if (!mounted) return;

      if (!salesOk) {
        final error = ref.read(dayEndProvider).error;
        await AppDialogs.showError(
          context: context,
          title: 'Sale Orders Upload Failed',
          message: error ?? 'Failed to upload pending sale orders. Please check your connection and try again.',
        );
        return;
      }
    }

    // 4. Upload Collections next (if not already completed)
    final latestCollectionsDone =
        ref.read(dayEndProvider).todayStatus?.collectionsCompleted ?? false;
    if (!latestCollectionsDone) {
      notifier.selectDayEndType(DayEndType.collections);
      final collectionsOk = await notifier.completeCollectionsDayEnd();
      if (!mounted) return;

      if (!collectionsOk) {
        final error = ref.read(dayEndProvider).error;
        await AppDialogs.showError(
          context: context,
          title: 'Collections Upload Failed',
          message: error ?? 'Sale orders uploaded, but collections upload failed. Please tap Complete Day End again to finish.',
        );
        return;
      }
    }

    // 5. Reset provider states cleanly
    try {
      await notifier.resetAllProviderStates();
    } catch (e) {
      Logger().e('Error resetting provider states: $e');
    }

    if (!mounted) return;
    await AppDialogs.showSuccess(
      context: context,
      title: 'Day End Completed',
      message: 'All pending sale orders and collection receipts have been uploaded to the server and local data has been cleared.',
      onPressed: () {
        Navigator.of(context).pop();
        if (ref.read(dayEndProvider).isFullyCompleted) {
          Navigator.of(context).pop();
        }
      },
    );
  }

  Future<void> _startNewBusinessDay() async {
    final confirm = await AppDialogs.showConfirm(
      context: context,
      title: 'Start New Business Day?',
      message: 'This will clear today\'s day-end completion status and reset all download statuses. You will be able to download fresh data and perform new day-end processes.\n\nAre you sure you want to start a new business day?',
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
      final success = await ref
          .read(dayEndProvider.notifier)
          .startNewBusinessDay();

      if (mounted) {
        AppDialogs.hideLoading(context);

        if (success) {
          _cashInHandController.clear();
          AppDialogs.showSuccess(
            context: context,
            title: 'New Business Day Started',
            message: 'Day-end completion status has been cleared successfully. You can now download fresh data and perform new transactions.',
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
      Logger().e('Error starting new business day: $e');
    }
  }

  void _showDayEndHelpSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final primary = AppTheme.getPrimaryColor(ctx);
        final actionPrimary = AppTheme.getPrimaryActionColor(ctx);

        return DefaultTabController(
          length: 2,
          child: Container(
            height: MediaQuery.of(ctx).size.height * 0.72,
            decoration: BoxDecoration(
              color: AppTheme.getCardColor(ctx),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppTheme.radiusSheet),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppTheme.getBorderColor(ctx),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 12, 12),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: AppTheme.getTonalIconDecoration(
                            ctx,
                            primary,
                            radius: AppTheme.radiusSm,
                          ),
                          child: Icon(
                            Icons.help_outline_rounded,
                            color: primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Day End Guide',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.getPrimaryTextColor(ctx),
                                ),
                              ),
                              Text(
                                'දින අවසන් උපදෙස්',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.getSecondaryTextColor(ctx),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.close_rounded,
                            color: AppTheme.getSecondaryTextColor(ctx),
                          ),
                          onPressed: () => Navigator.of(ctx).pop(),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      height: 42,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppTheme.getSurfaceColor(ctx),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.getBorderColor(ctx)),
                      ),
                      child: TabBar(
                        indicator: BoxDecoration(
                          color: actionPrimary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        indicatorSize: TabBarIndicatorSize.tab,
                        dividerColor: Colors.transparent,
                        labelColor: Colors.white,
                        unselectedLabelColor: AppTheme.getSecondaryTextColor(
                          ctx,
                        ),
                        labelStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        tabs: const [
                          Tab(text: 'English'),
                          Tab(text: 'සිංහල'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildHelpList(
                          ctx,
                          items: const [
                            (
                              'Count Physical Cash (Blind Close)',
                              'Count your physical cash on hand and enter the total. For security, the system collection total remains hidden until verified.',
                              Icons.lock_outline_rounded,
                            ),
                            (
                              'One-Tap Complete Day End',
                              'Tapping "Complete Day End" automatically verifies your cash count, uploads all pending Sale Orders and Collection Receipts, and clears local data in one step.',
                              Icons.cloud_upload_outlined,
                            ),
                            (
                              'Start New Business Day',
                              'Once Day End is completed, tap "Start New Business Day" to reset statuses and download fresh data for the next day.',
                              Icons.play_circle_outline_rounded,
                            ),
                          ],
                        ),
                        _buildHelpList(
                          ctx,
                          items: const [
                            (
                              'මුදල් ගණන් කිරීම (Blind Close)',
                              'ඔබ අතේ ඇති මුදල් නිවැරදිව ගණන් කර Cash in Hand ලෙස ඇතුළත් කරන්න. POS Blind Close ක්‍රමය යටතේ system මුදල screen එකේ නොපෙන්වයි.',
                              Icons.lock_outline_rounded,
                            ),
                            (
                              'එකම පියවරකින් Day End සම්පූර්ණ කරන්න',
                              '"Complete Day End" button එක click කළ විට මුදල් ප්‍රමාණය පරීක්ෂා කර, Sale Orders සහ Collections සියල්ලම එකවර upload කර local data clear කරයි.',
                              Icons.cloud_upload_outlined,
                            ),
                            (
                              'Start New Business Day',
                              'Day End සම්පූර්ණ වූ පසු, ඊළඟ දවසේ අලුත් data download කිරීමට "Start New Business Day" button එක භාවිතා කරන්න.',
                              Icons.play_circle_outline_rounded,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHelpList(
    BuildContext context, {
    required List<(String, String, IconData)> items,
  }) {
    final primary = AppTheme.getPrimaryColor(context);

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.getSurfaceColor(context),
            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            border: Border.all(color: AppTheme.getBorderColor(context)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: AppTheme.getTonalIconDecoration(
                  context,
                  primary,
                  radius: AppTheme.radiusSm,
                ),
                child: Icon(item.$3, color: primary, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.$1,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.$2,
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.45,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(dayEndProvider);
    final primary = AppTheme.getPrimaryColor(context);

    if (!state.isInitialized) {
      return Scaffold(
        backgroundColor: AppTheme.getBackgroundColor(context),
        appBar: AppBar(
          title: Text(
            'Day End',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppTheme.getPrimaryTextColor(context),
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Divider(
              height: 1,
              thickness: 1,
              color: AppTheme.getBorderColor(context),
            ),
          ),
        ),
        body: Center(
          child: CircularProgressIndicator(color: primary, strokeWidth: 2.5),
        ),
      );
    }

    final todayStatus = state.todayStatus;
    final salesCompleted = todayStatus?.salesCompleted ?? false;
    final collectionsCompleted = todayStatus?.collectionsCompleted ?? false;
    final isFullyCompleted = salesCompleted && collectionsCompleted;
    final totalPending = state.pendingSalesCount + state.pendingReceiptsCount;

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Day End',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            Text(
              isFullyCompleted
                  ? 'Completed for today'
                  : totalPending > 0
                  ? '$totalPending pending record${totalPending == 1 ? '' : 's'} to sync'
                  : 'Ready to close day',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: isFullyCompleted
                    ? AppTheme.getSuccessColor(context)
                    : AppTheme.getSecondaryTextColor(context),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Help / උපදෙස්',
            icon: Icon(
              Icons.help_outline_rounded,
              color: AppTheme.getPrimaryTextColor(context),
            ),
            onPressed: _showDayEndHelpSheet,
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Unified Pending Sync Overview (Orders + Collections)
            _buildSyncSummaryCard(
              state: state,
              salesCompleted: salesCompleted,
              collectionsCompleted: collectionsCompleted,
            ),
            const SizedBox(height: 14),

            // 2. Completed State OR Single-Step Close Card
            if (isFullyCompleted && todayStatus != null)
              _buildCompletedDayCard(todayStatus)
            else
              _buildUnifiedCloseCard(
                state: state,
                salesCompleted: salesCompleted,
                collectionsCompleted: collectionsCompleted,
              ),

            // 3. Live Upload Progress
            if (state.isUploading) ...[
              const SizedBox(height: 14),
              _buildUploadProgressCard(state),
            ],

            // 4. Inline Error Banner
            if (state.error != null) ...[
              const SizedBox(height: 14),
              _buildErrorBanner(state.error!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSyncSummaryCard({
    required DayEndState state,
    required bool salesCompleted,
    required bool collectionsCompleted,
  }) {
    final primary = AppTheme.getPrimaryColor(context);
    final successColor = AppTheme.getSuccessColor(context);
    final warningColor = AppTheme.getWarningColor(context);

    return Container(
      decoration: AppTheme.getCardDecoration(context),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Expanded(
            child: _buildSummaryTile(
              icon: salesCompleted
                  ? Icons.check_circle_rounded
                  : Icons.shopping_bag_outlined,
              iconColor: salesCompleted ? successColor : primary,
              label: 'Sale Orders',
              value: salesCompleted
                  ? 'Synced'
                  : '${state.pendingSalesCount} pending',
              valueColor: salesCompleted
                  ? successColor
                  : state.pendingSalesCount > 0
                  ? warningColor
                  : AppTheme.getSecondaryTextColor(context),
            ),
          ),
          Container(
            width: 1,
            height: 40,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            color: AppTheme.getBorderColor(context),
          ),
          Expanded(
            child: _buildSummaryTile(
              icon: collectionsCompleted
                  ? Icons.check_circle_rounded
                  : Icons.account_balance_wallet_outlined,
              iconColor: collectionsCompleted ? successColor : warningColor,
              label: 'Collections',
              value: collectionsCompleted
                  ? 'Synced'
                  : '${state.pendingReceiptsCount} pending',
              valueColor: collectionsCompleted
                  ? successColor
                  : state.pendingReceiptsCount > 0
                  ? warningColor
                  : AppTheme.getSecondaryTextColor(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryTile({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required Color valueColor,
  }) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: AppTheme.getTonalIconDecoration(
            context,
            iconColor,
            radius: AppTheme.radiusSm,
          ),
          child: Icon(icon, size: 18, color: iconColor),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.getSecondaryTextColor(context),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: valueColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUnifiedCloseCard({
    required DayEndState state,
    required bool salesCompleted,
    required bool collectionsCompleted,
  }) {
    final primary = AppTheme.getPrimaryColor(context);
    final actionPrimary = AppTheme.getPrimaryActionColor(context);
    final warningColor = AppTheme.getWarningColor(context);

    return Container(
      decoration: AppTheme.getCardDecoration(context),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: AppTheme.getTonalIconDecoration(
                  context,
                  collectionsCompleted ? primary : warningColor,
                  radius: AppTheme.radiusSm,
                ),
                child: Icon(
                  collectionsCompleted
                      ? Icons.cloud_upload_outlined
                      : Icons.lock_outline_rounded,
                  color: collectionsCompleted ? primary : warningColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Close Business Day',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      salesCompleted
                          ? 'Orders synced — finish cash verification & collections'
                          : 'Uploads Sale Orders & Collections together',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          if (!collectionsCompleted) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: primary.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                border: Border.all(color: primary.withValues(alpha: 0.2)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline_rounded, size: 17, color: primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'POS Blind Close: Count your physical cash on hand and enter the total below. System totals remain hidden until verified.',
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.4,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            CustomTextfield(
              labelText: 'Physical Cash in Hand (LKR)',
              hintText: 'Enter counted cash amount',
              controller: _cashInHandController,
              focusNode: _cashInHandFocus,
              prefixIcon: Icons.payments_outlined,
              type: const TextInputType.numberWithOptions(decimal: true),
              isEnable: !state.isUploading,
            ),
          ],

          const SizedBox(height: 18),
          CustomButton(
            label: state.isUploading
                ? 'Completing Day End...'
                : 'Complete Day End',
            prefixIcon: Icons.cloud_upload_outlined,
            isLoading: state.isUploading,
            isDisabled: state.isUploading,
            backgroundColor: actionPrimary,
            onPressed: state.isUploading ? null : _handleUnifiedDayEnd,
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedDayCard(dynamic todayStatus) {
    final successColor = AppTheme.getSuccessColor(context);
    final actionPrimary = AppTheme.getPrimaryActionColor(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: successColor.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        border: Border.all(color: successColor.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: AppTheme.getTonalIconDecoration(
                  context,
                  successColor,
                  radius: AppTheme.radiusSm,
                ),
                child: Icon(
                  Icons.verified_rounded,
                  color: successColor,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Day End Completed',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'All orders & collections synced • ${todayStatus.date}',
                      style: TextStyle(
                        fontSize: 12,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CustomButton(
            label: 'Start New Business Day',
            prefixIcon: Icons.refresh_rounded,
            backgroundColor: actionPrimary,
            onPressed: _startNewBusinessDay,
          ),
        ],
      ),
    );
  }

  Widget _buildUploadProgressCard(DayEndState state) {
    final primary = AppTheme.getPrimaryColor(context);
    final pct = ((state.uploadProgress ?? 0) * 100).round().clamp(0, 100);

    return Container(
      decoration: AppTheme.getCardDecoration(context),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  state.uploadStatus ?? 'Uploading data...',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
              ),
              if (state.uploadProgress != null)
                Text(
                  '$pct%',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: primary,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: state.uploadProgress,
              minHeight: 6,
              backgroundColor: AppTheme.getBorderColor(context),
              valueColor: AlwaysStoppedAnimation<Color>(primary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorBanner(String message) {
    final errorColor = AppTheme.getErrorColor(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: errorColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: errorColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline_rounded, color: errorColor, size: 19),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: errorColor,
                fontSize: 12.5,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
