// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:mobile_sales_app/business_logic/providers/auth_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/theme_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/user_data_provider.dart'; // Add this import
// import 'package:mobile_sales_app/core/routing/route_names.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

// class AppDrawer extends ConsumerWidget {
//   final String currentRoute;

//   const AppDrawer({
//     super.key,
//     required this.currentRoute,
//     // Remove these parameters since we'll get data from provider
//     // this.userName = 'John Doe',
//     // this.userRole = 'Sales Manager',
//     // this.userAvatarUrl,
//   });

//   // Add this static set for shell routes
//   static const Set<String> shellRoutes = {
//     RouteNames.home,
//     RouteNames.customer,
//     RouteNames.receipt,
//   };

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeMode = ref.watch(themeProvider);
//     final themeNotifier = ref.read(themeProvider.notifier);
//     final userDataAsync = ref.watch(userDataProvider); // Add this line

//     return Drawer(
//       backgroundColor: AppTheme.getCardColor(context),
//       child: Column(
//         children: [
//           // Header
//           Container(
//             height: 200,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [AppTheme.primaryBlue, AppTheme.primaryBlueLight],
//               ),
//             ),
//             child: SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const CircleAvatar(
//                       radius: 30,
//                       backgroundColor: Colors.white,
//                       child: Icon(
//                         Icons.person,
//                         size: 30,
//                         color: AppTheme.primaryBlue,
//                       ),
//                     ),
//                     // const SizedBox(height: 2),
//                     // Replace hardcoded username with real data
//                     userDataAsync.when(
//                       data:
//                           (userData) => Text(
//                             userData?.userName ?? 'Unknown User',
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                       loading:
//                           () => const Text(
//                             'Loading...',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 8,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                       error:
//                           (_, __) => const Text(
//                             'Error Loading User',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                     ),
//                     const SizedBox(height: 4),
//                     // Fixed role since no user roles in your app
//                     const Text(
//                       'Sales Representative',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),

//           // Menu Items (rest of your existing code...)
//           Expanded(
//             child: ListView(
//               padding: const EdgeInsets.symmetric(vertical: 8),
//               children: [
//                 _buildDrawerItem(
//                   context: context,
//                   icon: Icons.dashboard,
//                   title: 'Dashboard',
//                   route: RouteNames.home,
//                   isSelected: currentRoute == RouteNames.home,
//                 ),
//                 _buildDrawerItem(
//                   context: context,
//                   icon: Icons.people,
//                   title: 'Customers',
//                   route: RouteNames.customer,
//                   isSelected: currentRoute == RouteNames.customer,
//                 ),
//                 // _buildDrawerItem(
//                 //   context: context,
//                 //   icon: Icons.download,
//                 //   title: 'Downloads',
//                 //   route: RouteNames.downloads,
//                 //   isSelected: currentRoute == RouteNames.downloads,
//                 // ),
//                 _buildDrawerItem(
//                   context: context,
//                   icon: Icons.person_pin,
//                   title: 'Profile',
//                   route: RouteNames.profile,
//                   isSelected: currentRoute == RouteNames.profile,
//                 ),
//                 _buildDrawerItem(
//                   context: context,
//                   icon: Icons.assessment,
//                   title: 'Reports',
//                   route: RouteNames.reports,
//                   isSelected: currentRoute == RouteNames.reports,
//                 ),
//                 _buildDrawerItem(
//                   context: context,
//                   icon: Icons.history,
//                   title: 'Print History',
//                   route: RouteNames.printHistory,
//                   isSelected: currentRoute == RouteNames.printHistory,
//                 ),
//                 // _buildDrawerItem(
//                 //   context: context,
//                 //   icon: Icons.account_balance_wallet,
//                 //   title: 'Customer Balances',
//                 //   route: RouteNames.customerBalances,
//                 //   isSelected: currentRoute == RouteNames.customerBalances,
//                 // ),

//                 Divider(
//                   color: AppTheme.getBorderColor(context),
//                   thickness: 1,
//                   indent: 16,
//                   endIndent: 16,
//                 ),

//                 // Theme Switch Section
//                 _buildThemeSection(context, themeMode, themeNotifier),

