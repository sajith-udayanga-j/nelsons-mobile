import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class _NavDestination {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String route;
  final List<String> pathPrefixes;

  const _NavDestination({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.route,
    required this.pathPrefixes,
  });
}

class ShellScreen extends StatelessWidget {
  final Widget child;
  const ShellScreen({super.key, required this.child});

  /// Width at which the docked bottom bar switches to a docked side rail.
  static const double _railBreakpoint = 600;

  static const List<_NavDestination> _destinations = [
    _NavDestination(
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard_rounded,
      label: 'Dashboard',
      route: RouteNames.home,
      pathPrefixes: ['/home'],
    ),
    _NavDestination(
      icon: Icons.point_of_sale_outlined,
      activeIcon: Icons.point_of_sale_rounded,
      label: 'Sales',
      route: RouteNames.customer,
      pathPrefixes: ['/customer'],
    ),
    _NavDestination(
      icon: Icons.receipt_long_outlined,
      activeIcon: Icons.receipt_long_rounded,
      label: 'Receipts',
      route: RouteNames.receipt,
      pathPrefixes: ['/receipt'],
    ),
    // _NavDestination(
    //   icon: Icons.keyboard_return_outlined,
    //   activeIcon: Icons.keyboard_return_rounded,
    //   label: 'Returns',
    //   route: RouteNames.salesReturn,
    //   pathPrefixes: ['/sales-return'],
    // ),
  ];

  int _selectedIndex(String location) {
    for (var i = 0; i < _destinations.length; i++) {
      if (_destinations[i].pathPrefixes.any(location.startsWith)) return i;
    }
    return -1;
  }

  Future<void> _confirmExit(BuildContext context) async {
    try {
      final shouldExit = await AppDialogs.showConfirm(
        context: context,
        title: 'Exit App',
        message: 'Are you sure you want to exit the application?',
        cancelText: 'Cancel',
        confirmText: 'Exit',
      );
      if (shouldExit == true) {
        SystemNavigator.pop();
      }
    } catch (_) {
      // Ignore dialog errors
    }
  }

  void _onNavTap(BuildContext context, int index, int selectedIndex) {
    if (index == selectedIndex) return;
    HapticFeedback.selectionClick();
    context.go(_destinations[index].route);
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final selectedIndex = _selectedIndex(location);
    final useRail = MediaQuery.sizeOf(context).width >= _railBreakpoint;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _confirmExit(context);
      },
      child: Scaffold(
        backgroundColor: AppTheme.getBackgroundColor(context),
        body: useRail
            ? Row(
                children: [
                  _buildSideRail(context, selectedIndex),
                  Expanded(child: child),
                ],
              )
            : child,
        bottomNavigationBar: useRail
            ? null
            : _buildBottomBar(context, selectedIndex),
      ),
    );
  }

  // ───────────────────────── Clean Docked Bottom Bar (Phones) ─────────────────────────

  Widget _buildBottomBar(BuildContext context, int selectedIndex) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        border: Border(
          top: BorderSide(color: AppTheme.getBorderColor(context), width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                for (var i = 0; i < _destinations.length; i++)
                  Expanded(
                    child: _BottomNavItem(
                      destination: _destinations[i],
                      selected: i == selectedIndex,
                      onTap: () => _onNavTap(context, i, selectedIndex),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ───────────────────────── Clean Docked Side Rail (Tablets / Landscape) ─────────────────────────

  Widget _buildSideRail(BuildContext context, int selectedIndex) {
    final primaryColor = AppTheme.getPrimaryColor(context);

    return Container(
      width: 84,
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        border: Border(
          right: BorderSide(color: AppTheme.getBorderColor(context), width: 1),
        ),
      ),
      child: SafeArea(
        right: false,
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Compact Brand Mark
            Container(
              width: 42,
              height: 42,
              decoration: AppTheme.getTonalIconDecoration(
                context,
                primaryColor,
                radius: AppTheme.radiusMd,
              ),
              child: Icon(
                Icons.inventory_2_rounded,
                color: primaryColor,
                size: 21,
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Divider(
                height: 1,
                color: AppTheme.getBorderColor(context),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  children: [
                    for (var i = 0; i < _destinations.length; i++)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: _RailNavItem(
                          destination: _destinations[i],
                          selected: i == selectedIndex,
                          onTap: () => _onNavTap(context, i, selectedIndex),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

/// Clean bottom bar item with subtle tonal indicator and always-visible label.
class _BottomNavItem extends StatelessWidget {
  final _NavDestination destination;
  final bool selected;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final inactiveColor = AppTheme.getTertiaryTextColor(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      button: true,
      selected: selected,
      label: destination.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        splashColor: primaryColor.withValues(alpha: 0.08),
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              width: 52,
              height: 30,
              decoration: BoxDecoration(
                color: selected
                    ? primaryColor.withValues(alpha: isDark ? 0.18 : 0.10)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              ),
              child: Icon(
                selected ? destination.activeIcon : destination.icon,
                size: 21,
                color: selected ? primaryColor : inactiveColor,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 220),
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? primaryColor : inactiveColor,
                letterSpacing: 0.1,
              ),
              child: Text(
                destination.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Clean side rail item matching the tonal indicator language.
class _RailNavItem extends StatelessWidget {
  final _NavDestination destination;
  final bool selected;
  final VoidCallback onTap;

  const _RailNavItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final inactiveColor = AppTheme.getTertiaryTextColor(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      button: true,
      selected: selected,
      label: destination.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        splashColor: primaryColor.withValues(alpha: 0.08),
        highlightColor: Colors.transparent,
        child: SizedBox(
          width: 72,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  width: 48,
                  height: 34,
                  decoration: BoxDecoration(
                    color: selected
                        ? primaryColor.withValues(alpha: isDark ? 0.18 : 0.10)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                  ),
                  child: Icon(
                    selected ? destination.activeIcon : destination.icon,
                    size: 21,
                    color: selected ? primaryColor : inactiveColor,
                  ),
                ),
                const SizedBox(height: 4),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 220),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? primaryColor : inactiveColor,
                  ),
                  child: Text(
                    destination.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
