import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/branch.dart';
import 'package:mobile_sales_app/business_logic/models/cluster.dart';
import 'package:mobile_sales_app/business_logic/providers/auth_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/quick_auth_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/core/services/quick_auth_service.dart';
import 'package:mobile_sales_app/repository/mobile_activation_repository.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/ui/widgets/custom_searchable_dropdown.dart';
import 'package:mobile_sales_app/ui/widgets/custom_textfield.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  final FocusNode _usernameFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  // Direct Quick Unlock & PIN Pad state
  bool _usePasswordLogin = false;
  bool _didAutoTriggerBiometric = false;
  bool _isBiometricPromptOpen = false;
  bool _isVerifyingPin = false;
  String _pinValue = '';
  String? _pinError;

  static const int _pinLength = 6;
  static const double _tabletBreakpoint = 600;
  static const double _desktopBreakpoint = 900;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ensureMasterDataLoaded();
      _maybeAutoTriggerBiometric(ref.read(quickAuthProvider));
    });
  }

  Future<void> _ensureMasterDataLoaded() async {
    if (!mounted) return;
    final masterState = ref.read(masterDataProvider);
    final notifier = ref.read(masterDataProvider.notifier);

    if (masterState.clusters.isEmpty) {
      await notifier.fetchClusters();
    }

    if (!mounted) return;
    final updatedState = ref.read(masterDataProvider);
    if (updatedState.selectedCluster != null && updatedState.branches.isEmpty) {
      await notifier.fetchBranches(updatedState.selectedCluster!.code);
    }
  }

  void _maybeAutoTriggerBiometric(QuickAuthState quickAuth) {
    if (!mounted || _didAutoTriggerBiometric || _usePasswordLogin) return;
    if (quickAuth.canQuickLogin && quickAuth.isBiometricEnabled) {
      _didAutoTriggerBiometric = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_usePasswordLogin) {
          _handleBiometricLogin();
        }
      });
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _usernameFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<String> _getDeviceId() async {
    final repo = MobileActivationRepository();
    return await repo.generateUniqueDeviceId();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    if (_usernameController.text.trim().isEmpty ||
        _passwordController.text.isEmpty) {
      await AppDialogs.showError(
        context: context,
        title: 'Login Error',
        message: 'Please enter your username and password.',
      );
      return;
    }

    _clearFieldFocus();
    AppDialogs.showLoading(context: context, message: 'Signing in...');
    try {
      final macAddress = await _getDeviceId();
      final cluster = ref.read(masterDataProvider).selectedCluster;
      final branch = ref.read(masterDataProvider).selectedBranch;

      await ref
          .read(authProvider.notifier)
          .login(
            macAddress,
            _usernameController.text.trim(),
            _passwordController.text,
            clusterCode: cluster?.code ?? '',
            clusterName: cluster?.description,
            branchCode: branch?.code ?? '',
            branchName: branch?.name,
            branchTelephone: branch?.phoneNumber,
          );

      if (mounted) AppDialogs.hideLoading(context);

      final authState = ref.read(authProvider);
      if (authState.isAuthenticated) {
        await ref
            .read(quickAuthProvider.notifier)
            .saveSessionCredentials(
              QuickAuthCredentials(
                username: _usernameController.text.trim(),
                password: _passwordController.text,
                cluster: cluster?.code ?? '',
                branch: branch?.code ?? '',
              ),
            );
        if (mounted) context.go(RouteNames.home);
      } else {
        final msg = authState.error ?? 'Login failed. Please try again.';
        if (mounted) {
          await AppDialogs.showError(
            context: context,
            title: 'Login Error',
            message: msg,
          );
        }
      }
    } catch (e) {
      Logger().e('Login error: $e');
      if (mounted) {
        AppDialogs.hideLoading(context);
        await AppDialogs.showError(
          context: context,
          title: 'Login Error',
          message: 'An unexpected error occurred. Please try again.',
        );
      }
    }
  }

  Future<void> _performQuickLogin(QuickAuthCredentials creds) async {
    _clearFieldFocus();
    AppDialogs.showLoading(context: context, message: 'Signing in...');
    try {
      final macAddress = await _getDeviceId();
      await ref
          .read(authProvider.notifier)
          .login(
            macAddress,
            creds.username,
            creds.password,
            clusterCode: creds.cluster,
            branchCode: creds.branch,
          );
      if (mounted) AppDialogs.hideLoading(context);
      final authState = ref.read(authProvider);
      if (authState.isAuthenticated) {
        if (mounted) context.go(RouteNames.home);
      } else {
        if (mounted) {
          await AppDialogs.showError(
            context: context,
            title: 'Quick Login Failed',
            message: authState.error ?? 'Please sign in with your password.',
          );
        }
      }
    } catch (e) {
      if (mounted) AppDialogs.hideLoading(context);
      if (mounted) {
        await AppDialogs.showError(
          context: context,
          title: 'Quick Login Error',
          message: e.toString(),
        );
      }
    }
  }

  Future<void> _handleBiometricLogin() async {
    if (_isBiometricPromptOpen) return;
    setState(() {
      _isBiometricPromptOpen = true;
      _pinError = null;
    });
    try {
      final creds = await ref
          .read(quickAuthProvider.notifier)
          .authenticateWithBiometric();
      if (creds != null && mounted) {
        await _performQuickLogin(creds);
      }
    } finally {
      if (mounted) {
        setState(() => _isBiometricPromptOpen = false);
      }
    }
  }

  Future<void> _handlePinDigit(String digit) async {
    if (_isVerifyingPin || _pinValue.length >= _pinLength) return;
    HapticFeedback.lightImpact();

    final nextPin = '$_pinValue$digit';
    setState(() {
      _pinValue = nextPin;
      _pinError = null;
    });

    if (nextPin.length == _pinLength) {
      setState(() => _isVerifyingPin = true);
      final creds = await ref
          .read(quickAuthProvider.notifier)
          .authenticateWithPin(nextPin);
      if (!mounted) return;

      if (creds == null) {
        HapticFeedback.heavyImpact();
        setState(() {
          _isVerifyingPin = false;
          _pinValue = '';
          _pinError = 'Incorrect PIN. Please try again.';
        });
        return;
      }

      setState(() => _isVerifyingPin = false);
      await _performQuickLogin(creds);
    }
  }

  void _handlePinBackspace() {
    if (_isVerifyingPin || _pinValue.isEmpty) return;
    HapticFeedback.selectionClick();
    setState(() {
      _pinValue = _pinValue.substring(0, _pinValue.length - 1);
      _pinError = null;
    });
  }

  void _handlePinClear() {
    if (_isVerifyingPin || _pinValue.isEmpty) return;
    HapticFeedback.selectionClick();
    setState(() {
      _pinValue = '';
      _pinError = null;
    });
  }

  void _switchToPasswordMode() {
    setState(() {
      _usePasswordLogin = true;
      _pinValue = '';
      _pinError = null;
    });
  }

  void _switchToQuickUnlockMode() {
    _clearFieldFocus();
    setState(() {
      _usePasswordLogin = false;
      _pinValue = '';
      _pinError = null;
    });
  }

  void _clearFieldFocus() {
    _usernameFocus.unfocus();
    _passwordFocus.unfocus();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  Future<void> _handleClusterChanged(Cluster? value) async {
    _clearFieldFocus();
    if (value == null) {
      await ref.read(masterDataProvider.notifier).selectCluster(null);
      return;
    }

    AppDialogs.showLoading(context: context, message: 'Loading branches...');
    try {
      await ref.read(masterDataProvider.notifier).selectCluster(value);
    } finally {
      if (mounted) {
        AppDialogs.hideLoading(context);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _clearFieldFocus();
        });
      }
    }

    if (!mounted) return;
    final error = ref.read(masterDataProvider).error;
    if (error != null && error.isNotEmpty) {
      await AppDialogs.showError(
        context: context,
        title: 'Branch Load Error',
        message: error.replaceFirst('Failed to load branches: ', ''),
      );
    }
  }

  // ───────────────────────── Compact Quick Login Bar (Password Mode) ─────────────────────────

  Widget _buildCompactQuickLoginStrip(
    BuildContext context,
    QuickAuthState quickAuthState,
    Color primaryColor,
    Color actionColor,
    bool isLoggingIn,
  ) {
    final location = [
      if (quickAuthState.savedCluster != null &&
          quickAuthState.savedCluster!.isNotEmpty)
        quickAuthState.savedCluster!,
      if (quickAuthState.savedBranch != null &&
          quickAuthState.savedBranch!.isNotEmpty)
        quickAuthState.savedBranch!,
    ].join(' • ');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.getSurfaceColor(context),
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.getBorderColor(context)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: AppTheme.getTonalIconDecoration(
              context,
              primaryColor,
              radius: 9,
            ),
            child: Icon(
              Icons.verified_user_outlined,
              color: primaryColor,
              size: 16,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  quickAuthState.savedUsername ?? 'Saved Account',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
                if (location.isNotEmpty)
                  Text(
                    location,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (quickAuthState.isBiometricEnabled)
            IconButton(
              tooltip: 'Unlock with Fingerprint',
              onPressed: isLoggingIn ? null : _handleBiometricLogin,
              icon: const Icon(Icons.fingerprint_rounded, size: 20),
              style: IconButton.styleFrom(
                backgroundColor: actionColor,
                foregroundColor: Colors.white,
                minimumSize: const Size(36, 36),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          if (quickAuthState.isBiometricEnabled && quickAuthState.isPinEnabled)
            const SizedBox(width: 6),
          if (quickAuthState.isPinEnabled)
            TextButton(
              onPressed: isLoggingIn ? null : _switchToQuickUnlockMode,
              style: TextButton.styleFrom(
                foregroundColor: primaryColor,
                backgroundColor: primaryColor.withValues(alpha: 0.1),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                minimumSize: const Size(0, 36),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Use PIN',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ),
    );
  }

  // ───────────────────────── Dedicated Quick Unlock (Direct PIN / Biometric) ─────────────────────────

  Widget _buildQuickUnlockPanel(
    BuildContext context,
    QuickAuthState quickAuth,
    bool isLoggingIn,
  ) {
    final primary = AppTheme.getPrimaryColor(context);
    final actionColor = AppTheme.getPrimaryActionColor(context);
    final errorColor = AppTheme.getErrorColor(context);
    final username = quickAuth.savedUsername ?? 'User';
    final initials = username.trim().isNotEmpty
        ? username.trim().substring(0, 1).toUpperCase()
        : 'U';
    final location = [
      if (quickAuth.savedCluster != null && quickAuth.savedCluster!.isNotEmpty)
        quickAuth.savedCluster!,
      if (quickAuth.savedBranch != null && quickAuth.savedBranch!.isNotEmpty)
        quickAuth.savedBranch!,
    ].join(' • ');

    final hasPin = quickAuth.isPinEnabled;
    final hasBio = quickAuth.isBiometricEnabled;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Saved Account Identity Header
        Container(
          width: 54,
          height: 54,
          decoration: AppTheme.getTonalIconDecoration(
            context,
            primary,
            radius: 18,
          ),
          child: Center(
            child: Text(
              initials,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: primary,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Welcome back, $username',
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
            color: AppTheme.getPrimaryTextColor(context),
          ),
        ),
        if (location.isNotEmpty) ...[
          const SizedBox(height: 3),
          Text(
            location,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ),
        ],

        if (hasPin) ...[
          const SizedBox(height: 20),
          Text(
            _isVerifyingPin ? 'Verifying PIN...' : 'Enter your 6-digit PIN',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ),
          const SizedBox(height: 14),

          // 6 Animated PIN Indicator Dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_pinLength, (index) {
              final filled = index < _pinValue.length;
              final hasErr = _pinError != null;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 140),
                margin: const EdgeInsets.symmetric(horizontal: 7),
                width: filled ? 15 : 14,
                height: filled ? 15 : 14,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: hasErr
                      ? errorColor.withValues(alpha: 0.2)
                      : filled
                      ? primary
                      : Colors.transparent,
                  border: Border.all(
                    color: hasErr
                        ? errorColor
                        : filled
                        ? primary
                        : AppTheme.getBorderColor(context),
                    width: filled ? 2 : 1.6,
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 10),

          // Fixed-height error / status slot so keypad never jumps
          SizedBox(
            height: 20,
            child: Center(
              child: _pinError != null
                  ? Text(
                      _pinError!,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: errorColor,
                      ),
                    )
                  : _isVerifyingPin
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: primary,
                      ),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 10),

          // Banking-Grade 3x4 Numeric Keypad
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 290),
            child: Column(
              children: [
                _buildKeypadRow(const ['1', '2', '3'], isLoggingIn),
                const SizedBox(height: 10),
                _buildKeypadRow(const ['4', '5', '6'], isLoggingIn),
                const SizedBox(height: 10),
                _buildKeypadRow(const ['7', '8', '9'], isLoggingIn),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Bottom-Left: Biometric quick-trigger OR Clear
                    hasBio
                        ? _buildActionKeypadButton(
                            icon: Icons.fingerprint_rounded,
                            tooltip: 'Unlock with Biometrics',
                            color: primary,
                            isTonal: true,
                            onTap: isLoggingIn ? null : _handleBiometricLogin,
                          )
                        : _buildActionKeypadButton(
                            label: 'Clear',
                            color: AppTheme.getSecondaryTextColor(context),
                            onTap: (isLoggingIn || _pinValue.isEmpty)
                                ? null
                                : _handlePinClear,
                          ),
                    _buildDigitKeypadButton('0', isLoggingIn),
                    // Bottom-Right: Backspace
                    _buildActionKeypadButton(
                      icon: Icons.backspace_outlined,
                      tooltip: 'Delete digit',
                      color: AppTheme.getPrimaryTextColor(context),
                      onTap: (isLoggingIn || _pinValue.isEmpty)
                          ? null
                          : _handlePinBackspace,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ] else if (hasBio) ...[
          // Biometric-Only Direct Unlock Panel
          const SizedBox(height: 28),
          Material(
            color: Colors.transparent,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: isLoggingIn ? null : _handleBiometricLogin,
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primary.withValues(alpha: 0.1),
                  border: Border.all(
                    color: primary.withValues(alpha: 0.35),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.fingerprint_rounded,
                    size: 46,
                    color: primary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _isBiometricPromptOpen
                ? 'Waiting for biometric verification...'
                : 'Tap to unlock with Fingerprint / Face ID',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: isLoggingIn ? null : _handleBiometricLogin,
              icon: const Icon(Icons.fingerprint_rounded, size: 20),
              label: const Text(
                'Unlock Now',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: actionColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
              ),
            ),
          ),
        ],

        const SizedBox(height: 18),
        TextButton.icon(
          onPressed: isLoggingIn ? null : _switchToPasswordMode,
          icon: const Icon(Icons.password_rounded, size: 17),
          label: const Text('Sign in with Password'),
          style: TextButton.styleFrom(
            foregroundColor: primary,
            textStyle: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKeypadRow(List<String> digits, bool isLoggingIn) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: digits
          .map((digit) => _buildDigitKeypadButton(digit, isLoggingIn))
          .toList(),
    );
  }

  Widget _buildDigitKeypadButton(String digit, bool isLoggingIn) {
    return SizedBox(
      width: 68,
      height: 58,
      child: Material(
        color: AppTheme.getSurfaceColor(context),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: (isLoggingIn || _isVerifyingPin)
              ? null
              : () => _handlePinDigit(digit),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.getBorderColor(context)),
            ),
            child: Center(
              child: Text(
                digit,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: AppTheme.getPrimaryTextColor(context),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionKeypadButton({
    IconData? icon,
    String? label,
    String? tooltip,
    required Color color,
    bool isTonal = false,
    VoidCallback? onTap,
  }) {
    final btn = SizedBox(
      width: 68,
      height: 58,
      child: Material(
        color: isTonal ? color.withValues(alpha: 0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Center(
            child: icon != null
                ? Icon(
                    icon,
                    size: isTonal ? 26 : 22,
                    color: onTap == null
                        ? color.withValues(alpha: 0.35)
                        : color,
                  )
                : Text(
                    label ?? '',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: onTap == null
                          ? color.withValues(alpha: 0.35)
                          : color,
                    ),
                  ),
          ),
        ),
      ),
    );

    return tooltip != null ? Tooltip(message: tooltip, child: btn) : btn;
  }

  // ───────────────────────── Brand & Shared UI Blocks ─────────────────────────

  Widget _brandBackdrop({required Widget child}) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.primaryBlueDark, AppTheme.primaryBlue],
        ),
      ),
      child: child,
    );
  }

  /// Client Logo Emblem using assets/images/nelsons_logo_icon.png
  Widget _buildClientLogoEmblem({double size = 48}) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
      ),
      child: Image.asset(
        'assets/images/nelsons_logo_icon.png',
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => const Center(
          child: Text(
            'N',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: AppTheme.primaryBlue,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBrandHeader({bool centered = false}) {
    return Row(
      mainAxisSize: centered ? MainAxisSize.min : MainAxisSize.max,
      mainAxisAlignment: centered
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      children: [
        _buildClientLogoEmblem(size: 48),
        const SizedBox(width: 14),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Nelsons',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Mobile Sales & Distribution',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.78),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureRow(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: Icon(icon, color: Colors.white, size: 19),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: Colors.white.withValues(alpha: 0.75),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text, IconData icon) {
    final secondaryColor = AppTheme.getSecondaryTextColor(context);
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 15, color: secondaryColor),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: secondaryColor,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Divider(color: AppTheme.getBorderColor(context), height: 1),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveAuthBody({
    required bool isLoggingIn,
    required MasterDataState masterDataState,
    required QuickAuthState quickAuthState,
  }) {
    final showDirectQuickUnlock =
        quickAuthState.canQuickLogin && !_usePasswordLogin;

    if (showDirectQuickUnlock) {
      return _buildQuickUnlockPanel(context, quickAuthState, isLoggingIn);
    }

    return _buildFormFields(
      isLoggingIn: isLoggingIn,
      masterDataState: masterDataState,
      quickAuthState: quickAuthState,
    );
  }

  Widget _buildFormFields({
    required bool isLoggingIn,
    required MasterDataState masterDataState,
    required QuickAuthState quickAuthState,
  }) {
    final clusters = masterDataState.clusters;
    final branches = masterDataState.branches;
    final isLoadingBranches =
        masterDataState.isLoading &&
        masterDataState.selectedCluster != null &&
        branches.isEmpty;

    final primaryColor = AppTheme.getPrimaryColor(context);
    final actionColor = AppTheme.getPrimaryActionColor(context);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (quickAuthState.canQuickLogin) ...[
            _buildCompactQuickLoginStrip(
              context,
              quickAuthState,
              primaryColor,
              actionColor,
              isLoggingIn,
            ),
            const SizedBox(height: 16),
          ],
          Text(
            'Welcome back',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
              color: AppTheme.getPrimaryTextColor(context),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Sign in with your route credentials to continue',
            style: TextStyle(
              fontSize: 13,
              color: AppTheme.getSecondaryTextColor(context),
            ),
          ),
          const SizedBox(height: 20),

          CustomTextfield(
            labelText: 'Username',
            hintText: 'Enter your username',
            controller: _usernameController,
            prefixIcon: Icons.person_outline_rounded,
            focusNode: _usernameFocus,
            onEditingComplete: () =>
                FocusScope.of(context).requestFocus(_passwordFocus),
          ),
          const SizedBox(height: 14),

          CustomTextfield(
            labelText: 'Password',
            hintText: 'Enter your password',
            controller: _passwordController,
            isPassword: true,
            prefixIcon: Icons.lock_outline_rounded,
            focusNode: _passwordFocus,
            onEditingComplete: () {
              FocusScope.of(context).unfocus();
              if (!isLoggingIn) _handleLogin();
            },
          ),

          _sectionLabel('WORK LOCATION', Icons.place_outlined),

          CustomSearchableDropdown<Cluster>(
            labelText: 'Cluster',
            hintText: 'Select cluster',
            prefixIcon: Icons.location_city_outlined,
            items: clusters,
            itemToString: (c) => '${c.code} - ${c.description}',
            value: masterDataState.selectedCluster,
            isSearchEnabled: true,
            searchHintText: 'Search clusters...',
            onChanged: _handleClusterChanged,
          ),
          const SizedBox(height: 14),

          CustomSearchableDropdown<Branch>(
            labelText: isLoadingBranches ? 'Branch (Loading...)' : 'Branch',
            hintText: 'Select branch',
            prefixIcon: Icons.map_outlined,
            items: branches,
            itemToString: (b) => '${b.code} - ${b.name}',
            value: masterDataState.selectedBranch,
            isSearchEnabled: true,
            searchHintText: 'Search branches...',
            onChanged: (value) {
              _clearFieldFocus();
              ref.read(masterDataProvider.notifier).selectBranch(value);
            },
          ),
          const SizedBox(height: 22),

          // Primary Sign-in CTA
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: isLoggingIn ? null : _handleLogin,
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: actionColor,
                foregroundColor: Colors.white,
                disabledBackgroundColor: actionColor.withValues(alpha: 0.6),
                disabledForegroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
                textStyle: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: isLoggingIn
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Sign In'),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward_rounded, size: 19),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 10),

          // Secondary activation link
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'First time on this device?',
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.getSecondaryTextColor(context),
                ),
              ),
              TextButton(
                onPressed: isLoggingIn
                    ? null
                    : () => context.push(RouteNames.activation),
                style: TextButton.styleFrom(
                  foregroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  minimumSize: const Size(0, 40),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  textStyle: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: const Text('Activate Device'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Larger, clearly visible SoftMaster powered-by footer for Light & Dark themes
  Widget _buildFooterBranding() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mutedColor = AppTheme.getTertiaryTextColor(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Powered by',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
            color: mutedColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isDark ? 14 : 8,
            vertical: isDark ? 7 : 2,
          ),
          decoration: isDark
              ? BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(10),
                )
              : null,
          child: Image.asset(
            'assets/images/soft-master-logo.png',
            height: 34,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => Text(
              'SoftMaster',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.2,
                color: isDark
                    ? AppTheme.primaryBlue
                    : AppTheme.getPrimaryTextColor(context),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _card({required Widget child, double maxWidth = 480}) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppTheme.getCardColor(context),
          borderRadius: BorderRadius.circular(AppTheme.radiusDialog),
          border: Border.all(color: AppTheme.getBorderColor(context)),
        ),
        child: child,
      ),
    );
  }

  // ───────────────────────────── Responsive Layouts ─────────────────────────────

  Widget _buildMobileLayout(
    bool isLoggingIn,
    MasterDataState masterDataState,
    QuickAuthState quickAuthState,
  ) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return _brandBackdrop(
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  20,
                  keyboardOpen ? 10 : 18,
                  20,
                  keyboardOpen ? 14 : 22,
                ),
                child: _buildBrandHeader(),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppTheme.getBackgroundColor(context),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppTheme.radiusSheet),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppTheme.radiusSheet),
                  ),
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 18),
                    child: Column(
                      children: [
                        _buildActiveAuthBody(
                          isLoggingIn: isLoggingIn,
                          masterDataState: masterDataState,
                          quickAuthState: quickAuthState,
                        ),
                        const SizedBox(height: 22),
                        Divider(
                          height: 1,
                          color: AppTheme.getBorderColor(context),
                        ),
                        const SizedBox(height: 14),
                        _buildFooterBranding(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabletPortraitLayout(
    bool isLoggingIn,
    MasterDataState masterDataState,
    QuickAuthState quickAuthState,
  ) {
    return _brandBackdrop(
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildBrandHeader(centered: true),
                const SizedBox(height: 26),
                _card(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildActiveAuthBody(
                        isLoggingIn: isLoggingIn,
                        masterDataState: masterDataState,
                        quickAuthState: quickAuthState,
                      ),
                      const SizedBox(height: 22),
                      Divider(
                        height: 1,
                        color: AppTheme.getBorderColor(context),
                      ),
                      const SizedBox(height: 14),
                      _buildFooterBranding(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabletLandscapeLayout(
    bool isLoggingIn,
    MasterDataState masterDataState,
    QuickAuthState quickAuthState,
    bool isShort,
  ) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: _brandBackdrop(
            child: SafeArea(
              right: false,
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 48,
                    vertical: isShort ? 20 : 40,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildBrandHeader(),
                        SizedBox(height: isShort ? 20 : 40),
                        Text(
                          'Empowering your\nfield sales team',
                          style: TextStyle(
                            fontSize: isShort ? 26 : 34,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            height: 1.2,
                            letterSpacing: -0.5,
                          ),
                        ),
                        if (!isShort) ...[
                          const SizedBox(height: 30),
                          _buildFeatureRow(
                            Icons.inventory_2_outlined,
                            'Real-time stock verification',
                            'Check live stock availability before confirming orders.',
                          ),
                          _buildFeatureRow(
                            Icons.receipt_long_outlined,
                            'Fast order capture & collections',
                            'Record outlet orders and payments in a few taps.',
                          ),
                          _buildFeatureRow(
                            Icons.print_outlined,
                            'Instant Bluetooth receipts',
                            'Print thermal receipts on the spot at every outlet.',
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 4,
          child: Container(
            color: AppTheme.getBackgroundColor(context),
            child: SafeArea(
              left: false,
              child: Center(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 28,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildActiveAuthBody(
                          isLoggingIn: isLoggingIn,
                          masterDataState: masterDataState,
                          quickAuthState: quickAuthState,
                        ),
                        const SizedBox(height: 24),
                        Divider(
                          height: 1,
                          color: AppTheme.getBorderColor(context),
                        ),
                        const SizedBox(height: 14),
                        _buildFooterBranding(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final masterDataState = ref.watch(masterDataProvider);
    final quickAuthState = ref.watch(quickAuthProvider);

    ref.listen<QuickAuthState>(quickAuthProvider, (previous, next) {
      _maybeAutoTriggerBiometric(next);
    });

    return Scaffold(
      backgroundColor: AppTheme.primaryBlueDark,
      resizeToAvoidBottomInset: true,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= _desktopBreakpoint) {
            return _buildTabletLandscapeLayout(
              authState.isLoggingIn,
              masterDataState,
              quickAuthState,
              constraints.maxHeight < 560,
            );
          }
          if (constraints.maxWidth >= _tabletBreakpoint) {
            return _buildTabletPortraitLayout(
              authState.isLoggingIn,
              masterDataState,
              quickAuthState,
            );
          }
          return _buildMobileLayout(
            authState.isLoggingIn,
            masterDataState,
            quickAuthState,
          );
        },
      ),
    );
  }
}