//                 Divider(
//                   color: AppTheme.getBorderColor(context),
//                   thickness: 1,
//                   indent: 16,
//                   endIndent: 16,
//                 ),

//                 _buildDrawerItem(
//                   context: context,
//                   icon: Icons.settings,
//                   title: 'Settings',
//                   route: RouteNames.settings,
//                   isSelected: currentRoute == RouteNames.settings,
//                 ),
//                 _buildDrawerItem(
//                   context: context,
//                   icon: Icons.help_outline,
//                   title: 'Help & Support',
//                   route: RouteNames.help,
//                   isSelected: currentRoute == RouteNames.help,
//                 ),
//               ],
//             ),
//           ),

//           // Footer
//           Container(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 Divider(color: AppTheme.getBorderColor(context), thickness: 1),
//                 const SizedBox(height: 8),
//                 _buildDrawerItem(
//                   context: context,
//                   icon: Icons.logout,
//                   title: 'Logout',
//                   isLogout: true,
//                   onTap: () => _showLogoutDialog(context, ref),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildThemeSection(
//     BuildContext context,
//     ThemeMode themeMode,
//     ThemeNotifier themeNotifier,
//   ) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             child: Text(
//               'Theme',
//               style: TextStyle(
//                 color: AppTheme.getTertiaryTextColor(context),
//                 fontSize: 12,
//                 fontWeight: FontWeight.w600,
//                 letterSpacing: 0.5,
//               ),
//             ),
//           ),

//           // Quick Theme Toggle
//           ListTile(
//             leading: Icon(
//               themeNotifier.isDark(context)
//                   ? Icons.dark_mode
//                   : Icons.light_mode,
//               color: AppTheme.primaryBlue,
//               size: 22,
//             ),
//             title: Text(
//               'Dark Mode',
//               style: TextStyle(
//                 color: AppTheme.getPrimaryTextColor(context),
//                 fontWeight: FontWeight.w500,
//                 fontSize: 15,
//               ),
//             ),
//             trailing: Switch(
//               value: themeNotifier.isDark(context),
//               onChanged: (value) {
//                 if (value) {
//                   themeNotifier.setTheme(ThemeMode.dark);
//                 } else {
//                   themeNotifier.setTheme(ThemeMode.light);
//                 }
//               },
//               activeColor: AppTheme.primaryBlue,
//             ),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//           ),

//           // Theme Options
//           _buildThemeOption(
//             context: context,
//             icon: Icons.brightness_auto,
//             title: 'System',
//             subtitle: 'Follow system setting',
//             isSelected: themeMode == ThemeMode.system,
//             onTap: () => themeNotifier.setTheme(ThemeMode.system),
//           ),
//           _buildThemeOption(
//             context: context,
//             icon: Icons.light_mode,
//             title: 'Light',
//             subtitle: 'Light theme',
//             isSelected: themeMode == ThemeMode.light,
//             onTap: () => themeNotifier.setTheme(ThemeMode.light),
//           ),
//           _buildThemeOption(
//             context: context,
//             icon: Icons.dark_mode,
//             title: 'Dark',
//             subtitle: 'Dark theme',
//             isSelected: themeMode == ThemeMode.dark,
//             onTap: () => themeNotifier.setTheme(ThemeMode.dark),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildThemeOption({
//     required BuildContext context,
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required bool isSelected,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
//       child: ListTile(
//         leading: Icon(
//           icon,
//           color:
//               isSelected
//                   ? AppTheme.primaryBlue
//                   : AppTheme.getTertiaryTextColor(context),
//           size: 20,
//         ),
//         title: Text(
//           title,
//           style: TextStyle(
//             color:
//                 isSelected
//                     ? AppTheme.primaryBlue
//                     : AppTheme.getPrimaryTextColor(context),
//             fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
//             fontSize: 14,
//           ),
//         ),
//         subtitle: Text(
//           subtitle,
//           style: TextStyle(
//             color: AppTheme.getTertiaryTextColor(context),
//             fontSize: 12,
//           ),
//         ),
//         trailing:
//             isSelected
//                 ? Icon(
//                   Icons.check_circle,
//                   color: AppTheme.primaryBlue,
//                   size: 18,
//                 )
//                 : null,
//         selected: isSelected,
//         selectedTileColor: AppTheme.primaryBlue.withValues(alpha: 0.05),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
//         dense: true,
//         onTap: onTap,
//       ),
//     );
//   }

