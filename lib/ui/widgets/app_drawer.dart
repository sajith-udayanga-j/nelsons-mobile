import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/providers/auth_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/theme_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/user_data_provider.dart'; // Add this import
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class AppDrawer extends ConsumerWidget {
  final String currentRoute;

  const AppDrawer({
    super.key,
    required this.currentRoute,
    // Remove these parameters since we'll get data from provider
    // this.userName = 'John Doe',
    // this.userRole = 'Sales Manager',
    // this.userAvatarUrl,
  });

  // Add this static set for shell routes
  static const Set<String> shellRoutes = {
    RouteNames.home,
    RouteNames.customer,
    RouteNames.receipt,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final themeNotifier = ref.read(themeProvider.notifier);
    final userDataAsync = ref.watch(userDataProvider); // Add this line

    return Drawer(
      backgroundColor: AppTheme.getCardColor(context),
      child: Column(
        children: [
          // Header
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppTheme.primaryBlue, AppTheme.primaryBlueLight],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 30,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    // const SizedBox(height: 2),
                    // Replace hardcoded username with real data
                    userDataAsync.when(
                      data:
                          (userData) => Text(
                            userData?.userName ?? 'Unknown User',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      loading:
                          () => const Text(
                            'Loading...',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      error:
                          (_, __) => const Text(
                            'Error Loading User',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                    ),
                    const SizedBox(height: 4),
                    // Fixed role since no user roles in your app
                    const Text(
                      'Sales Representative',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Menu Items (rest of your existing code...)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _buildDrawerItem(
                  context: context,
                  icon: Icons.dashboard,
                  title: 'Dashboard',
                  route: RouteNames.home,
                  isSelected: currentRoute == RouteNames.home,
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.people,
                  title: 'Customers',
                  route: RouteNames.customer,
                  isSelected: currentRoute == RouteNames.customer,
                ),
                // _buildDrawerItem(
                //   context: context,
                //   icon: Icons.download,
                //   title: 'Downloads',
                //   route: RouteNames.downloads,
                //   isSelected: currentRoute == RouteNames.downloads,
                // ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.person_pin,
                  title: 'Profile',
                  route: RouteNames.profile,
                  isSelected: currentRoute == RouteNames.profile,
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.assessment,
                  title: 'Reports',
                  route: RouteNames.reports,
                  isSelected: currentRoute == RouteNames.reports,
                ),
                // _buildDrawerItem(
                //   context: context,
                //   icon: Icons.account_balance_wallet,
                //   title: 'Customer Balances',
                //   route: RouteNames.customerBalances,
                //   isSelected: currentRoute == RouteNames.customerBalances,
                // ),

                Divider(
                  color: AppTheme.getBorderColor(context),
                  thickness: 1,
                  indent: 16,
                  endIndent: 16,
                ),

                // Theme Switch Section
                _buildThemeSection(context, themeMode, themeNotifier),

                Divider(
                  color: AppTheme.getBorderColor(context),
                  thickness: 1,
                  indent: 16,
                  endIndent: 16,
                ),

                _buildDrawerItem(
                  context: context,
                  icon: Icons.settings,
                  title: 'Settings',
                  route: RouteNames.settings,
                  isSelected: currentRoute == RouteNames.settings,
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.help_outline,
                  title: 'Help & Support',
                  route: '/help',
                  isSelected: currentRoute == '/help',
                ),
              ],
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Divider(color: AppTheme.getBorderColor(context), thickness: 1),
                const SizedBox(height: 8),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.logout,
                  title: 'Logout',
                  isLogout: true,
                  onTap: () => _showLogoutDialog(context, ref),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeSection(
    BuildContext context,
    ThemeMode themeMode,
    ThemeNotifier themeNotifier,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Theme',
              style: TextStyle(
                color: AppTheme.getTertiaryTextColor(context),
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),

          // Quick Theme Toggle
          ListTile(
            leading: Icon(
              themeNotifier.isDark(context)
                  ? Icons.dark_mode
                  : Icons.light_mode,
              color: AppTheme.primaryBlue,
              size: 22,
            ),
            title: Text(
              'Dark Mode',
              style: TextStyle(
                color: AppTheme.getPrimaryTextColor(context),
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
            trailing: Switch(
              value: themeNotifier.isDark(context),
              onChanged: (value) {
                if (value) {
                  themeNotifier.setTheme(ThemeMode.dark);
                } else {
                  themeNotifier.setTheme(ThemeMode.light);
                }
              },
              activeColor: AppTheme.primaryBlue,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          // Theme Options
          _buildThemeOption(
            context: context,
            icon: Icons.brightness_auto,
            title: 'System',
            subtitle: 'Follow system setting',
            isSelected: themeMode == ThemeMode.system,
            onTap: () => themeNotifier.setTheme(ThemeMode.system),
          ),
          _buildThemeOption(
            context: context,
            icon: Icons.light_mode,
            title: 'Light',
            subtitle: 'Light theme',
            isSelected: themeMode == ThemeMode.light,
            onTap: () => themeNotifier.setTheme(ThemeMode.light),
          ),
          _buildThemeOption(
            context: context,
            icon: Icons.dark_mode,
            title: 'Dark',
            subtitle: 'Dark theme',
            isSelected: themeMode == ThemeMode.dark,
            onTap: () => themeNotifier.setTheme(ThemeMode.dark),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
      child: ListTile(
        leading: Icon(
          icon,
          color:
              isSelected
                  ? AppTheme.primaryBlue
                  : AppTheme.getTertiaryTextColor(context),
          size: 20,
        ),
        title: Text(
          title,
          style: TextStyle(
            color:
                isSelected
                    ? AppTheme.primaryBlue
                    : AppTheme.getPrimaryTextColor(context),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            fontSize: 14,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: AppTheme.getTertiaryTextColor(context),
            fontSize: 12,
          ),
        ),
        trailing:
            isSelected
                ? Icon(
                  Icons.check_circle,
                  color: AppTheme.primaryBlue,
                  size: 18,
                )
                : null,
        selected: isSelected,
        selectedTileColor: AppTheme.primaryBlue.withValues(alpha: 0.05),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        dense: true,
        onTap: onTap,
      ),
    );
  }

  Widget _buildDrawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    String? route,
    bool isSelected = false,
    bool isLogout = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: ListTile(
        minTileHeight: 25,
        leading: Icon(
          icon,
          color:
              isLogout
                  ? AppTheme.errorRed
                  : isSelected
                  ? AppTheme.primaryBlue
                  : AppTheme.getTertiaryTextColor(context),
          size: 20,
        ),
        title: Text(
          title,
          style: TextStyle(
            color:
                isLogout
                    ? AppTheme.errorRed
                    : isSelected
                    ? AppTheme.primaryBlue
                    : AppTheme.getPrimaryTextColor(context),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            fontSize: 14,
          ),
        ),
        selected: isSelected && !isLogout,
        selectedTileColor: AppTheme.primaryBlue.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap:
            onTap ??
            () {
              Navigator.pop(context);
              if (route != null && route != currentRoute) {
                if (shellRoutes.contains(route)) {
                  context.go(route);
                } else {
                  context.push(route);
                }
              }
            },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    // Update to clear user data on logout
    final authNotifier = ref.read(authProvider.notifier);
    final userDataNotifier = ref.read(userDataProvider.notifier);

    Navigator.pop(context);

    Future.delayed(const Duration(milliseconds: 200), () async {
      if (!context.mounted) return;
      final confirmed = await AppDialogs.showConfirm(
        context: context,
        title: 'Logout',
        message: 'Are you sure you want to logout?',
        confirmText: 'Logout',
        cancelText: 'Cancel',
      );
      if (confirmed == true) {
        // Clear user data
        userDataNotifier.clear();
        await authNotifier.logout();
        if (context.mounted) {
          GoRouter.of(context).go(RouteNames.login);
        }
      }
    });
  }
}
