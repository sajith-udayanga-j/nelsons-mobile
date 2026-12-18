import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/providers/auth_provider.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/ui/screens/auth/activate_mobile.dart';
import 'package:mobile_sales_app/ui/screens/auth/login_screen.dart';
import 'package:mobile_sales_app/ui/screens/customer/new_customer_pro.dart';
import 'package:mobile_sales_app/ui/screens/main/add_product_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/cart_screen.dart';
// import 'package:mobile_sales_app/ui/screens/main/customer_selection.dart';
import 'package:mobile_sales_app/ui/screens/main/day_end_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/downloads_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/home_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/onboarding_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/payment_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/print_history_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/customer_balances_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/customer_statement_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/receipt_list.dart'; // Add this import
import 'package:mobile_sales_app/ui/screens/main/report_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/report_view_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/sales_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/sales_return_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/shell_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/splash_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/start_new_date_screen.dart';
import 'package:mobile_sales_app/ui/screens/profile/profile_screen.dart';
import 'package:mobile_sales_app/ui/screens/settings/diagnostic_logs_screen.dart';
import 'package:mobile_sales_app/ui/screens/settings/help_support_screen.dart';
import 'package:mobile_sales_app/ui/screens/settings/settings_screen.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;
  RouterNotifier(this._ref) {
    _ref.listen<AuthState>(authProvider, (_, _) {
      notifyListeners();
    });
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final notifier = RouterNotifier(ref);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: RouteNames.splash,
    refreshListenable: notifier,
    redirect: (context, state) {
      final authState = ref.read(authProvider);

      // Prevent redirect if just failed login
      if (state.uri.toString() == RouteNames.login && authState.justFailed) {
        return null;
      }
      // If not authenticated, block access to private routes
      if (!authState.isAuthenticated &&
          state.uri.path != RouteNames.login &&
          state.uri.path != RouteNames.activation &&
          state.uri.path != RouteNames.splash &&
          state.uri.path != RouteNames.onboarding) {
        return RouteNames.login;
      }
      // Otherwise, no redirect
      return null;
    },
    routes: [
      // Public routes
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.onboarding,
        builder: (context, state) {
          final isReplay = state.uri.queryParameters['replay'] == 'true';
          return OnboardingScreen(isReplay: isReplay);
        },
      ),
      GoRoute(
        path: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.activation,
        builder: (context, state) => const ActivateMobile(),
      ),
      // Private routes (guarded)
      ShellRoute(
        builder: (context, state, child) => ShellScreen(child: child),
        routes: [
          GoRoute(
            path: RouteNames.home,
            builder: (context, state) => const HomeScreen(),
            redirect:
                (context, state) =>
                    ref.read(authProvider).isAuthenticated
                        ? null
                        : RouteNames.login,
          ),
          GoRoute(
            path: RouteNames.customer,
            builder:
                (context, state) => const AddProductsScreen(
                  customerId: '',
                  customerName: '',
                  isEmbeddedInShell: true,
                ),
            redirect:
                (context, state) =>
                    ref.read(authProvider).isAuthenticated
                        ? null
                        : RouteNames.login,
          ),
          // GoRoute(
          //   path: RouteNames.reports,
          //   builder: (context, state) => const ReportScreen(),
          //   redirect:
          //       (context, state) =>
          //           ref.read(authProvider).isAuthenticated ? null : RouteNames.login,
          // ),
          // Add the receipt list route to the shell routes
          GoRoute(
            path: RouteNames.receipt,
            builder: (context, state) => const ReceiptListScreen(),
            redirect:
                (context, state) =>
                    ref.read(authProvider).isAuthenticated
                        ? null
                        : RouteNames.login,
          ),
          GoRoute(
            path: RouteNames.salesReturn,
            builder: (context, state) => const SalesReturnScreen(),
            redirect:
                (context, state) =>
                    ref.read(authProvider).isAuthenticated
                        ? null
                        : RouteNames.login,
          ),
        ],
      ),
      // Other routes...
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
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.customerBalances,
        builder: (context, state) => const CustomerBalancesScreen(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.customerStatement,
        builder: (context, state) {
          final customerId = state.uri.queryParameters['customerId'] ?? '';
          final customerName = state.uri.queryParameters['customerName'] ?? '';
          return CustomerStatementScreen(
            customerId: customerId,
            customerName: customerName,
          );
        },
        redirect: (context, state) {
          if (!ref.read(authProvider).isAuthenticated) {
            return RouteNames.login;
          }
          final customerId = state.uri.queryParameters['customerId'];
          if (customerId == null || customerId.isEmpty) {
            return RouteNames.customerBalances;
          }
          return null;
        },
      ),
      GoRoute(
        path: RouteNames.downloads,
        builder: (context, state) => DownloadsScreen(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.reports,
        builder: (context, state) => const ReportScreen(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),

      GoRoute(
        path: RouteNames.dayEnd,
        builder: (context, state) => DayEndScreen(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.startNewDate,
        builder: (context, state) => StartNewDateScreen(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.profile,
        builder: (context, state) => ProfileScreen(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.settings,
        builder: (context, state) => SettingsScreen(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.printHistory,
        builder: (context, state) => const PrintHistoryScreen(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.diagnosticLogs,
        builder: (context, state) => const DiagnosticLogsScreen(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.addNewCustomer,
        builder: (context, state) => const NewCustomerPro(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: '${RouteNames.cart}/:customerId',
        builder: (context, state) {
          final customerId = state.pathParameters['customerId']!;
          final customerName =
              state.uri.queryParameters['customerName'] ?? 'Customer';
          return CartScreen(customerName: customerName, customerId: customerId);
        },
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: '${RouteNames.addProducts}/:customerId',
        builder: (context, state) {
          final customerId = state.pathParameters['customerId']!;
          final customerName =
              state.uri.queryParameters['customerName'] ?? 'Customer';

          return AddProductsScreen(
            customerName: customerName,
            customerId: customerId,
          );
        },
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: '${RouteNames.payment}/:customerId',
        builder: (context, state) {
          final customerId = state.pathParameters['customerId']!;
          final customerName =
              state.uri.queryParameters['customerName'] ?? 'Customer';
          final invoiceAmount =
              double.tryParse(
                state.uri.queryParameters['invoiceAmount'] ?? '0',
              ) ??
              0.0;

          return PaymentScreen(
            customerId: customerId,
            customerName: customerName,
            invoiceAmount: invoiceAmount,
            paymentType: PaymentType.invoice, // Specify payment type
          );
        },
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.receiptPayment,
        builder: (context, state) {
          final customerId = state.uri.queryParameters['customerId'] ?? '';
          final customerName =
              state.uri.queryParameters['customerName'] ?? 'Customer';
          final outstandingAmount =
              double.tryParse(
                state.uri.queryParameters['outstandingAmount'] ?? '0',
              ) ??
              0.0;
          final mobRef = state.uri.queryParameters['mobRef'] ?? '';

          return PaymentScreen(
            customerId: customerId,
            customerName: customerName,
            invoiceAmount: outstandingAmount,
            paymentType: PaymentType.receipt, // NEW: Specify payment type
            mobRef: mobRef, // NEW: Pass mobRef for receipt
          );
        },
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      // Add collection route (if you have a collection screen)
      GoRoute(
        path: RouteNames.collection,
        builder: (context, state) {
          final customerId = state.uri.queryParameters['customerId'] ?? '';
          final customerName =
              state.uri.queryParameters['customerName'] ?? 'Customer';

          // Return a placeholder for now - replace with your actual collection screen
          return Scaffold(
            appBar: AppBar(title: Text('Collection - $customerName')),
            body: Center(
              child: Text(
                'Collection screen for customer: $customerName\nID: $customerId',
              ),
            ),
          );
        },
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.help,
        builder: (context, state) => const HelpSupportScreen(),
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
      GoRoute(
        path: RouteNames.reportView,
        builder: (context, state) {
          final reportTypeString =
              state.uri.queryParameters['type'] ?? 'salesSummary';
          final reportType = ReportType.values.firstWhere(
            (e) => e.toString().split('.').last == reportTypeString,
            orElse: () => ReportType.salesSummary,
          );
          return ReportViewScreen(reportType: reportType);
        },
        redirect:
            (context, state) =>
                ref.read(authProvider).isAuthenticated
                    ? null
                    : RouteNames.login,
      ),
    ],
    errorBuilder:
        (context, state) => Scaffold(
          body: Center(child: Text('Page not found: ${state.uri.toString()}')),
        ),
  );
});