//   Widget _buildDrawerItem({
//     required BuildContext context,
//     required IconData icon,
//     required String title,
//     String? route,
//     bool isSelected = false,
//     bool isLogout = false,
//     VoidCallback? onTap,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//       child: ListTile(
//         minTileHeight: 25,
//         leading: Icon(
//           icon,
//           color:
//               isLogout
//                   ? AppTheme.errorRed
//                   : isSelected
//                   ? AppTheme.primaryBlue
//                   : AppTheme.getTertiaryTextColor(context),
//           size: 20,
//         ),
//         title: Text(
//           title,
//           style: TextStyle(
//             color:
//                 isLogout
//                     ? AppTheme.errorRed
//                     : isSelected
//                     ? AppTheme.primaryBlue
//                     : AppTheme.getPrimaryTextColor(context),
//             fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
//             fontSize: 14,
//           ),
//         ),
//         selected: isSelected && !isLogout,
//         selectedTileColor: AppTheme.primaryBlue.withValues(alpha: 0.1),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         onTap:
//             onTap ??
//             () {
//               Navigator.pop(context);
//               if (route != null && route != currentRoute) {
//                 if (shellRoutes.contains(route)) {
//                   context.go(route);
//                 } else {
//                   context.push(route);
//                 }
//               }
//             },
//       ),
//     );
//   }

//   void _showLogoutDialog(BuildContext context, WidgetRef ref) {
//     // Update to clear user data on logout
//     final authNotifier = ref.read(authProvider.notifier);
//     final userDataNotifier = ref.read(userDataProvider.notifier);

//     Navigator.pop(context);

