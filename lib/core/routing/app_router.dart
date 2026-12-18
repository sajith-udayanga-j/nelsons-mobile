import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/ui/screens/auth/activate_mobile.dart';
import 'package:mobile_sales_app/ui/screens/auth/login_screen.dart';
import 'package:mobile_sales_app/ui/screens/customer/customer_reports.dart';
import 'package:mobile_sales_app/ui/screens/main/customer_selection.dart';
import 'package:mobile_sales_app/ui/screens/main/downloads_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/home_screen.dart';
import 'package:mobile_sales_app/ui/screens/customer/receipt_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/customer_balances_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/customer_statement_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/report_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/sales_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/splash_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/shell_screen.dart';
import 'package:mobile_sales_app/ui/screens/profile/profile_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    routes: [
      // Splash Screen
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // Activation Screen
      GoRoute(
        path: '/activation',
        builder: (context, state) => const ActivateMobile(),
      ),
      
      // User Profile Screen
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),

      // Receipt Screen
      GoRoute(
        path: '/receipt',
        builder: (context, state) => const ReceiptScreen(),
      ),

      // Downloads Screen
      GoRoute(
        path: '/downloads',
        builder: (context, state) => const DownloadsScreen(),
      ),

      // Customer Reports Screen
      GoRoute(
        path: '/customer-reports',
        builder: (context, state) => const CustomerReports(),
      ),

      // Auth Routes
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),

      // Shell Route with Bottom Navigation
      ShellRoute(
        builder: (context, state, child) => ShellScreen(child: child),
        routes: [
          // Main Routes
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/customer',
            builder: (context, state) => const CustomerSelection(),
          ),
          GoRoute(
            path: '/reports',
            builder: (context, state) => const ReportScreen(),
          ),
        ],
      ),

      GoRoute(
        path: '/sales/:customerId',
        builder: (context, state) {
          final customerId = state.pathParameters['customerId']!;
          final customerName =
              state.uri.queryParameters['customerName'] ?? 'Customer';
          return SalesScreen(
            customerId: customerId,
            customerName: customerName,
          );
        },
      ),

      // Customer Balances (Global Report)
      GoRoute(
        path: '/customer-balances',
        builder: (context, state) => const CustomerBalancesScreen(),
      ),

      // Customer Statement
      GoRoute(
        path: '/customer-statement',
        builder: (context, state) {
          final customerId = state.uri.queryParameters['customerId']!;
          final customerName = state.uri.queryParameters['customerName']!;
          return CustomerStatementScreen(
            customerId: customerId,
            customerName: customerName,
          );
        },
      ),
    ],

    // Error Handling
    errorBuilder:
        (context, state) => Scaffold(
          body: Center(child: Text('Page not found: ${state.uri.toString()}')),
        ),
  );
}
