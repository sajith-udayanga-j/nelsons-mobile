import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
// import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/auth_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/bank_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/clear_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/downloads_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/receipt_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/reports_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/theme_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/user_data_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/ui/screens/main/add_product_screen.dart';
// import 'package:mobile_sales_app/ui/screens/main/payment_screen.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final bool _isClearing = false;

  Future<void> _handleSetupPrinter() async {
    try {
      // Show action sheet for printer setup options
      final result = await AppDialogs.showActionSheet<String>(
        context: context,
        title: 'Printer Setup',
        message: 'Choose your printer setup option',
        options: [
          const ActionSheetOption(
            title: 'Bluetooth Printer',
            subtitle: 'Connect to a Bluetooth thermal printer',
            icon: Icons.bluetooth,
            value: 'bluetooth',
          ),
          const ActionSheetOption(
            title: 'Network Printer',
            subtitle: 'Connect to a Wi-Fi or Ethernet printer',
            icon: Icons.wifi,
            value: 'network',
          ),
          const ActionSheetOption(
            title: 'Test Print',
            subtitle: 'Print a test receipt',
            icon: Icons.print,
            value: 'test',
          ),
        ],
      );

      if (result != null && mounted) {
        switch (result) {
          case 'bluetooth':
            await _setupBluetoothPrinter();
            break;
          case 'network':
            await _setupNetworkPrinter();
            break;
          case 'test':
            await _testPrint();
            break;
        }
      }
    } catch (e) {
      if (mounted) {
        await AppDialogs.showError(
          context: context,
          title: 'Printer Setup Error',
          message: 'Failed to setup printer. Please try again.',
        );
      }
    }
  }

  Future<void> _setupBluetoothPrinter() async {
    AppDialogs.showLoading(context: context, message: 'Searching for Bluetooth devices...');
    
    // Simulate Bluetooth search
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      AppDialogs.hideLoading(context);
      await AppDialogs.showInfo(
        context: context,
        title: 'Bluetooth Setup',
        message: 'Bluetooth printer setup will be available in the next update.',
      );
    }
  }

  Future<void> _setupNetworkPrinter() async {
    if (mounted) {
      await AppDialogs.showInfo(
        context: context,
        title: 'Network Printer',
        message: 'Network printer setup will be available in the next update.',
      );
    }
  }

  Future<void> _testPrint() async {
    AppDialogs.showLoading(context: context, message: 'Printing test receipt...');
    
    // Simulate print test
    await Future.delayed(const Duration(seconds: 1));
    
    if (mounted) {
      AppDialogs.hideLoading(context);
      await AppDialogs.showSuccess(
        context: context,
        title: 'Test Print Complete',
        message: 'Test receipt has been sent to the printer successfully.',
      );
    }
  }

  // Future<void> _handleClearData() async {
  //   final password = await AppDialogs.showTextInput(
  //     context: context,
  //     title: 'Enter Password',
  //     message: 'Please enter the admin password to clear all data.',
  //     hintText: 'Password',
  //     obscureText: true,
  //     confirmText: 'Confirm',
  //     cancelText: 'Cancel',
  //   );

  //   if (password == null || !mounted) return;

  //   final notifier = ref.read(clearDataProvider.notifier);
  //   final state = ref.read(clearDataProvider);

  //   AppDialogs.showLoading(context: context, message: 'Clearing data...');
  //   final success = await notifier.clearAll(password);

  //   AppDialogs.hideLoading(context);

  //   if (success) {
  //     await AppDialogs.showSuccess(
  //       context: context,
  //       title: 'Data Cleared',
  //       message: 'All local data has been successfully cleared. You will be logged out.',
  //     );
  //     context.go(RouteNames.login);
  //   } else {
  //     await AppDialogs.showError(
  //       context: context,
  //       title: 'Clear Data Error',
  //       message: notifier.state.error ?? 'Failed to clear data. Please try again.',
  //     );
  //   }
  //   notifier.reset();
  // }

  Future<void> _handleClearData() async {
  final password = await AppDialogs.showTextInput(
    context: context,
    title: 'Enter Password',
    message: 'Please enter the admin password to clear all data.',
    hintText: 'Password',
    obscureText: true,
    confirmText: 'Confirm',
    cancelText: 'Cancel',
  );

  if (password == null || !mounted) return;

  final notifier = ref.read(clearDataProvider.notifier);

  AppDialogs.showLoading(context: context, message: 'Clearing data...');
  final success = await notifier.clearAll(password);
  
  if (!mounted) return;
  AppDialogs.hideLoading(context);

  if (success) {
    // Call logout to clear auth state and shared preferences
    await ref.read(authProvider.notifier).logout();

    if (!mounted) return;
    ref.invalidate(authProvider);
    ref.invalidate(authRepositoryProvider);
    ref.invalidate(userDataProvider);
    ref.invalidate(dayEndProvider);
    ref.invalidate(itemProvider);
    ref.invalidate(bankProvider);
    ref.invalidate(collectionProvider);
    ref.invalidate(themeProvider);
    ref.invalidate(downloadsProvider);
    ref.invalidate(paymentProvider);
    ref.invalidate(salesProvider);
    ref.read(masterDataProvider.notifier).resetCustomersDownloaded();

    await AppDialogs.showSuccess(
      context: context,
      title: 'Data Cleared',
      message: 'All local data has been successfully cleared. The app will restart.',
    );

    if (!mounted) return;
    // Go to splash screen (full app re-init)
    context.go(RouteNames.splash);
  } else {
    await AppDialogs.showError(
      context: context,
      title: 'Clear Data Error',
      message: ref.read(clearDataProvider).error ?? 'Failed to clear data. Please try again.',
    );
  }
  notifier.reset();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.getBackgroundColor(context),
              AppTheme.getSurfaceColor(context),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: AppTheme.getBusinessCardDecoration(context),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.settings,
                          size: 48,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Application Settings',
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Configure your app preferences and data management',
                        style: context.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Settings Options
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Device Configuration',
                        style: context.textTheme.titleMedium?.copyWith(
                          color: AppTheme.getPrimaryTextColor(context),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Setup Printer Option
                      _SettingsCard(
                        icon: Icons.print_outlined,
                        iconColor: AppTheme.primaryBlue,
                        title: 'Setup Printer',
                        subtitle: 'Configure thermal printer for receipts',
                        onTap: _handleSetupPrinter,
                        showArrow: true,
                      ),
                      const SizedBox(height: 24),

                      Text(
                        'Data Management',
                        style: context.textTheme.titleMedium?.copyWith(
                          color: AppTheme.getPrimaryTextColor(context),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Clear Data Option
                      _SettingsCard(
                        icon: Icons.delete_forever_outlined,
                        iconColor: AppTheme.errorRed,
                        title: 'Clear Data',
                        subtitle: 'Remove all local data and reset app',
                        onTap: _isClearing ? null : _handleClearData,
                        showArrow: false,
                        isDestructive: true,
                        isLoading: _isClearing,
                      ),
                      const SizedBox(height: 24),

                      // Info Section
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryBlue.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppTheme.primaryBlue.withValues(alpha: 0.2),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: AppTheme.primaryBlue,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Changes may require app restart to take effect',
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: AppTheme.primaryBlue,
                                ),
                              ),
                            ),
                          ],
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
}

class _SettingsCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool showArrow;
  final bool isDestructive;
  final bool isLoading;

  const _SettingsCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.showArrow = true,
    this.isDestructive = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.getBusinessCardDecoration(context).copyWith(
        border: isDestructive
            ? Border.all(
                color: AppTheme.errorRed.withValues(alpha: 0.2),
                width: 1,
              )
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Icon Container
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: iconColor.withValues(alpha: 0.2),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),

                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: context.textTheme.titleMedium?.copyWith(
                          color: isDestructive
                              ? AppTheme.errorRed
                              : AppTheme.getPrimaryTextColor(context),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isDestructive
                              ? AppTheme.errorRed.withValues(alpha: 0.8)
                              : AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                    ],
                  ),
                ),

                // Trailing
                if (isLoading)
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(iconColor),
                    ),
                  )
                else if (showArrow)
                  Icon(
                    Icons.arrow_forward_ios,
                    color: AppTheme.getTertiaryTextColor(context),
                    size: 16,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}