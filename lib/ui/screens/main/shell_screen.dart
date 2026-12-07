import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class ShellScreen extends StatefulWidget {
  final Widget child;
  const ShellScreen({super.key, required this.child});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _updateCurrentIndex(String location) {
    if (location.startsWith('/home')) {
      _currentIndex = 0;
    } else if (location.startsWith('/receipt')) {
      _currentIndex = 1;
    } else if (location.startsWith('/customer')) {
      _currentIndex = 2;
    } else if (location.startsWith('/sales-return')) {
      _currentIndex = 3;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Update current index based on location
    final location = GoRouterState.of(context).uri.path;
    _updateCurrentIndex(location);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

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
        } catch (e) {
          // Handle error silently
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.getBackgroundColor(context),
        body: widget.child,
        extendBody: false, // Changed from true to false
        bottomNavigationBar: Container(
          height: 75,
          decoration: BoxDecoration(
            color: AppTheme.getCardColor(context),
            // borderRadius: BorderRadius.circular(30),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            border: Border.all(
              color: AppTheme.getBorderColor(context),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.getPrimaryTextColor(
                  context,
                ).withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 8),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: AppTheme.primaryBlue.withValues(alpha: 0.05),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    index: 0,
                    icon: Icons.dashboard_outlined,
                    activeIcon: Icons.dashboard,
                    label: "Dashboard",
                    route: RouteNames.home,
                  ),
                  _buildNavItem(
                    index: 2,
                    icon: Icons.people_outline,
                    activeIcon: Icons.people,
                    label: "Sales",
                    route: RouteNames.customer,
                  ),
                  _buildNavItem(
                    index: 1,
                    icon: Icons.receipt_outlined,
                    activeIcon: Icons.receipt,
                    label: "Receipts",
                    route: RouteNames.receipt,
                  ),
                  // _buildNavItem(
                  //   index: 3,
                  //   icon: Icons.keyboard_return_outlined,
                  //   activeIcon: Icons.keyboard_return,
                  //   label: "Returns",
                  //   route: RouteNames.salesReturn,
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required String route,
  }) {
    final isSelected = _currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => _onNavItemTap(index, route),
        splashColor: AppTheme.primaryBlue.withValues(alpha: 0.1),
        highlightColor: AppTheme.primaryBlue.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(25),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          height: 60,
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          decoration: BoxDecoration(
            color:
                isSelected
                    ? AppTheme.primaryBlue.withValues(alpha: 0.1)
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
            border:
                isSelected
                    ? Border.all(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.2),
                      width: 1,
                    )
                    : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon with animation
              AnimatedScale(
                scale: isSelected ? 1.1 : 1.0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.elasticOut,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  child: Icon(
                    isSelected ? activeIcon : icon,
                    color:
                        isSelected
                            ? AppTheme.primaryBlue
                            : AppTheme.getTertiaryTextColor(context),
                    size: isSelected ? 26 : 24,
                  ),
                ),
              ),

              const SizedBox(height: 2),

              // Label with animation
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  color:
                      isSelected
                          ? AppTheme.primaryBlue
                          : AppTheme.getTertiaryTextColor(context),
                  fontSize: isSelected ? 11 : 10,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  letterSpacing: 0.3,
                ),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              // Active indicator dot
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.only(top: 2),
                height: isSelected ? 3 : 0,
                width: isSelected ? 20 : 0,
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onNavItemTap(int index, String route) {
    if (_currentIndex != index) {
      // Haptic feedback for better UX
      HapticFeedback.lightImpact();

      setState(() {
        _currentIndex = index;
      });

      // Reset and play animation
      _animationController.reset();
      _animationController.forward();

      // Navigate to the selected route
      context.go(route);
    }
  }
}
