import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/auth_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/business_logic/models/cluster.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/ui/screens/main/cluster_selection_screen.dart';
import 'package:mobile_sales_app/ui/screens/main/onboarding_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
    // _navigateToLogin();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_initialized) {
        _initialized = true;
        _initAsync();
      }
    });
  }

  // Future<void> _initAsync() async {
  //   await _initializeDatabase();
  //   await ref.read(masterDataProvider.notifier).fetchClusters();
  //   await ref.read(masterDataProvider.notifier).fetchRoots();
  //   // await ref.read(authProvider.notifier).checkAuthState();
  // }

  Future<void> _initAsync() async {
    if (!mounted) return;

    try {
      await _initializeDatabase();
      if (!mounted) return;

      // Avoid redundant auth check if AuthNotifier constructor already completed it
      if (ref.read(authProvider).isInitializing) {
        await ref.read(authProvider.notifier).checkAuthState();
      }
      if (!mounted) return;

      final isAuthenticated = ref.read(authProvider).isAuthenticated;
      Cluster? selectedCluster;

      if (isAuthenticated) {
        final prefs = await SharedPreferences.getInstance();
        final username = prefs.getString('username') ?? '';
        final db = ref.read(appDatabaseProvider);
        final userLogin =
            username.isEmpty ? null : await db.getCurrentUserLogin(username);
        final clusterCode =
            userLogin?.cluster ?? prefs.getString('clusterCode') ?? '';

        if (clusterCode.isEmpty) {
          throw Exception('Saved cluster details were not found.');
        }

        selectedCluster = Cluster(code: clusterCode, description: clusterCode);
        final notifier = ref.read(masterDataProvider.notifier);
        notifier.setSelectedCluster(selectedCluster);

        // Only download roots when local DB has none cached; users can refresh
        // manually later from the Downloads screen.
        final localRootsCount = await db.getRootsCount();
        if (localRootsCount == 0) {
          try {
            await notifier.fetchRootsAndSave(
              db,
              clusterCode: selectedCluster.code,
            );
          } catch (e) {
            debugPrint('Error fetching roots: $e');
            throw Exception(
              'Failed to load master data. Please check your connection.',
            );
          }
        }
      } else {
        final prefs = await SharedPreferences.getInstance();
        final onboardingCompleted =
            prefs.getBool(OnboardingScreen.prefKeyCompleted) ?? false;

        // First-time launch: show Onboarding before Cluster Selection / Login.
        if (!onboardingCompleted) {
          if (mounted) {
            context.go(RouteNames.onboarding);
          }
          return;
        }

        // Restore previously saved cluster if available so logout/restart
        // goes straight to LoginScreen without re-prompting or fetching routes.
        final savedClusterCode = prefs.getString('clusterCode') ?? '';
        final savedClusterDesc =
            prefs.getString('clusterDescription') ?? savedClusterCode;

        if (savedClusterCode.isNotEmpty) {
          selectedCluster = Cluster(
            code: savedClusterCode,
            description: savedClusterDesc,
          );
          ref
              .read(masterDataProvider.notifier)
              .setSelectedCluster(selectedCluster);
        } else {
          try {
            await ref.read(masterDataProvider.notifier).fetchClusters();
          } catch (e) {
            debugPrint('Error fetching clusters: $e');
            throw Exception(
              'Failed to load clusters. Please check your connection.',
            );
          }

          if (!mounted) return;

          final clusters = ref.read(masterDataProvider).clusters;
          if (clusters.isEmpty) {
            throw Exception('No clusters were returned by the server.');
          }

          if (!mounted) return;
          selectedCluster = await Navigator.of(context).push<Cluster>(
            MaterialPageRoute(
              builder: (_) => ClusterSelectionScreen(clusters: clusters),
            ),
          );
          if (!mounted || selectedCluster == null) return;

          ref
              .read(masterDataProvider.notifier)
              .setSelectedCluster(selectedCluster);
        }
      }

      // If everything succeeds, navigate
      if (mounted) {
        final isAuth = ref.read(authProvider).isAuthenticated;
        if (isAuth) {
          context.go(RouteNames.home);
        } else {
          final prefs = await SharedPreferences.getInstance();
          final onboardingCompleted =
              prefs.getBool(OnboardingScreen.prefKeyCompleted) ?? false;
          if (!mounted) return;
          context.go(
            onboardingCompleted ? RouteNames.login : RouteNames.onboarding,
          );
        }
      }
    } catch (e) {
      if (mounted) {
        AppDialogs.showError(
          context: context,
          title: 'Initialization Failed',
          message: e.toString().replaceAll('Exception: ', ''),
          buttonText: 'Retry',
          onPressed: () {
            Navigator.of(context).pop(); // Close dialog
            _initAsync(); // Retry
          },
        );
      }
    }
  }

  Future<void> _initializeDatabase() async {
    // final db = ref.read(appDatabaseProvider);
    ref.read(appDatabaseProvider);
  }

  void _initializeAnimations() {
    // Fade animation
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    // Slide animation for content
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.decelerate),
    );
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (mounted) _fadeController.forward();

    await Future.delayed(const Duration(milliseconds: 300));
    if (mounted) _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.primaryBlue, AppTheme.primaryBlueDark],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top section with logo and branding
              Expanded(
                flex: 2,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Professional logo container
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.business_center,
                            size: 50,
                            color: AppTheme.primaryBlue,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // App name
                        const Text(
                          'Distributor Pro',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Professional subtitle
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Sales & Distribution Management',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Middle section with features
              Expanded(
                flex: 1,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildFeatureItem(
                          icon: Icons.inventory_2_outlined,
                          label: 'Inventory',
                        ),
                        _buildFeatureItem(
                          icon: Icons.trending_up,
                          label: 'Sales',
                        ),
                        _buildFeatureItem(
                          icon: Icons.people_outline,
                          label: 'Customers',
                        ),
                        _buildFeatureItem(
                          icon: Icons.analytics_outlined,
                          label: 'Reports',
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Bottom section with loading and car animation
              Expanded(
                flex: 1,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Car loading animation
                      SizedBox(
                        height: 100,
                        child: Lottie.asset(
                          'assets/animations/Loading_car.json',
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Loading indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Initializing System...',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Footer
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      Text(
                        'For Sales Representatives',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Version 1.0.0',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                          fontSize: 10,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem({required IconData icon, required String label}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