//     Future.delayed(const Duration(milliseconds: 200), () async {
//       if (!context.mounted) return;
//       final confirmed = await AppDialogs.showConfirm(
//         context: context,
//         title: 'Logout',
//         message: 'Are you sure you want to logout?',
//         confirmText: 'Logout',
//         cancelText: 'Cancel',
//       );
//       if (confirmed == true) {
//         // Clear user data
//         userDataNotifier.clear();
//         await authNotifier.logout();
//         if (context.mounted) {
//           GoRouter.of(context).go(RouteNames.login);
//         }
//       }
//     });
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/providers/auth_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/theme_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/user_data_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class AppDrawer extends ConsumerWidget {
  final String currentRoute;

  const AppDrawer({super.key, required this.currentRoute});

  static const Set<String> shellRoutes = {
    RouteNames.home,
    RouteNames.customer,
    RouteNames.receipt,
  };

  String _initialsFrom(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'SR';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final themeNotifier = ref.read(themeProvider.notifier);
    final userDataAsync = ref.watch(userDataProvider);
    final primary = AppTheme.getPrimaryColor(context);

    return Drawer(
      backgroundColor: AppTheme.getCardColor(context),
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(
          right: Radius.circular(AppTheme.radiusDialog),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Compact profile header using centralized AppTheme tokens
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 16, 16),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: AppTheme.getTonalIconDecoration(
                      context,
                      primary,
                      radius: AppTheme.radiusMd,
                    ),
                    alignment: Alignment.center,
                    child: userDataAsync.when(
                      data: (userData) => Text(
                        _initialsFrom(userData?.userName ?? 'User'),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: primary,
                        ),
                      ),
                      loading: () => SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: primary,
                        ),
                      ),
                      error: (_, __) =>
                          Icon(Icons.person_rounded, color: primary),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        userDataAsync.when(
                          data: (userData) => Text(
                            userData?.userName ?? 'Unknown User',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          loading: () => Text(
                            'Loading...',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                          ),
                          error: (_, __) => Text(
                            'Sales Account',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Sales Representative',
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
            ),

            const Divider(height: 1),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                children: [
                  _sectionLabel(context, 'Workspace'),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.grid_view_rounded,
                    title: 'Dashboard',
                    route: RouteNames.home,
                    isSelected: currentRoute == RouteNames.home,
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.storefront_outlined,
                    title: 'Customers',
                    route: RouteNames.customer,
                    isSelected: currentRoute == RouteNames.customer,
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.bar_chart_rounded,
                    title: 'Reports',
                    route: RouteNames.reports,
                    isSelected: currentRoute == RouteNames.reports,
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.receipt_long_outlined,
                    title: 'Print History',
                    route: RouteNames.printHistory,
                    isSelected: currentRoute == RouteNames.printHistory,
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.person_outline_rounded,
                    title: 'Profile',
                    route: RouteNames.profile,
                    isSelected: currentRoute == RouteNames.profile,
                  ),

                  const SizedBox(height: 12),
                  const Divider(height: 1),
                  const SizedBox(height: 12),

                  _sectionLabel(context, 'Appearance'),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 4,
                    ),
                    child: _buildThemeSegmentedControl(
                      context,
                      themeMode,
                      themeNotifier,
                    ),
                  ),

                  const SizedBox(height: 12),
                  const Divider(height: 1),
                  const SizedBox(height: 12),

                  _sectionLabel(context, 'Preferences'),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    route: RouteNames.settings,
                    isSelected: currentRoute == RouteNames.settings,
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.help_outline_rounded,
                    title: 'Help & Support',
                    route: RouteNames.help,
                    isSelected: currentRoute == RouteNames.help,
                  ),
                ],
              ),
            ),

            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(12),
              child: _buildDrawerItem(
                context: context,
                icon: Icons.logout_rounded,
                title: 'Logout',
                isLogout: true,
                onTap: () => _showLogoutDialog(context, ref),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 2, 12, 6),
      child: Text(
        text,
        style: TextStyle(
          color: AppTheme.getTertiaryTextColor(context),
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
    );
  }

  Widget _buildThemeSegmentedControl(
    BuildContext context,
    ThemeMode currentMode,
    ThemeNotifier themeNotifier,
  ) {
    final primary = AppTheme.getPrimaryColor(context);

    Widget segment({
      required String label,
      required IconData icon,
      required ThemeMode mode,
    }) {
      final selected = currentMode == mode;
      return Expanded(
        child: GestureDetector(
          onTap: () => themeNotifier.setTheme(mode),
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: BoxDecoration(
              color: selected
                  ? AppTheme.getCardColor(context)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 15,
                  color: selected
                      ? primary
                      : AppTheme.getSecondaryTextColor(context),
                ),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected
                        ? AppTheme.getPrimaryTextColor(context)
                        : AppTheme.getSecondaryTextColor(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppTheme.getSurfaceColor(context),
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      ),
      child: Row(
        children: [
          segment(
            label: 'Auto',
            icon: Icons.brightness_auto_rounded,
            mode: ThemeMode.system,
          ),
          segment(
            label: 'Light',
            icon: Icons.light_mode_rounded,
            mode: ThemeMode.light,
          ),
          segment(
            label: 'Dark',
            icon: Icons.dark_mode_rounded,
            mode: ThemeMode.dark,
          ),
        ],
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
    final primary = AppTheme.getPrimaryColor(context);
    final error = AppTheme.getErrorColor(context);

    final activeBg = isLogout
        ? error.withValues(alpha: 0.08)
        : isSelected
        ? primary.withValues(alpha: 0.1)
        : Colors.transparent;

    final fgColor = isLogout
        ? error
        : isSelected
        ? primary
        : AppTheme.getPrimaryTextColor(context);

    final iconColor = isLogout
        ? error
        : isSelected
        ? primary
        : AppTheme.getSecondaryTextColor(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Material(
        color: activeBg,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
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
          child: SizedBox(
            height: 46,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(icon, size: 20, color: iconColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected || isLogout
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: fgColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    final authNotifier = ref.read(authProvider.notifier);
    final userDataNotifier = ref.read(userDataProvider.notifier);

    Navigator.pop(context);

    Future.delayed(const Duration(milliseconds: 200), () async {
      if (!context.mounted) return;
      final confirmed = await AppDialogs.showConfirm(
        context: context,
        title: 'Logout',
        message: 'Are you sure you want to sign out of your account?',
        confirmText: 'Logout',
        cancelText: 'Cancel',
      );
      if (confirmed == true) {
        userDataNotifier.clear();
        await authNotifier.logout();
        if (context.mounted) {
          GoRouter.of(context).go(RouteNames.login);
        }
      }
    });
  }
}
