import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/root.dart';
import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/downloads_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/ui/widgets/download_tile.dart';
import 'package:mobile_sales_app/ui/widgets/custom_searchable_dropdown.dart';
import 'package:mobile_sales_app/business_logic/models/store.dart';

class DownloadsScreen extends ConsumerStatefulWidget {
  const DownloadsScreen({super.key});

  @override
  ConsumerState<DownloadsScreen> createState() => _DownloadsScreenState();
}

class _DownloadsScreenState extends ConsumerState<DownloadsScreen> {
  @override
  void initState() {
    super.initState();
    _loadStores();
    _loadRoots(); // ADD: Load roots on init
    _initializeDayEnd(); // Initialize day end status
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
      // First, load local roots
      await ref.read(masterDataProvider.notifier).loadLocalRoots();

      // If no local roots found, fetch from API
      final localRootsCount = ref.read(masterDataProvider).localRoots.length;
      if (localRootsCount == 0) {
        await ref.read(masterDataProvider.notifier).fetchAndSaveRoots();
      }
    });
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  Future<void> _downloadCustomers() async {
    // Check if ANY day end is completed
    final dayEndState = ref.read(dayEndProvider);
    if (dayEndState.todayStatus?.hasAnyCompleted ?? false) {
      AppDialogs.showError(
        context: context,
        title: 'Downloads Disabled',
        message:
            'Downloads are disabled because day-end has been completed today.',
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
      if (mounted) {
        AppDialogs.hideLoading(context);
        AppDialogs.showSuccess(
          context: context,
          title: 'Download Complete',
          message: 'Customer data downloaded successfully.',
        );
      }
    } catch (e) {
      if (mounted) {
        AppDialogs.hideLoading(context);
        AppDialogs.showError(
          context: context,
          title: 'Download Failed',
          message: 'Failed to download customer data.',
        );
      }
      Logger().e('Error downloading customers: $e');
    }
  }

  Widget _buildCustomerRouteSelection(
    List<Root> roots,
    Root? selectedRoot,
    bool isDisabled,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: BorderRadius.circular(16),
      ),
      child: CustomSearchableDropdown<Root>(
        labelText: 'Route for Customers',
        prefixIcon: Icons.route,
        items: roots,
        itemToString: (root) => '${root.code} - ${root.description}',
        value: selectedRoot,
        isSearchEnabled: true,
        searchHintText: 'Search routes...',
        onChanged:
            isDisabled
                ? null
                : (root) =>
                    ref.read(downloadsProvider.notifier).selectRoot(root),
      ),
    );
  }

  Future<void> _downloadSalesItems() async {
    // Check if ANY day end is completed
    final dayEndState = ref.read(dayEndProvider);
    if (dayEndState.todayStatus?.hasAnyCompleted ?? false) {
      AppDialogs.showError(
        context: context,
        title: 'Downloads Disabled',
        message:
            'Downloads are disabled because day-end has been completed today.',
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
          'Downloading sales items for ${downloadsState.selectedSalesStore!.description}...',
    );

    try {
      await ref
          .read(itemProvider.notifier)
          .downloadItems(
            storeCode: downloadsState.selectedSalesStore!.code,
            storeDescription: downloadsState.selectedSalesStore!.description,
          );

      if (mounted) {
        AppDialogs.hideLoading(context);

        final itemsCount =
            await ref.read(itemProvider.notifier).getLocalItemsCount();

        if (!mounted) return;
        AppDialogs.showSuccess(
          context: context,
          title: 'Download Complete',
          message:
              'Successfully downloaded $itemsCount items for ${downloadsState.selectedSalesStore!.description}.',
        );

        ref.read(downloadsProvider.notifier).closeSalesStoreSelection();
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
    // Check if ANY day end is completed
    final dayEndState = ref.read(dayEndProvider);
    if (dayEndState.todayStatus?.hasAnyCompleted ?? false) {
      AppDialogs.showError(
        context: context,
        title: 'Downloads Disabled',
        message:
            'Downloads are disabled because day-end has been completed today.',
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
          'Downloading collection data for ${downloadsState.selectedCollectionStore!.description}...',
    );

    try {
      // UPDATE: Pass root code to collection provider
      await ref
          .read(collectionProvider.notifier)
          .downloadCollectionData(
            storeCode: downloadsState.selectedCollectionStore!.code,
            storeDescription:
                downloadsState.selectedCollectionStore!.description,
            rootCode: downloadsState.selectedRoot!.code, // ADD: Pass root code
          );

      if (mounted) {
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
            Navigator.of(context).pop(); // Close dialog first
            // Navigate to home when OK is clicked
            if (mounted) {
              context.go(RouteNames.home);
            }
          },
        );

        ref.read(downloadsProvider.notifier).closeCollectionStoreSelection();
      }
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

  Widget _buildFlowIndicator() {
    final masterDataState = ref.watch(masterDataProvider);
    final itemState = ref.watch(itemProvider);
    final collectionState = ref.watch(collectionProvider);

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryBlue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primaryBlue.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: AppTheme.primaryBlue),
              const SizedBox(width: 8),
              Text(
                'Download Flow',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Sales Downloads:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.getPrimaryTextColor(context),
            ),
          ),
          const SizedBox(height: 8),
          _buildFlowStep(
            stepNumber: '1',
            title: 'Download Customers',
            description: 'Download customer data first',
            isCompleted: masterDataState.customersDownloaded,
            isActive: !masterDataState.customersDownloaded,
          ),
          const SizedBox(height: 8),
          _buildFlowStep(
            stepNumber: '2',
            title: 'Download Sales Items',
            description: 'Then download sales items for your store',
            isCompleted: itemState.lastDownloadedStore != null,
            isActive:
                masterDataState.customersDownloaded &&
                itemState.lastDownloadedStore == null,
            isDisabled: !masterDataState.customersDownloaded,
          ),
          const SizedBox(height: 16),
          Text(
            'Collection Downloads:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.getPrimaryTextColor(context),
            ),
          ),
          const SizedBox(height: 8),
          _buildFlowStep(
            stepNumber: '3',
            title: 'Download Collection Data',
            description: 'Download receipt/collection data (optional)',
            isCompleted: collectionState.receiptsDownloaded,
            isActive:
                masterDataState.customersDownloaded &&
                !collectionState.receiptsDownloaded,
            isDisabled: !masterDataState.customersDownloaded,
          ),
        ],
      ),
    );
  }

  Widget _buildFlowStep({
    required String stepNumber,
    required String title,
    required String description,
    required bool isCompleted,
    required bool isActive,
    bool isDisabled = false,
  }) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color:
                isCompleted
                    ? AppTheme.successGreen
                    : isActive
                    ? AppTheme.primaryBlue
                    : isDisabled
                    ? Colors.grey.withValues(alpha: 0.3)
                    : AppTheme.primaryBlue.withValues(alpha: 0.3),
            shape: BoxShape.circle,
          ),
          child: Center(
            child:
                isCompleted
                    ? Icon(Icons.check, color: Colors.white, size: 16)
                    : Text(
                      stepNumber,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color:
                      isDisabled
                          ? AppTheme.getSecondaryTextColor(context)
                          : AppTheme.getPrimaryTextColor(context),
                ),
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.getSecondaryTextColor(context),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExpandedStoreDownload({
    required List<Store> stores,
    required List<Root> roots, // ADD: Roots parameter
    required String title,
    required IconData icon,
    required Color color,
    required Store? selectedStore,
    required Root? selectedRoot, // ADD: Selected root parameter
    required bool isExpanded,
    required Function(Store?) onStoreChanged,
    required Function(Root?) onRootChanged, // ADD: Root change callback
    required VoidCallback onToggleExpanded,
    required VoidCallback onDownload,
    required bool isDownloaded,
    required bool isDisabled,
    String? lastDownloadedStore,
    bool showRootSelection = false, // ADD: Flag to show/hide root selection
    bool isDayEndCompleted = false, // ADD: Day end completion flag
  }) {
    // Add this check before the existing Container
    if (showRootSelection &&
        roots.isEmpty &&
        !ref.watch(masterDataProvider).isLoading) {
      return Container(
        decoration: BoxDecoration(
          color: AppTheme.getCardColor(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.errorRed.withValues(alpha: 0.3)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(Icons.error_outline, color: AppTheme.errorRed, size: 48),
              const SizedBox(height: 12),
              Text(
                'No Routes Available',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.errorRed,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Routes are required for collection downloads. Please try again.',
                style: TextStyle(
                  color: AppTheme.getSecondaryTextColor(context),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed:
                    () =>
                        ref
                            .read(masterDataProvider.notifier)
                            .fetchAndSaveRoots(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.white,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.refresh),
                    const SizedBox(width: 8),
                    Text('Retry Fetching Routes'),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          InkWell(
            onTap:
                onToggleExpanded, // Always allow expansion, disable only download functionality
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color:
                          isDisabled
                              ? Colors.grey.withValues(alpha: 0.1)
                              : isDownloaded
                              ? AppTheme.successGreen.withValues(alpha: 0.1)
                              : color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      isDownloaded ? Icons.check : icon,
                      color:
                          isDisabled
                              ? Colors.grey
                              : isDownloaded
                              ? AppTheme.successGreen
                              : color,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color:
                                isDisabled
                                    ? AppTheme.getSecondaryTextColor(context)
                                    : AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isDownloaded && lastDownloadedStore != null
                              ? 'Downloaded: $lastDownloadedStore'
                              : isDisabled
                              ? isDayEndCompleted
                                  ? 'Disabled - Day end completed'
                                  : 'Download customers first'
                              : '${stores.length} store(s) available',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    isDisabled
                        ? Icons.lock
                        : isExpanded
                        ? Icons.expand_less
                        : Icons.expand_more,
                    color:
                        isDisabled
                            ? Colors.grey
                            : AppTheme.getSecondaryTextColor(context),
                  ),
                ],
              ),
            ),
          ),

          // Expanded Content
          if (isExpanded && stores.isNotEmpty && !isDisabled) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Store',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Store Selection Dropdown
                  CustomSearchableDropdown<Store>(
                    labelText: 'Store',
                    items: stores,
                    itemToString:
                        (store) => "${store.code} - ${store.description}",
                    value: selectedStore,
                    isSearchEnabled: true,
                    searchHintText: 'Search stores...',
                    onChanged: onStoreChanged,
                  ),

                  // ROOT SELECTION (only for collection downloads)
                  if (showRootSelection) ...[
                    const SizedBox(height: 20),
                    Text(
                      'Select Route',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Root Selection Dropdown
                    CustomSearchableDropdown<Root>(
                      labelText: 'Route',
                      items: roots,
                      itemToString:
                          (root) => "${root.code} - ${root.description}",
                      value: selectedRoot,
                      isSearchEnabled: true,
                      searchHintText: 'Search routes...',
                      onChanged: onRootChanged,
                    ),
                  ],

                  const SizedBox(height: 20),

                  // Download Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed:
                          (selectedStore != null &&
                                  (!showRootSelection ||
                                      selectedRoot != null) &&
                                  !isDownloaded &&
                                  !isDayEndCompleted) // Add day-end check for button only
                              ? onDownload
                              : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryBlue,
                        foregroundColor: AppTheme.cardWhite,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(isDownloaded ? Icons.check : Icons.download),
                          const SizedBox(width: 8),
                          Text(
                            _getDownloadButtonText(
                              selectedStore,
                              selectedRoot,
                              showRootSelection,
                              isDownloaded,
                              isDayEndCompleted,
                            ),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ADD: Helper method for download button text
  String _getDownloadButtonText(
    Store? selectedStore,
    Root? selectedRoot,
    bool showRootSelection,
    bool isDownloaded,
    bool isDayEndCompleted,
  ) {
    if (isDownloaded) return 'Already Downloaded';
    if (isDayEndCompleted) return 'Downloads Disabled';
    if (selectedStore == null) return 'Select Store First';
    if (showRootSelection && selectedRoot == null) return 'Select Route First';
    return 'Download Data';
  }

  Widget _buildDayEndCompletionCard() {
    final dayEndState = ref.watch(dayEndProvider);
    final todayStatus = dayEndState.todayStatus;

    if (todayStatus == null || !todayStatus.hasAnyCompleted) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.warningAmber.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.warningAmber.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.block, color: AppTheme.warningAmber),
              const SizedBox(width: 8),
              Text(
                'Day End Completed',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.warningAmber,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            todayStatus.isFullyCompleted
                ? 'Both sales and collections day-end have been completed today. Downloads are disabled to prevent data conflicts.'
                : todayStatus.salesCompleted
                ? 'Sales day-end has been completed today. Downloads are disabled to prevent data conflicts.'
                : 'Collections day-end has been completed today. Downloads are disabled to prevent data conflicts.',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ),
          const SizedBox(height: 16),
          // Show completion status
          if (todayStatus.salesCompleted) ...[
            Row(
              children: [
                Icon(
                  Icons.check_circle,
                  size: 16,
                  color: AppTheme.successGreen,
                ),
                const SizedBox(width: 8),
                Text(
                  'Sales completed at ${todayStatus.salesCompletionTime ?? 'Unknown time'}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.successGreen,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
          if (todayStatus.collectionsCompleted) ...[
            Row(
              children: [
                Icon(
                  Icons.check_circle,
                  size: 16,
                  color: AppTheme.successGreen,
                ),
                const SizedBox(width: 8),
                Text(
                  'Collections completed at ${todayStatus.collectionsCompletionTime ?? 'Unknown time'}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.successGreen,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.info_outline, size: 16, color: AppTheme.warningAmber),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'All downloads are temporarily disabled',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.warningAmber,
                  ),
                ),
              ),
            ],
          ),
          // const SizedBox(height: 20),
          // Center(
          //   child: ElevatedButton.icon(
          //     onPressed: _startNewBusinessDay,
          //     icon: Icon(Icons.refresh, color: Colors.white),
          //     label: Text(
          //       'Start New Business Day',
          //       style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          //     ),
          //     style: ElevatedButton.styleFrom(
          //       backgroundColor: AppTheme.primaryBlue,
          //       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(12),
          //       ),
          //       elevation: 2,
          //     ),
          //   ),
          // ),
        ],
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

    // Check if ANY day end is completed (not just both)
    final isAnyDayEndCompleted =
        dayEndState.todayStatus?.hasAnyCompleted ?? false;

    return Scaffold(
      appBar: AppBar(title: const Text('Downloads')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Day End Completion Warning (when ANY is completed)
              if (isAnyDayEndCompleted) _buildDayEndCompletionCard(),

              // Only show flow indicator and download status if NO day-end is completed
              if (!isAnyDayEndCompleted) ...[
                // Flow Indicator
                _buildFlowIndicator(),

                // Download Status Info
                if (masterDataState.customersDownloaded ||
                    itemState.lastDownloadedStore != null ||
                    collectionState.receiptsDownloaded) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.successGreen.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.successGreen),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.download_done,
                              color: AppTheme.successGreen,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Download Status',
                              style: TextStyle(
                                color: AppTheme.successGreen,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (masterDataState.customersDownloaded) ...[
                          Text(
                            '✓ Customers downloaded ${masterDataState.customersDownloadedAt != null ? _getTimeAgo(masterDataState.customersDownloadedAt!) : ''}',
                            style: TextStyle(color: AppTheme.successGreen),
                          ),
                        ],
                        if (itemState.lastDownloadedStore != null) ...[
                          Text(
                            '✓ Sales items: ${itemState.lastDownloadedStore}',
                            style: TextStyle(color: AppTheme.successGreen),
                          ),
                        ],
                        if (collectionState.receiptsDownloaded) ...[
                          Text(
                            '✓ Collection data: ${collectionState.lastDownloadedStore ?? 'Downloaded'}',
                            style: TextStyle(color: AppTheme.successGreen),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ],

              // Store Loading Status
              if (masterDataState.isLoading) ...[
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                const Text('Loading stores...'),
                const SizedBox(height: 32),
              ],

              // Error Message
              if (masterDataState.error != null) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.errorRed.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppTheme.errorRed),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.error, color: AppTheme.errorRed),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          masterDataState.error!,
                          style: TextStyle(color: AppTheme.errorRed),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _loadStores,
                  child: const Text('Retry'),
                ),
                const SizedBox(height: 32),
              ],

              // Step 1: Download Customers
              _buildCustomerRouteSelection(
                masterDataState.localRoots
                    .map(
                      (rootData) => Root(
                        code: rootData.code,
                        description: rootData.description ?? '',
                      ),
                    )
                    .toList(),
                downloadsState.selectedRoot,
                masterDataState.customersDownloaded || isAnyDayEndCompleted,
              ),
              DownloadTile(
                icon: Icons.people,
                color: AppTheme.successGreen,
                title: 'Step 1: Download Customers',
                subtitle:
                    masterDataState.customersDownloaded
                        ? 'Completed ${masterDataState.customersDownloadedAt != null ? _getTimeAgo(masterDataState.customersDownloadedAt!) : ''}'
                        : isAnyDayEndCompleted
                        ? 'Disabled - Day end completed'
                        : 'Required first step for sales downloads',
                onTap:
                    (masterDataState.customersDownloaded ||
                            isAnyDayEndCompleted ||
                            downloadsState.selectedRoot == null)
                        ? null
                        : _downloadCustomers,
                isCompleted: masterDataState.customersDownloaded,
                isDisabled:
                    masterDataState.customersDownloaded || isAnyDayEndCompleted,
              ),

              const SizedBox(height: 24),

              // Step 2: Sales Items Download
              _buildExpandedStoreDownload(
                stores: masterDataState.stores,
                roots:
                    masterDataState.localRoots
                        .map(
                          (rootData) => Root(
                            code: rootData.code,
                            description: rootData.description ?? '',
                          ),
                        )
                        .toList(),
                title: 'Step 2: Sales Items Download',
                icon: Icons.shopping_cart,
                color: AppTheme.primaryBlue,
                selectedStore: downloadsState.selectedSalesStore,
                selectedRoot: null,
                isExpanded: downloadsState.isSalesStoreSelectionExpanded,
                onStoreChanged:
                    (store) => ref
                        .read(downloadsProvider.notifier)
                        .selectSalesStore(store),
                onRootChanged: (root) => {},
                onToggleExpanded:
                    () =>
                        ref
                            .read(downloadsProvider.notifier)
                            .toggleSalesStoreExpansion(),
                onDownload: _downloadSalesItems,
                isDownloaded: itemState.lastDownloadedStore != null,
                isDisabled:
                    !masterDataState
                        .customersDownloaded, // Remove day-end check for expansion
                lastDownloadedStore: itemState.lastDownloadedStore,
                showRootSelection: false,
                isDayEndCompleted: isAnyDayEndCompleted,
              ),

              const SizedBox(height: 24),

              // Step 3: Collection Data Download
              _buildExpandedStoreDownload(
                stores: masterDataState.stores,
                roots:
                    masterDataState.localRoots
                        .map(
                          (rootData) => Root(
                            code: rootData.code,
                            description: rootData.description ?? '',
                          ),
                        )
                        .toList(),
                title: 'Step 3: Collection Data Download',
                icon: Icons.receipt_long,
                color: AppTheme.errorRed,
                selectedStore: downloadsState.selectedCollectionStore,
                selectedRoot: downloadsState.selectedRoot,
                isExpanded: downloadsState.isCollectionStoreSelectionExpanded,
                onStoreChanged:
                    (store) => ref
                        .read(downloadsProvider.notifier)
                        .selectCollectionStore(store),
                onRootChanged:
                    (root) =>
                        ref.read(downloadsProvider.notifier).selectRoot(root),
                onToggleExpanded:
                    () =>
                        ref
                            .read(downloadsProvider.notifier)
                            .toggleCollectionStoreExpansion(),
                onDownload: _downloadCollectionData,
                isDownloaded: collectionState.receiptsDownloaded,
                isDisabled:
                    !masterDataState
                        .customersDownloaded, // Remove day-end check for expansion
                lastDownloadedStore: collectionState.lastDownloadedStore,
                showRootSelection: true,
                isDayEndCompleted: isAnyDayEndCompleted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
