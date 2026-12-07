import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/branch.dart';
import 'package:mobile_sales_app/business_logic/models/cluster.dart';
import 'package:mobile_sales_app/business_logic/providers/auth_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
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
        if (mounted) context.go(RouteNames.home);
      } else {
        final msg = authState.error ?? 'Login failed. Please try again.';
        if (mounted) {
          await AppDialogs.showError(
            context: context,
            title: 'Login error',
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
          title: 'Login error',
          message: 'An unexpected error occurred. Please try again.',
        );
      }
    }
  }

  // ── Header (blue area) ──────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      color: AppTheme.primaryBlue,
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.inventory_2, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Distributor Pro',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              Text(
                'Sales & Inventory Management',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withValues(alpha: 0.65),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Section label ───────────────────────────────────────────────
  Widget _sectionLabel(String text) => Padding(
    padding: const EdgeInsets.only(top: 8, bottom: 4),
    child: Row(
      children: [
        Expanded(child: Divider(color: Colors.grey.shade300, height: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade500,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Expanded(child: Divider(color: Colors.grey.shade300, height: 1)),
      ],
    ),
  );

  // ── Form sheet ──────────────────────────────────────────────────
  Widget _buildFormSheet(
    bool isLoading,
    List<Cluster> clusters,
    List<Branch> branches,
    masterDataState,
  ) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.getBackgroundColor(context),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Username
                CustomTextfield(
                  labelText: 'Username',
                  controller: _usernameController,
                  prefixIcon: Icons.person_outline,
                  focusNode: _usernameFocus,
                  onEditingComplete:
                      () => FocusScope.of(context).requestFocus(_passwordFocus),
                ),
                const SizedBox(height: 12),

                // Password
                CustomTextfield(
                  labelText: 'Password',
                  controller: _passwordController,
                  isPassword: true,
                  prefixIcon: Icons.lock_outline,
                  focusNode: _passwordFocus,
                  onEditingComplete: () => FocusScope.of(context).unfocus(),
                ),

                // Location section
                _sectionLabel('LOCATION'),
                // Cluster
                CustomSearchableDropdown<Cluster>(
                  labelText: 'Cluster',
                  prefixIcon: Icons.location_city_outlined,
                  items: clusters,
                  itemToString: (c) => '${c.code} - ${c.description}',
                  value: masterDataState.selectedCluster,
                  isSearchEnabled: true,
                  searchHintText: 'Search clusters...',
                  onChanged:
                      (value) => ref
                          .read(masterDataProvider.notifier)
                          .selectCluster(value),
                ),
                const SizedBox(height: 12),

                // Branch
                CustomSearchableDropdown<Branch>(
                  labelText: 'Branch',
                  prefixIcon: Icons.map_outlined,
                  items: branches,
                  itemToString: (b) => '${b.code} - ${b.name}',
                  value: masterDataState.selectedBranch,
                  isSearchEnabled: true,
                  searchHintText: 'Search branches...',
                  onChanged:
                      (value) => ref
                          .read(masterDataProvider.notifier)
                          .selectBranch(value),
                ),
                const SizedBox(height: 20),

                // Sign in button
                SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: isLoading ? null : _handleLogin,
                    icon:
                        isLoading
                            ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                            : const Icon(Icons.login, size: 20),
                    label: Text(isLoading ? 'Signing in...' : 'Sign in'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryBlue,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: AppTheme.primaryBlue.withValues(
                        alpha: 0.6,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Activate account + help links
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton.icon(
                      onPressed:
                          isLoading
                              ? null
                              : () => context.push(RouteNames.activation),
                      icon: const Icon(Icons.verified_user_outlined, size: 15),
                      label: const Text('Activate account'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppTheme.primaryBlue,
                        textStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                    Container(
                      width: 3,
                      height: 3,
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        shape: BoxShape.circle,
                      ),
                    ),
                    TextButton(
                      onPressed: null,
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.grey,
                        textStyle: const TextStyle(fontSize: 12),
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text('Need help?'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Bottom bar ──────────────────────────────────────────────────
  Widget _buildBottomBar() {
    return Container(
      color: AppTheme.getCardColor(context),
      padding: EdgeInsets.fromLTRB(
        20,
        10,
        20,
        MediaQuery.of(context).padding.bottom + 10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'v1.0.0 · Secure login',
            style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
          ),
          Image.asset(
            'assets/images/soft-master-logo.png',
            width: 80,
            height: 24,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }

  // ── Build ───────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final masterDataState = ref.watch(masterDataProvider);

    return Scaffold(
      backgroundColor: AppTheme.primaryBlue,
      // No AppBar — blue scaffold bg acts as the header bg
      body: SafeArea(
        bottom: false, // bottom bar handles its own safe area
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 18),
            _buildFormSheet(
              authState.isLoggingIn,
              masterDataState.clusters,
              masterDataState.branches,
              masterDataState,
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }
}
