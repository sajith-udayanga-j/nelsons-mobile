import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/models/cluster.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/screens/main/cluster_selection_screen.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _OnboardingSlideData {
  final String svgAsset;
  final String badge;
  final String title;
  final String description;
  final Color accentColor;

  const _OnboardingSlideData({
    required this.svgAsset,
    required this.badge,
    required this.title,
    required this.description,
    required this.accentColor,
  });
}

class OnboardingScreen extends StatefulWidget {
  static const String prefKeyCompleted = 'onboarding_completed';

  final bool isReplay;

  const OnboardingScreen({
    super.key,
    this.isReplay = false,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<_OnboardingSlideData> _slides = [
    _OnboardingSlideData(
      svgAsset: 'assets/images/onboarding/route_visits.svg',
      badge: 'ROUTE & VISITS',
      title: 'Smart Route & Customer Visits',
      description:
          'Plan your daily territory routes, locate customers with GPS, and log every store visit effortlessly.',
      accentColor: AppTheme.primaryBlue,
    ),
    _OnboardingSlideData(
      svgAsset: 'assets/images/onboarding/sales_orders.svg',
      badge: 'LIVE STOCK ORDERS',
      title: 'Real-Time Stock & Fast Orders',
      description:
          'Verify live warehouse stock before confirming orders, handle free issues & returns, and sync in seconds.',
      accentColor: Color(0xFF2563EB),
    ),
    _OnboardingSlideData(
      svgAsset: 'assets/images/onboarding/collections_payments.svg',
      badge: 'COLLECTIONS',
      title: 'Cash, Cheques & Arrears Tracking',
      description:
          'Collect cash, multiple cheques, or mixed payments against customer balances with full offline-first reliability.',
      accentColor: AppTheme.successGreen,
    ),
    _OnboardingSlideData(
      svgAsset: 'assets/images/onboarding/thermal_printing.svg',
      badge: 'BLUETOOTH PRINTING',
      title: 'Instant Thermal Receipt Printing',
      description:
          'Connect 58mm or 80mm Bluetooth printers in ESC/POS or Universal PDF Image mode, plus reprint anytime from Print History.',
      accentColor: AppTheme.primaryBlueDark,
    ),
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isCompleting = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    if (_isCompleting) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(OnboardingScreen.prefKeyCompleted, true);
    if (!mounted) return;

    if (widget.isReplay) {
      context.pop();
      return;
    }

    final savedClusterCode = prefs.getString('clusterCode') ?? '';
    if (savedClusterCode.isNotEmpty) {
      context.go(RouteNames.login);
      return;
    }

    setState(() => _isCompleting = true);
    try {
      final container = ProviderScope.containerOf(context, listen: false);
      final notifier = container.read(masterDataProvider.notifier);
      await notifier.fetchClusters();
      if (!mounted) return;

      final clusters = container.read(masterDataProvider).clusters;
      if (clusters.isEmpty) {
        throw Exception('No clusters were returned by the server.');
      }

      setState(() => _isCompleting = false);
      final selectedCluster = await Navigator.of(context).push<Cluster>(
        MaterialPageRoute(
          builder: (_) => ClusterSelectionScreen(clusters: clusters),
        ),
      );
      if (!mounted || selectedCluster == null) return;

      await notifier.setSelectedCluster(selectedCluster);
      if (!mounted) return;
      context.go(RouteNames.login);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isCompleting = false);
      await AppDialogs.showError(
        context: context,
        title: 'Initialization Failed',
        message: e.toString().replaceFirst('Exception: ', ''),
        buttonText: 'Retry',
        onPressed: () {
          Navigator.of(context).pop();
          _completeOnboarding();
        },
      );
    }
  }

  void _nextOrFinish() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    } else {
      _completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentSlide = _slides[_currentPage];
    final isLast = _currentPage == _slides.length - 1;

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              currentSlide.accentColor.withValues(alpha: 0.08),
              AppTheme.getBackgroundColor(context),
              AppTheme.getSurfaceColor(context),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top bar with Skip / Close
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: currentSlide.accentColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${_currentPage + 1} / ${_slides.length}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: currentSlide.accentColor,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _completeOnboarding,
                      child: Text(
                        widget.isReplay ? 'Close' : 'Skip',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Slides PageView
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _slides.length,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Creative SVG Illustration
                          TweenAnimationBuilder<double>(
                            key: ValueKey(index),
                            tween: Tween(begin: 0.92, end: 1.0),
                            duration: const Duration(milliseconds: 420),
                            curve: Curves.easeOutBack,
                            builder: (context, scale, child) {
                              return Transform.scale(scale: scale, child: child);
                            },
                            child: SvgPicture.asset(
                              slide.svgAsset,
                              height: MediaQuery.of(context).size.height * 0.34,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 28),

                          // Feature Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: slide.accentColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              slide.badge,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.0,
                                color: slide.accentColor,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Title
                          Text(
                            slide.title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.getPrimaryTextColor(context),
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Description
                          Text(
                            slide.description,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14.5,
                              color: AppTheme.getSecondaryTextColor(context),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Bottom Indicators + CTA Button
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Column(
                  children: [
                    // Animated pill indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_slides.length, (index) {
                        final active = index == _currentPage;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 260),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 8,
                          width: active ? 26 : 8,
                          decoration: BoxDecoration(
                            color:
                                active
                                    ? currentSlide.accentColor
                                    : AppTheme.getBorderColor(context),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 24),

                    // Primary CTA
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _nextOrFinish,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: currentSlide.accentColor,
                          foregroundColor: Colors.white,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              isLast
                                  ? (widget.isReplay ? 'Done' : 'Get Started')
                                  : 'Next',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              isLast ? Icons.check_circle_outline : Icons.arrow_forward,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
