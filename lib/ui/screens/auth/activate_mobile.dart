import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/mobile_activation_provider.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';
import 'package:mobile_sales_app/ui/widgets/custom_button.dart';
import 'package:mobile_sales_app/ui/widgets/custom_sri_lankan_phone_field.dart';
import 'package:mobile_sales_app/ui/widgets/custom_textfield.dart';

class ActivateMobile extends ConsumerStatefulWidget {
  const ActivateMobile({super.key});

  @override
  ConsumerState<ActivateMobile> createState() => _ActivateMobileState();
}

class _ActivateMobileState extends ConsumerState<ActivateMobile> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _fullNameFocusNode = FocusNode();
  final _mobileFocusNode = FocusNode();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(mobileActivationProvider.notifier).loadDeviceInfo(),
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _mobileController.dispose();
    _fullNameFocusNode.dispose();
    _mobileFocusNode.dispose();
    super.dispose();
  }

  Future<void> _activateAccount() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final apiResponse = await ref
        .read(mobileActivationProvider.notifier)
        .activateMobile(
          name: _fullNameController.text.trim(),
          mobileNumber: _mobileController.text.trim(),
        );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (apiResponse == null) {
      AppDialogs.showError(
        context: context,
        title: 'Activation Failed',
        message:
            ref.read(mobileActivationProvider).error ??
            'An error occurred. Please try again.',
      );
      return;
    }

    final status = apiResponse['status'];
    final message = apiResponse['message'] ?? 'Unknown response';

    if (status == 203) {
      AppDialogs.showInfo(
        context: context,
        title: 'Already Activated',
        message: message,
      );
    } else if (status == 200) {
      AppDialogs.showSuccess(
        context: context,
        title: 'Activation Requested',
        message: message,
      );
    } else if (status == 400) {
      AppDialogs.showError(
        context: context,
        title: 'Activation Error',
        message: message,
      );
    } else {
      AppDialogs.showInfo(
        context: context,
        title: 'Activation',
        message: message,
      );
    }
  }

  // ───────────────────────────── UI Pieces ─────────────────────────────

  Widget _buildHeader(dynamic selectedCluster) {
    final primaryColor = AppTheme.getPrimaryColor(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.getCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Client Logo Emblem
              Container(
                width: 48,
                height: 48,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  border: Border.all(color: AppTheme.getBorderColor(context)),
                ),
                child: Image.asset(
                  'assets/images/nelsons_logo_icon.png',
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => Icon(
                    Icons.phone_android_rounded,
                    size: 24,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Activate your device',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Register this handheld for your Nelsons sales account',
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.35,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (selectedCluster != null) ...[
            const SizedBox(height: 12),
            Divider(height: 1, color: AppTheme.getBorderColor(context)),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.hub_outlined, size: 15, color: primaryColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Cluster: ${selectedCluster.code} · ${selectedCluster.description}',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _sectionLabel(String text, IconData icon) {
    final secondaryColor = AppTheme.getSecondaryTextColor(context);
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 12),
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

  Widget _deviceRow(
    IconData icon,
    String label,
    String value, {
    bool isMonospace = false,
  }) {
    final secondaryColor = AppTheme.getSecondaryTextColor(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: secondaryColor),
          const SizedBox(width: 10),
          SizedBox(
            width: 88,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: secondaryColor,
              ),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                fontFamily: isMonospace ? 'monospace' : null,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceCard(String mac, String model) {
    return Container(
      decoration: AppTheme.getCardDecoration(context),
      child: Column(
        children: [
          _deviceRow(
            Icons.memory_outlined,
            'Device ID',
            mac.isNotEmpty ? mac : 'Fetching...',
            isMonospace: true,
          ),
          Divider(height: 1, color: AppTheme.getBorderColor(context)),
          _deviceRow(
            Icons.smartphone_outlined,
            'Device Info',
            model.isNotEmpty ? model : 'Fetching...',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoNote() {
    final primaryColor = AppTheme.getPrimaryColor(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: primaryColor.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: primaryColor.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, color: primaryColor, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Activation Process',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'After submitting your details, please contact your admin to approve this handheld before signing in.',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: AppTheme.getSecondaryTextColor(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterBranding() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mutedColor = AppTheme.getTertiaryTextColor(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton(
          onPressed: () {
            // Navigate to help or contact support
          },
          style: TextButton.styleFrom(
            foregroundColor: AppTheme.getPrimaryColor(context),
            padding: EdgeInsets.zero,
            minimumSize: const Size(0, 36),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'Need help?',
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Powered by',
              style: TextStyle(fontSize: 10.5, color: mutedColor),
            ),
            const SizedBox(width: 6),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isDark ? 8 : 0,
                vertical: isDark ? 4 : 0,
              ),
              decoration: isDark
                  ? BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(8),
                    )
                  : null,
              child: Image.asset(
                'assets/images/soft-master-logo.png',
                width: 80,
                height: 20,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => Text(
                  'SoftMaster',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedCluster = ref.watch(masterDataProvider).selectedCluster;
    final activation = ref.watch(mobileActivationProvider);

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Activate Mobile'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: AppTheme.getBorderColor(context),
          ),
        ),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildHeader(selectedCluster),

                    _sectionLabel('YOUR DETAILS', Icons.badge_outlined),

                    CustomTextfield(
                      labelText: 'Username',
                      hintText: 'Enter your username',
                      controller: _fullNameController,
                      focusNode: _fullNameFocusNode,
                      prefixIcon: Icons.person_outline_rounded,
                      type: TextInputType.name,
                      errorMsg: 'Please enter your username',
                      maxLength: 50,
                      onEditingComplete: () {
                        _mobileFocusNode.requestFocus();
                      },
                    ),
                    const SizedBox(height: 14),

                    CustomSriLankaPhoneField(
                      controller: _mobileController,
                      focusNode: _mobileFocusNode,
                      labelText: 'Mobile Number',
                    ),

                    _sectionLabel('THIS DEVICE', Icons.devices_outlined),

                    _buildDeviceCard(
                      activation.macAddress,
                      activation.phoneModel,
                    ),

                    const SizedBox(height: 24),

                    CustomButton(
                      label: _isLoading ? 'Activating...' : 'Activate Account',
                      onPressed: _isLoading ? null : _activateAccount,
                      backgroundColor: AppTheme.getPrimaryActionColor(context),
                      textColor: Colors.white,
                      fullWidth: true,
                      height: 52,
                      borderRadius: AppTheme.radiusMd,
                      prefixIcon: _isLoading
                          ? null
                          : Icons.check_circle_outline_rounded,
                      isLoading: _isLoading,
                      isDisabled: _isLoading,
                    ),

                    const SizedBox(height: 16),
                    _buildInfoNote(),

                    const SizedBox(height: 20),
                    Divider(height: 1, color: AppTheme.getBorderColor(context)),
                    const SizedBox(height: 10),
                    _buildFooterBranding(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
