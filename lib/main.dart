import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/router_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/theme_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart'; // NEW: start auto-sync provider
import 'package:mobile_sales_app/core/services/app_diagnostic_logger.dart';
import 'package:mobile_sales_app/core/services/auto_location_tracking_service.dart';
import 'package:mobile_sales_app/firebase_options.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

// import 'package:mobile_sales_app/business_logic/providers/auth_provider.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await AppDiagnosticLogger.instance.init();

      // Initialize Firebase & Crashlytics
      try {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
        await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
          !kDebugMode,
        );
        AppDiagnosticLogger.instance.enableCrashlytics();
      } catch (e) {
        AppDiagnosticLogger.instance.logInfo(
          'APP',
          'Firebase Crashlytics initialization skipped: $e',
        );
      }

      FlutterError.onError = (FlutterErrorDetails details) {
        AppDiagnosticLogger.instance.logError(
          'CRASH',
          details.exceptionAsString(),
          error: details.exception,
          stackTrace: details.stack,
        );
        FlutterError.presentError(details);
      };

      PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
        AppDiagnosticLogger.instance.logError(
          'CRASH',
          'Uncaught platform error: $error',
          error: error,
          stackTrace: stack,
        );
        return true;
      };

      AppDialogs.navigatorKey = rootNavigatorKey;
      runApp(const ProviderScope(child: MyApp()));
    },
    (Object error, StackTrace stack) {
      AppDiagnosticLogger.instance.logError(
        'CRASH',
        'Uncaught zone error: $error',
        error: error,
        stackTrace: stack,
      );
    },
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  AutoLocationTrackingService? _trackingService;

  @override
  void initState() {
    super.initState();
    // Optionally, start auto-sync service as before
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(salesOrderAutoSyncServiceProvider);
    });
  }

  @override
  void dispose() {
    _trackingService?.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeProvider);
    final router = ref.watch(routerProvider);

    // Listen to auth state changes here
    // ref.listen<AuthState>(authProvider, (previous, next) async {
    //   final trackingService = ref.read(autoLocationTrackingProvider);
    //   if (next.isAuthenticated) {
    //     await trackingService.start();
    //   } else {
    //     trackingService.stop();
    //   }
    // });

    return MaterialApp.router(
      title: 'Mobile Sales App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
      // navigatorKey: rootNavigatorKey,
      debugShowCheckedModeBanner: false,
    );
  }
}
