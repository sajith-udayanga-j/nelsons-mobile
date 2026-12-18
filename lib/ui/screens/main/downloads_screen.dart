import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/root.dart';
import 'package:mobile_sales_app/business_logic/models/store.dart';
import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/dashboard_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/downloads_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class DownloadsScreen extends ConsumerStatefulWidget {
  const DownloadsScreen({super.key});

  @override
  ConsumerState<DownloadsScreen> createState() => _DownloadsScreenState();
}

class _DownloadsScreenState extends ConsumerState<DownloadsScreen> {
  int _activeStep = 0;
  bool _stepInitialized = false;

  @override
  void initState() {
    super.initState();
    _loadStores();
    _loadRoots();
    _initializeDayEnd();
  }

  void _initializeDayEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dayEndProvider.notifier).initialize();
    });
  }

  void _loadStores() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(masterDataProvider.notifier).fetchStoresFromUserLogin();
    });
  }

  void _loadRoots() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(masterDataProvider.notifier).loadLocalRoots();
      final localRootsCount = ref.read(masterDataProvider).localRoots.length;
      if (localRootsCount == 0) {
        await ref.read(masterDataProvider.notifier).fetchAndSaveRoots();
      }
    });
  }

  Future<void> _startNewBusinessDay() async {
    final confirm = await AppDialogs.showConfirm(
      context: context,
      title: 'Start New Business Day?',
      message:
          'This will clear today\'s day-end completion status and reset all download statuses. Are you sure?',
      confirmText: 'Start New Day',
      cancelText: 'Cancel',
    );

    if (!mounted || confirm != true) return;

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
          ref.read(masterDataProvider.notifier).resetDownloadStates();
          await ref.read(collectionProvider.notifier).resetDownloadStates();
          await ref.read(itemProvider.notifier).resetDownloadStates();
          ref.read(downloadsProvider.notifier).resetSelections();
          ref.invalidate(dayEndProvider);
          setState(() => _activeStep = 0);

          if (!mounted) return;
          AppDialogs.showSuccess(
            context: context,
            title: 'New Business Day Started',
            message: 'You can now download fresh data for today.',
          );
        } else {
          final error = ref.read(dayEndProvider).error;
          AppDialogs.showError(
            context: context,
            title: 'Failed to Start New Day',
            message: error ?? 'Failed to start new business day.',
          );
        }
      }
    } catch (e) {
      if (mounted) {
        AppDialogs.hideLoading(context);
        AppDialogs.showError(
          context: context,
          title: 'Error',
          message: 'An error occurred: ${e.toString()}',
        );
      }
      Logger().e('Error starting new business day: $e');
    }
  }

  String _getTimeAgo(DateTime dateTime) {
    final difference = DateTime.now().difference(dateTime);
    if (difference.inDays > 0) return '${difference.inDays}d ago';
    if (difference.inHours > 0) return '${difference.inHours}h ago';
    if (difference.inMinutes > 0) return '${difference.inMinutes}m ago';
    return 'Just now';
  }

  Future<void> _downloadCustomers() async {
    final dayEndState = ref.read(dayEndProvider);
    if (dayEndState.todayStatus?.hasAnyCompleted ?? false) {
      AppDialogs.showError(
        context: context,
        title: 'Downloads Disabled',
        message: 'Downloads are disabled because day-end has been completed today.',
      );
      return;
    }

    final selectedRoot = ref.read(downloadsProvider).selectedRoot;
    if (selectedRoot == null) {
      AppDialogs.showError(
        context: context,
        title: 'No Route Selected',
        message: 'Please select a route first.',
      );
      return;
    }

    AppDialogs.showLoading(
      context: context,
      message: 'Downloading customers...',
    );
    try {
      await ref
          .read(masterDataProvider.notifier)
          .fetchCustomers(routeCode: selectedRoot.code);
      if (!mounted) return;
      AppDialogs.hideLoading(context);
      await AppDialogs.showSuccess(
        context: context,
        title: 'Download Complete',
        message: 'Customer data downloaded successfully.',
      );
      if (mounted) {
        setState(() => _activeStep = 1);
      }
    } catch (e) {
      if (mounted) {
        AppDialogs.hideLoading(context);
        AppDialogs.showError(
          context: context,
          title: 'Download Failed',
          message: 'Failed to download customer data: ${e.toString()}',
        );
      }
      Logger().e('Error downloading customers: $e');
    }
  }

  Future<void> _downloadSalesItems() async {
    final dayEndState = ref.read(dayEndProvider);
    if (dayEndState.todayStatus?.hasAnyCompleted ?? false) {
      AppDialogs.showError(
        context: context,
        title: 'Downloads Disabled',
        message: 'Downloads are disabled because day-end has been completed today.',
      );
      return;
    }

    final downloadsState = ref.read(downloadsProvider);
    if (downloadsState.selectedSalesStore == null) {
      AppDialogs.showError(
        context: context,
        title: 'No Store Selected',
        message: 'Please select a store first.',
      );
      return;
    }

    AppDialogs.showLoading(
      context: context,
      message:
          'Downloading items for ${downloadsState.selectedSalesStore!.description}...',
    );

    try {
      await ref.read(itemProvider.notifier).downloadItems(
        storeCode: downloadsState.selectedSalesStore!.code,
        storeDescription: downloadsState.selectedSalesStore!.description,
      );

      if (!mounted) return;
      AppDialogs.hideLoading(context);

      final itemError = ref.read(itemProvider).error;
      if (itemError != null) {
        AppDialogs.showError(
          context: context,
          title: 'Download Failed',
          message: itemError,
        );
        return;
      }

      final itemsCount =
          await ref.read(itemProvider.notifier).getLocalItemsCount();
      if (!mounted) return;

      await AppDialogs.showSuccess(
        context: context,
        title: 'Download Complete',
        message:
            'Successfully downloaded $itemsCount items for ${downloadsState.selectedSalesStore!.description}.',
      );

      if (mounted) {
        setState(() => _activeStep = 2);
      }
    } catch (e) {
      if (mounted) {
        AppDialogs.hideLoading(context);
        AppDialogs.showError(
          context: context,
          title: 'Download Failed',
          message: 'Failed to download items: ${e.toString()}',
        );
      }
    }
  }

  Future<void> _downloadCollectionData() async {
    final dayEndState = ref.read(dayEndProvider);
    if (dayEndState.todayStatus?.hasAnyCompleted ?? false) {
      AppDialogs.showError(
        context: context,
        title: 'Downloads Disabled',
        message: 'Downloads are disabled because day-end has been completed today.',
      );
      return;
    }

    final downloadsState = ref.read(downloadsProvider);
    if (downloadsState.selectedCollectionStore == null) {
      AppDialogs.showError(
        context: context,
        title: 'No Store Selected',
        message: 'Please select a store first.',
      );
      return;
    }

    if (downloadsState.selectedRoot == null) {
      AppDialogs.showError(
        context: context,
        title: 'No Route Selected',
        message: 'Please select a route first.',
      );
      return;
    }

    AppDialogs.showLoading(
      context: context,
      message:
          'Downloading collections for ${downloadsState.selectedCollectionStore!.description}...',
    );

    try {
      await ref.read(collectionProvider.notifier).downloadCollectionData(
        storeCode: downloadsState.selectedCollectionStore!.code,
        storeDescription: downloadsState.selectedCollectionStore!.description,
        rootCode: downloadsState.selectedRoot!.code,
      );

      if (!mounted) return;
      AppDialogs.hideLoading(context);

      final arrearsCount =
          await ref.read(collectionProvider.notifier).getLocalArrearsCount();
      if (!mounted) return;

      AppDialogs.showSuccess(
        context: context,
        title: 'Download Complete',
        message:
            'Successfully downloaded $arrearsCount collection records for ${downloadsState.selectedCollectionStore!.description}.',
        onPressed: () {
          Navigator.of(context).pop();
          if (mounted) {
            ref.invalidate(dashboardSummaryProvider);
            ref.read(dayEndProvider.notifier).initialize();
            context.go(RouteNames.home);
          }
        },
      );
    } catch (e) {
      if (mounted) {
        AppDialogs.hideLoading(context);
        AppDialogs.showError(
          context: context,
          title: 'Download Failed',
          message: 'Failed to download collection data: ${e.toString()}',
        );
      }
    }
  }

  Future<void> _showPickerSheet<T>({
    required String title,
    required List<T> items,
    required T? selected,
    required String Function(T) labelBuilder,
    String Function(T)? subtitleBuilder,
    required ValueChanged<T> onSelected,
  }) async {
    FocusScope.of(context).unfocus();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _TapPickerSheet<T>(
        title: title,
        items: items,
        selected: selected,
        labelBuilder: labelBuilder,
        subtitleBuilder: subtitleBuilder,
        onSelected: onSelected,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final masterDataState = ref.watch(masterDataProvider);
    final itemState = ref.watch(itemProvider);
    final collectionState = ref.watch(collectionProvider);
    final downloadsState = ref.watch(downloadsProvider);
    final dayEndState = ref.watch(dayEndProvider);

    final isAnyDayEndCompleted =
        dayEndState.todayStatus?.hasAnyCompleted ?? false;
    final customersDone = masterDataState.customersDownloaded;
    final itemsDone = itemState.lastDownloadedStore != null;
    final collectionsDone = collectionState.receiptsDownloaded;

    if (!_stepInitialized) {
      _stepInitialized = true;
      if (!customersDone) {
        _activeStep = 0;
      } else if (!itemsDone) {
        _activeStep = 1;
      } else {
        _activeStep = 2;
      }
    }

    final roots =
        masterDataState.localRoots
            .map(
              (r) => Root(
                code: r.code,
                description: r.description ?? '',
              ),
            )
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Downloads')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildStepTabs(
                customersDone: customersDone,
                itemsDone: itemsDone,
                collectionsDone: collectionsDone,
              ),
              const SizedBox(height: 14),

              if (isAnyDayEndCompleted) ...[
                _buildCompactDayEndBanner(),
                const SizedBox(height: 12),
              ],

              if (masterDataState.isLoading) ...[
                const LinearProgressIndicator(),
                const SizedBox(height: 10),
              ],
              if (masterDataState.error != null) ...[
                _buildErrorBanner(masterDataState.error!),
                const SizedBox(height: 12),
              ],

              Expanded(
                child: SingleChildScrollView(
                  child: _buildActiveStepContent(
                    masterDataState: masterDataState,
                    itemState: itemState,
                    collectionState: collectionState,
                    downloadsState: downloadsState,
                    roots: roots,
                    isAnyDayEndCompleted: isAnyDayEndCompleted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepTabs({
    required bool customersDone,
    required bool itemsDone,
    required bool collectionsDone,
  }) {
    final steps = [
      (index: 0, label: 'Customers', done: customersDone, icon: Icons.people),
      (index: 1, label: 'Items', done: itemsDone, icon: Icons.shopping_cart),
      (
        index: 2,
        label: 'Collections',
        done: collectionsDone,
        icon: Icons.receipt_long,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.getBorderColor(context)),
      ),
      child: Row(
        children:
            steps.map((s) {
              final isSelected = _activeStep == s.index;
              final color =
                  s.done
                      ? AppTheme.successGreen
                      : isSelected
                      ? AppTheme.primaryBlue
                      : AppTheme.getSecondaryTextColor(context);

              return Expanded(
                child: InkWell(
                  onTap: () => setState(() => _activeStep = s.index),
                  borderRadius: BorderRadius.circular(10),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 6,
                    ),
                    decoration: BoxDecoration(
                      color:
                          isSelected
                              ? color.withValues(alpha: 0.12)
                              : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          s.done ? Icons.check_circle : s.icon,
                          size: 20,
                          color: color,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${s.index + 1}. ${s.label}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight:
                                isSelected ? FontWeight.bold : FontWeight.w500,
                            color: color,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }

  Widget _buildCompactDayEndBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.warningAmber.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.warningAmber.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(Icons.lock_clock, color: AppTheme.warningAmber, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Day-end completed today. Start a new business day to download.',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
          ),
          TextButton(
            onPressed: _startNewBusinessDay,
            child: const Text('New Day'),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorBanner(String error) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.errorRed.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.errorRed.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: AppTheme.errorRed, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              error,
              style: TextStyle(fontSize: 12.5, color: AppTheme.errorRed),
            ),
          ),
          TextButton(onPressed: _loadStores, child: const Text('Retry')),
        ],
      ),
    );
  }

  Widget _buildActiveStepContent({
    required MasterDataState masterDataState,
    required ItemState itemState,
    required CollectionState collectionState,
    required DownloadsState downloadsState,
    required List<Root> roots,
    required bool isAnyDayEndCompleted,
  }) {
    switch (_activeStep) {
      case 0:
        final done = masterDataState.customersDownloaded;
        final selectedRoot = downloadsState.selectedRoot;
        return _buildStepCard(
          icon: Icons.people,
          accentColor: AppTheme.successGreen,
          title: 'Download Customers',
          subtitle:
              done
                  ? 'Downloaded ${masterDataState.customersDownloadedAt != null ? _getTimeAgo(masterDataState.customersDownloadedAt!) : ''}'
                  : 'Select a route and download customer data first.',
          isCompleted: done,
          body: [
            if (roots.isEmpty && !masterDataState.isLoading)
              OutlinedButton.icon(
                onPressed:
                    () => ref.read(masterDataProvider.notifier).fetchAndSaveRoots(),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry Fetching Routes'),
              )
            else
              _buildPickerTile(
                label: 'Route for Customers',
                valueText:
                    selectedRoot != null
                        ? '${selectedRoot.code} - ${selectedRoot.description}'
                        : null,
                placeholder: 'Tap to select route',
                icon: Icons.route_outlined,
                enabled: !done && !isAnyDayEndCompleted,
                onTap:
                    () => _showPickerSheet<Root>(
                      title: 'Select Route',
                      items: roots,
                      selected: selectedRoot,
                      labelBuilder: (r) => r.description,
                      subtitleBuilder: (r) => 'Route: ${r.code}',
                      onSelected:
                          (r) => ref
                              .read(downloadsProvider.notifier)
                              .selectRoot(r),
                    ),
              ),
          ],
          buttonLabel:
              done
                  ? 'Customers Downloaded'
                  : isAnyDayEndCompleted
                  ? 'Downloads Disabled'
                  : selectedRoot == null
                  ? 'Select Route First'
                  : 'Download Customers',
          onPressed:
              (!done && !isAnyDayEndCompleted && selectedRoot != null)
                  ? _downloadCustomers
                  : null,
        );

      case 1:
        final customersDone = masterDataState.customersDownloaded;
        final itemsDone = itemState.lastDownloadedStore != null;
        final selectedStore = downloadsState.selectedSalesStore;
        return _buildStepCard(
          icon: Icons.shopping_cart,
          accentColor: AppTheme.primaryBlue,
          title: 'Download Sales Items',
          subtitle:
              itemsDone
                  ? 'Downloaded for ${itemState.lastDownloadedStore}'
                  : !customersDone
                  ? 'Complete Step 1 (Customers) first.'
                  : 'Tap below to choose your store and download items.',
          isCompleted: itemsDone,
          body: [
            _buildPickerTile(
              label: 'Store',
              valueText:
                  selectedStore != null
                      ? '${selectedStore.code} - ${selectedStore.description}'
                      : null,
              placeholder: 'Tap to select store',
              icon: Icons.store_outlined,
              enabled: customersDone && !isAnyDayEndCompleted,
              onTap:
                  () => _showPickerSheet<Store>(
                    title: 'Select Store',
                    items: masterDataState.stores,
                    selected: selectedStore,
                    labelBuilder: (s) => s.description,
                    subtitleBuilder: (s) => 'Code: ${s.code}',
                    onSelected:
                        (s) => ref
                            .read(downloadsProvider.notifier)
                            .selectSalesStore(s),
                  ),
            ),
          ],
          buttonLabel:
              itemsDone
                  ? 'Items Downloaded'
                  : isAnyDayEndCompleted
                  ? 'Downloads Disabled'
                  : !customersDone
                  ? 'Download Customers First'
                  : selectedStore == null
                  ? 'Select Store First'
                  : 'Download Sales Items',
          onPressed:
              (customersDone &&
                      !isAnyDayEndCompleted &&
                      !itemsDone &&
                      selectedStore != null)
                  ? _downloadSalesItems
                  : null,
        );

      default:
        final customersDone = masterDataState.customersDownloaded;
        final collectionsDone = collectionState.receiptsDownloaded;
        final selectedStore = downloadsState.selectedCollectionStore;
        final selectedRoot = downloadsState.selectedRoot;
        return _buildStepCard(
          icon: Icons.receipt_long,
          accentColor: AppTheme.accentOrange,
          title: 'Download Collection Data',
          subtitle:
              collectionsDone
                  ? 'Downloaded for ${collectionState.lastDownloadedStore ?? ''}'
                  : !customersDone
                  ? 'Complete Step 1 (Customers) first.'
                  : 'Select store & route (optional for collections).',
          isCompleted: collectionsDone,
          body: [
            _buildPickerTile(
              label: 'Store',
              valueText:
                  selectedStore != null
                      ? '${selectedStore.code} - ${selectedStore.description}'
                      : null,
              placeholder: 'Tap to select store',
              icon: Icons.store_outlined,
              enabled: customersDone && !isAnyDayEndCompleted,
              onTap:
                  () => _showPickerSheet<Store>(
                    title: 'Select Store',
                    items: masterDataState.stores,
                    selected: selectedStore,
                    labelBuilder: (s) => s.description,
                    subtitleBuilder: (s) => 'Code: ${s.code}',
                    onSelected:
                        (s) => ref
                            .read(downloadsProvider.notifier)
                            .selectCollectionStore(s),
                  ),
            ),
            const SizedBox(height: 12),
            if (roots.isEmpty && !masterDataState.isLoading)
              OutlinedButton.icon(
                onPressed:
                    () => ref.read(masterDataProvider.notifier).fetchAndSaveRoots(),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry Fetching Routes'),
              )
            else
              _buildPickerTile(
                label: 'Route',
                valueText:
                    selectedRoot != null
                        ? '${selectedRoot.code} - ${selectedRoot.description}'
                        : null,
                placeholder: 'Tap to select route',
                icon: Icons.route_outlined,
                enabled: customersDone && !isAnyDayEndCompleted,
                onTap:
                    () => _showPickerSheet<Root>(
                      title: 'Select Route',
                      items: roots,
                      selected: selectedRoot,
                      labelBuilder: (r) => r.description,
                      subtitleBuilder: (r) => 'Route: ${r.code}',
                      onSelected:
                          (r) => ref
                              .read(downloadsProvider.notifier)
                              .selectRoot(r),
                    ),
              ),
          ],
          buttonLabel:
              collectionsDone
                  ? 'Collections Downloaded'
                  : isAnyDayEndCompleted
                  ? 'Downloads Disabled'
                  : !customersDone
                  ? 'Download Customers First'
                  : selectedStore == null
                  ? 'Select Store First'
                  : selectedRoot == null
                  ? 'Select Route First'
                  : 'Download Collections',
          onPressed:
              (customersDone &&
                      !isAnyDayEndCompleted &&
                      !collectionsDone &&
                      selectedStore != null &&
                      selectedRoot != null)
                  ? _downloadCollectionData
                  : null,
        );
    }
  }

  Widget _buildStepCard({
    required IconData icon,
    required Color accentColor,
    required String title,
    required String subtitle,
    required bool isCompleted,
    List<Widget> body = const [],
    required String buttonLabel,
    required VoidCallback? onPressed,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color:
              isCompleted
                  ? AppTheme.successGreen.withValues(alpha: 0.4)
                  : AppTheme.getBorderColor(context),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color:
                      (isCompleted ? AppTheme.successGreen : accentColor)
                          .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  isCompleted ? Icons.check_circle : icon,
                  color: isCompleted ? AppTheme.successGreen : accentColor,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (body.isNotEmpty) ...[
            const SizedBox(height: 20),
            ...body,
          ],
          const SizedBox(height: 22),
          ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(isCompleted ? Icons.check : Icons.download),
            label: Text(buttonLabel),
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  isCompleted ? AppTheme.successGreen : AppTheme.primaryBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPickerTile({
    required String label,
    required String? valueText,
    required String placeholder,
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color:
              enabled
                  ? AppTheme.getSurfaceColor(context)
                  : Colors.grey.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                valueText != null
                    ? AppTheme.primaryBlue.withValues(alpha: 0.5)
                    : AppTheme.getBorderColor(context),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color:
                  enabled
                      ? AppTheme.primaryBlue
                      : AppTheme.getSecondaryTextColor(context),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    valueText ?? placeholder,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight:
                          valueText != null ? FontWeight.w600 : FontWeight.normal,
                      color:
                          valueText != null
                              ? AppTheme.getPrimaryTextColor(context)
                              : AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _TapPickerSheet<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final T? selected;
  final String Function(T) labelBuilder;
  final String Function(T)? subtitleBuilder;
  final ValueChanged<T> onSelected;

  const _TapPickerSheet({
    required this.title,
    required this.items,
    required this.selected,
    required this.labelBuilder,
    this.subtitleBuilder,
    required this.onSelected,
  });

  @override
  State<_TapPickerSheet<T>> createState() => _TapPickerSheetState<T>();
}

class _TapPickerSheetState<T> extends State<_TapPickerSheet<T>> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered =
        _query.isEmpty
            ? widget.items
            : widget.items.where((item) {
              final text =
                  '${widget.labelBuilder(item)} ${widget.subtitleBuilder?.call(item) ?? ''}'
                      .toLowerCase();
              return text.contains(_query.toLowerCase());
            }).toList();

    return Container(
      margin: EdgeInsets.only(
        top: 64,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            if (widget.items.length > 8)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: TextField(
                  controller: _searchController,
                  autofocus: false,
                  onChanged: (v) => setState(() => _query = v.trim()),
                  decoration: InputDecoration(
                    hintText: 'Filter ${widget.title.toLowerCase()}...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            const Divider(height: 1),
            Flexible(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 360),
                child:
                    filtered.isEmpty
                        ? const Padding(
                          padding: EdgeInsets.all(24),
                          child: Text('No matching items'),
                        )
                        : Material(
                          type: MaterialType.transparency,
                          child: ListView.separated(
                            shrinkWrap: true,
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) => const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final item = filtered[index];
                              final isSelected = item == widget.selected;
                              return ListTile(
                                title: Text(widget.labelBuilder(item)),
                                subtitle:
                                    widget.subtitleBuilder != null
                                        ? Text(widget.subtitleBuilder!(item))
                                        : null,
                                trailing:
                                    isSelected
                                        ? const Icon(
                                          Icons.check_circle,
                                          color: AppTheme.primaryBlue,
                                        )
                                        : null,
                                onTap: () {
                                  widget.onSelected(item);
                                  Navigator.of(context).pop();
                                },
                              );
                            },
                          ),
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
