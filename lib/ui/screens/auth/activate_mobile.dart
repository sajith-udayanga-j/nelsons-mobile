import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
    Future.microtask(() => ref.read(mobileActivationProvider.notifier).loadDeviceInfo());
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
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final apiResponse = await ref.read(mobileActivationProvider.notifier).activateMobile(
        name: _fullNameController.text.trim(),
        mobileNumber: _mobileController.text.trim(),
      );

      if (!mounted) return;
      setState(() => _isLoading = false);

      if (apiResponse == null) {
        AppDialogs.showError(
          context: context,
          title: 'Activation Failed',
          message: ref.read(mobileActivationProvider).error ?? 'An error occurred. Please try again.',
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Activate Mobile'),
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.backgroundWhite,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 32),

                // Header Section
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryBlue.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.phone_android,
                          size: 48,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Activate Your Account',
                        style: Theme.of(
                          context,
                        ).textTheme.headlineMedium?.copyWith(
                          color: AppTheme.getPrimaryTextColor(context),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Enter your details to activate your mobile sales account',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 48),

                // Full Name Field
                CustomTextfield(
                  labelText: 'Full Name',
                  hintText: 'Enter your full name',
                  controller: _fullNameController,
                  focusNode: _fullNameFocusNode,
                  prefixIcon: Icons.person_outline,
                  type: TextInputType.name,
                  errorMsg: 'Please enter your full name',
                  maxLength: 50,
                  onEditingComplete: () {
                    _mobileFocusNode.requestFocus();
                  },
                ),

                const SizedBox(height: 24),

                // Mobile Number Field
                // CustomTextfield(
                //   labelText: 'Mobile Number',
                //   hintText: 'Enter your mobile number',
                //   controller: _mobileController,
                //   focusNode: _mobileFocusNode,
                //   prefixIcon: Icons.phone_outlined,
                //   type: TextInputType.phone,
                //   errorMsg: 'Please enter a valid mobile number',
                //   maxLength: 15,
                //   englishOnly: false, // Allow numbers and special characters
                //   onEditingComplete: () {
                //     _mobileFocusNode.unfocus();
                //   },
                // ),

                // Phone no field
                CustomSriLankaPhoneField(
                  controller: _mobileController,
                  labelText: 'Mobile Number',
                ),

                const SizedBox(height: 24),

                // MAC Address Field (Read-only)
                CustomTextfield(
                  labelText: 'Device MAC Address',
                  hintText: 'Auto-detected',
                  controller: TextEditingController(
                    text: ref.watch(mobileActivationProvider).macAddress.isNotEmpty
                      ? ref.watch(mobileActivationProvider).macAddress
                      : 'Fetching...',
                  ),
                  isEnable: false,
                  prefixIcon: Icons.memory_outlined,
                  type: TextInputType.text,
                ),

                // Device Info Field (Read-only)
                const SizedBox(height: 24),
                CustomTextfield(
                  labelText: 'Device Info',
                  hintText: 'Auto-detected',
                  controller: TextEditingController(
                    text: ref.watch(mobileActivationProvider).phoneModel.isNotEmpty
                      ? ref.watch(mobileActivationProvider).phoneModel
                      : 'Fetching...',
                  ),
                  isEnable: false,
                  prefixIcon: Icons.info_outline,
                  type: TextInputType.text,
                ),

                const SizedBox(height: 40),

                // Activation Button
                CustomButton(
                  label: _isLoading ? 'Activating...' : 'Activate Account',
                  onPressed: _isLoading ? null : _activateAccount,
                  backgroundColor: AppTheme.primaryBlue,
                  textColor: AppTheme.backgroundWhite,
                  fullWidth: true,
                  height: 52,
                  borderRadius: 12,
                  prefixIcon: _isLoading ? null : Icons.check_circle_outline,
                  isDisabled: _isLoading,
                ),

                const SizedBox(height: 24),

                // Info Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.primaryBlue.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: AppTheme.primaryBlue,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Activation Process',
                              style: Theme.of(
                                context,
                              ).textTheme.titleSmall?.copyWith(
                                color: AppTheme.primaryBlue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                                'After submitting your details, please contact your admin to complete activation, or wait for the admin to contact you.',
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Help Section
                Center(
                  child: TextButton(
                    onPressed: () {
                      // Navigate to help or contact support
                    },
                    child: Text(
                      'Need help? Contact Support',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.primaryBlue,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline,
                      ),
                    ),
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
