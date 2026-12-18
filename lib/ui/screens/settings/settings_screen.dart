import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
// import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/business_logic/models/printer_config.dart';
import 'package:mobile_sales_app/business_logic/providers/quick_auth_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/auth_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/bank_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/clear_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/downloads_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/printer_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/sales_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/theme_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/user_data_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/ui/widgets/bluetooth_printer_setup_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final bool _isClearing = false;
  late final Future<PackageInfo> _packageInfoFuture = PackageInfo.fromPlatform();

  Future<void> _showSetPinDialog() async {
    final pinController = TextEditingController();
    final confirmController = TextEditingController();
    String? errorText;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Set 6-Digit PIN'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: pinController,
                    autofocus: true,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6),
                    ],
                    decoration: InputDecoration(
                      labelText: 'Enter 6-digit PIN',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (_) {
                      if (errorText != null) {
                        setDialogState(() => errorText = null);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: confirmController,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6),
                    ],
                    decoration: InputDecoration(
                      labelText: 'Confirm 6-digit PIN',
                      errorText: errorText,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (_) {
                      if (errorText != null) {
                        setDialogState(() => errorText = null);
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final pin = pinController.text.trim();
                    final confirm = confirmController.text.trim();
                    if (!RegExp(r'^\d{6}$').hasMatch(pin)) {
                      setDialogState(
                        () => errorText = 'PIN must be exactly 6 digits.',
                      );
                      return;
                    }
                    if (pin != confirm) {
                      setDialogState(() => errorText = 'PINs do not match.');
                      return;
                    }
                    final err = await ref
                        .read(quickAuthProvider.notifier)
                        .setPin(pin);
                    if (err != null) {
                      setDialogState(() => errorText = err);
                      return;
                    }
                    if (dialogContext.mounted) {
                      Navigator.of(dialogContext).pop();
                    }
                    if (mounted) {
                      AppDialogs.showSuccess(
                        context: this.context,
                        title: 'PIN Enabled',
                        message: 'You can now unlock with your 6-digit PIN.',
                      );
                    }
                  },
                  child: const Text('Save PIN'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _handleSetupPrinter() async {
    await BluetoothPrinterSetupSheet.show(context);
    if (mounted) {
      await ref.read(printerProvider.notifier).refreshConnectionStatus();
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
    final printerState = ref.watch(printerProvider);
    final quickAuthState = ref.watch(quickAuthProvider);
    final config = printerState.config;
    final themeMode = ref.watch(themeProvider);
    final printerSubtitle =
        printerState.hasSavedPrinter
            ? '${config.displayName} • ${config.paperSize.label} • ${config.printMode.label}'
            : 'Scan, connect & test print via Bluetooth';
    final printerStatusLabel =
        printerState.hasSavedPrinter
            ? (printerState.isConnected ? 'Connected' : 'Saved')
            : null;

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionHeader(context, 'SECURITY & QUICK LOGIN'),
                  const SizedBox(height: 8),
                  Container(
                    decoration: AppTheme.getBusinessCardDecoration(context),
                    child: Column(
                      children: [
                        SwitchListTile(
                          secondary: Icon(
                            Icons.fingerprint_rounded,
                            color: quickAuthState.isBiometricEnabled
                                ? AppTheme.successGreen
                                : AppTheme.primaryBlue,
                          ),
                          title: const Text(
                            'Biometric Login',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            quickAuthState.isBiometricSupported
                                ? 'Unlock with fingerprint on login screen'
                                : 'Not available on this device',
                            style: const TextStyle(fontSize: 12),
                          ),
                          value: quickAuthState.isBiometricEnabled,
                          onChanged: quickAuthState.isBiometricSupported
                              ? (val) async {
                                  final err = await ref
                                      .read(quickAuthProvider.notifier)
                                      .setBiometricEnabled(val);
                                  if (err != null && mounted) {
                                    AppDialogs.showError(
                                      context: this.context,
                                      title: 'Biometric Setup',
                                      message: err,
                                    );
                                  }
                                }
                              : null,
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: Icon(
                            Icons.pin_outlined,
                            color: quickAuthState.isPinEnabled
                                ? AppTheme.successGreen
                                : AppTheme.primaryBlue,
                          ),
                          title: const Text(
                            '6-Digit PIN Login',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            quickAuthState.isPinEnabled
                                ? 'PIN is active · Tap to change'
                                : 'Set a 6-digit PIN for quick unlock',
                            style: const TextStyle(fontSize: 12),
                          ),
                          trailing: quickAuthState.isPinEnabled
                              ? TextButton(
                                  onPressed: () => ref
                                      .read(quickAuthProvider.notifier)
                                      .disablePin(),
                                  child: Text(
                                    'Disable',
                                    style: TextStyle(color: AppTheme.errorRed),
                                  ),
                                )
                              : const Icon(Icons.chevron_right_rounded),
                          onTap: _showSetPinDialog,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  _sectionHeader(context, 'PRINTER & RECEIPTS'),
                  const SizedBox(height: 8),

                  // Setup Printer
                  _SettingsCard(
                    icon: Icons.print_outlined,
                    iconColor:
                        printerState.hasSavedPrinter
                            ? AppTheme.successGreen
                            : AppTheme.primaryBlue,
                    title: 'Setup Printer',
                    subtitle: printerSubtitle,
                    badgeText: printerStatusLabel,
                    badgeColor:
                        printerState.isConnected
                            ? AppTheme.successGreen
                            : AppTheme.primaryBlue,
                    onTap: _handleSetupPrinter,
                    showArrow: true,
                  ),
                  const SizedBox(height: 10),

                  // Print Mode & Immediate Print Preferences Card
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: AppTheme.getBusinessCardDecoration(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Receipt Print Mode',
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children:
                              PrintMode.values.map((mode) {
                                final selected = config.printMode == mode;
                                return Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      right:
                                          mode == PrintMode.escPosText ? 8 : 0,
                                    ),
                                    child: ChoiceChip(
                                      label: Center(
                                        child: Text(
                                          mode.label,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12.5,
                                            color:
                                                selected
                                                    ? Colors.white
                                                    : AppTheme.getPrimaryTextColor(
                                                      context,
                                                    ),
                                          ),
                                        ),
                                      ),
                                      selected: selected,
                                      selectedColor: AppTheme.primaryBlue,
                                      onSelected:
                                          (_) => ref
                                              .read(printerProvider.notifier)
                                              .updatePrintMode(mode),
                                    ),
                                  ),
                                );
                              }).toList(),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          config.printMode.description,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                        const Divider(height: 18),
                        Material(
                          type: MaterialType.transparency,
                          child: SwitchListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              'Immediate Print (Skip Preview)',
                              style: context.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                            subtitle: Text(
                              config.immediatePrint
                                  ? 'Prints immediately without showing preview dialog'
                                  : 'Shows receipt preview dialog with Print button',
                              style: context.textTheme.bodySmall?.copyWith(
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                            value: config.immediatePrint,
                            onChanged:
                                (val) => ref
                                    .read(printerProvider.notifier)
                                    .updateImmediatePrint(val),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Print History
                  _SettingsCard(
                    icon: Icons.history,
                    iconColor: AppTheme.primaryBlue,
                    title: 'Print History',
                    subtitle:
                        'View & reprint Sales Orders and Collection Receipts',
                    onTap: () => context.push(RouteNames.printHistory),
                    showArrow: true,
                  ),

                  const SizedBox(height: 20),
                  _sectionHeader(context, 'GENERAL'),
                  const SizedBox(height: 8),

                  // Appearance (Theme Switcher)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: AppTheme.getBusinessCardDecoration(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.palette_outlined,
                              size: 18,
                              color: AppTheme.primaryBlue,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Appearance',
                              style: context.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: SegmentedButton<ThemeMode>(
                            showSelectedIcon: false,
                            segments: const [
                              ButtonSegment(
                                value: ThemeMode.light,
                                icon: Icon(Icons.light_mode_outlined, size: 16),
                                label: Text('Light'),
                              ),
                              ButtonSegment(
                                value: ThemeMode.dark,
                                icon: Icon(Icons.dark_mode_outlined, size: 16),
                                label: Text('Dark'),
                              ),
                              ButtonSegment(
                                value: ThemeMode.system,
                                icon: Icon(Icons.settings_suggest_outlined, size: 16),
                                label: Text('System'),
                              ),
                            ],
                            selected: {themeMode},
                            onSelectionChanged: (selected) {
                              ref
                                  .read(themeProvider.notifier)
                                  .setTheme(selected.first);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // App Tour / Onboarding Replay
                  _SettingsCard(
                    icon: Icons.auto_awesome_outlined,
                    iconColor: AppTheme.primaryBlue,
                    title: 'App Tour / Onboarding',
                    subtitle: 'View the interactive feature walkthrough',
                    onTap:
                        () => context.push('${RouteNames.onboarding}?replay=true'),
                    showArrow: true,
                  ),
                  const SizedBox(height: 10),

                  // Help & Support
                  _SettingsCard(
                    icon: Icons.support_agent_outlined,
                    iconColor: AppTheme.primaryBlue,
                    title: 'Help & Support',
                    subtitle: 'Support phone, email & operating hours',
                    onTap: () => context.push(RouteNames.help),
                    showArrow: true,
                  ),

                  const SizedBox(height: 20),
                  _sectionHeader(context, 'DATA MANAGEMENT'),
                  const SizedBox(height: 8),

                  // Clear Data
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

                  const SizedBox(height: 20),
                  FutureBuilder<PackageInfo>(
                    future: _packageInfoFuture,
                    builder: (context, snapshot) {
                      final info = snapshot.data;
                      final versionText =
                          info == null
                              ? 'Nelsons Mobile Sales'
                              : 'Nelsons Mobile Sales • v${info.version} (Build ${info.buildNumber})';
                      return Center(
                        child: Text(
                          versionText,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: AppTheme.getTertiaryTextColor(context),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.7,
          color: AppTheme.getTertiaryTextColor(context),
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
  final String? badgeText;
  final Color? badgeColor;

  const _SettingsCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.showArrow = true,
    this.isDestructive = false,
    this.isLoading = false,
    this.badgeText,
    this.badgeColor,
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
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Row(
              children: [
                // Icon Container
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: iconColor.withValues(alpha: 0.2),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),

                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              style: context.textTheme.titleSmall?.copyWith(
                                color: isDestructive
                                    ? AppTheme.errorRed
                                    : AppTheme.getPrimaryTextColor(context),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (badgeText != null) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: AppTheme.statusBadgeDecoration(
                                badgeColor ?? iconColor,
                              ),
                              child: Text(
                                badgeText!,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: badgeColor ?? iconColor,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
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