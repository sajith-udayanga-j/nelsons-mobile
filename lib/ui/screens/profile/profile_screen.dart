// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:mobile_sales_app/business_logic/providers/user_data_provider.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';
// import 'package:mobile_sales_app/ui/widgets/custom_textfield.dart';

// class ProfileScreen extends ConsumerWidget {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final userDataAsync = ref.watch(userDataProvider);

//     return Scaffold(
//       backgroundColor: AppTheme.getBackgroundColor(context),
//       appBar: AppBar(
//         title: const Text('Profile'),
//         backgroundColor: AppTheme.primaryBlue,
//         foregroundColor: Colors.white,
//         elevation: 0,
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: AppTheme.primaryGradient,
//           ),
//         ),
//       ),
//       body: userDataAsync.when(
//         data: (userData) => userData != null
//             ? _buildProfileContent(context, userData)
//             : _buildNoDataContent(context),
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (error, _) => _buildErrorContent(context, error),
//       ),
//     );
//   }

//   Widget _buildProfileContent(BuildContext context, userData) {
//     final usernameController = TextEditingController(text: userData.userName ?? '');
//     final macController = TextEditingController(text: userData.macAddress ?? '');

//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           // Profile Header with gradient background
//           Container(
//             width: double.infinity,
//             decoration: BoxDecoration(
//               gradient: AppTheme.primaryGradient,
//               borderRadius: const BorderRadius.only(
//                 bottomLeft: Radius.circular(32),
//                 bottomRight: Radius.circular(32),
//               ),
//             ),
//             child: SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
//                 child: Column(
//                   children: [
//                     // Profile Avatar with animation effect
//                     Hero(
//                       tag: 'profile_avatar',
//                       child: Container(
//                         width: 120,
//                         height: 120,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Colors.white,
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withValues(alpha: 0.2),
//                               blurRadius: 20,
//                               offset: const Offset(0, 8),
//                             ),
//                           ],
//                         ),
//                         child: Icon(
//                           Icons.person,
//                           size: 60,
//                           color: AppTheme.primaryBlue,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 16),

//                     // Welcome text
//                     Text(
//                       'Welcome Back',
//                       style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                         color: Colors.white.withValues(alpha: 0.9),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 8),

//                     // Username display
//                     Text(
//                       userData.userName ?? 'User',
//                       style: Theme.of(context).textTheme.headlineMedium?.copyWith(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 8),

//                     // App subtitle
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withValues(alpha: 0.2),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                           color: Colors.white.withValues(alpha: 0.3),
//                         ),
//                       ),
//                       child: Text(
//                         'Mobile Sales Application',
//                         style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                           color: Colors.white,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),

//           const SizedBox(height: 32),

//           // Profile Information Card
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24),
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(24),
//               decoration: AppTheme.getBusinessCardDecoration(context),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Section Header
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           color: AppTheme.primaryBlue.withValues(alpha: 0.1),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Icon(
//                           Icons.account_circle,
//                           color: AppTheme.primaryBlue,
//                           size: 24,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Text(
//                         'Account Information',
//                         style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                           fontWeight: FontWeight.bold,
//                           color: AppTheme.getPrimaryTextColor(context),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 24),

//                   // Username Field
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Username',
//                         style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                           color: AppTheme.getSecondaryTextColor(context),
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       CustomTextfield(
//                         controller: usernameController,
//                         isEnable: false,
//                         prefixIcon: Icons.person,
//                         labelText: '',
//                         hintText: 'Username',
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),

//                   // MAC Address Field
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Device Identifier (MAC Address)',
//                         style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                           color: AppTheme.getSecondaryTextColor(context),
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       CustomTextfield(
//                         controller: macController,
//                         isEnable: false,
//                         prefixIcon: Icons.router,
//                         labelText: '',
//                         hintText: 'MAC Address',
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           const SizedBox(height: 24),

//           // Additional Information Card
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24),
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(24),
//               decoration: AppTheme.getBusinessCardDecoration(context),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           color: AppTheme.successGreen.withValues(alpha: 0.1),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Icon(
//                           Icons.info_outline,
//                           color: AppTheme.successGreen,
//                           size: 24,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Text(
//                         'About This Profile',
//                         style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                           color: AppTheme.getPrimaryTextColor(context),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 16),

//                   // Information rows
//                   _buildInfoRow(
//                     context,
//                     Icons.security,
//                     'Authentication',
//                     'Your username is used for secure login authentication.',
//                   ),
//                   const SizedBox(height: 12),
//                   _buildInfoRow(
//                     context,
//                     Icons.fingerprint,
//                     'Device Identification',
//                     'MAC address uniquely identifies this device for security purposes.',
//                   ),
//                   const SizedBox(height: 12),
//                   _buildInfoRow(
//                     context,
//                     Icons.shield,
//                     'Privacy & Security',
//                     'Your information is encrypted and stored securely on this device.',
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           const SizedBox(height: 40),
//         ],
//       ),
//     );
//   }

//   Widget _buildInfoRow(BuildContext context, IconData icon, String title, String description) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: AppTheme.primaryBlue.withValues(alpha: 0.1),
//             borderRadius: BorderRadius.circular(6),
//           ),
//           child: Icon(
//             icon,
//             size: 16,
//             color: AppTheme.primaryBlue,
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: Theme.of(context).textTheme.labelMedium?.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: AppTheme.getPrimaryTextColor(context),
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 description,
//                 style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                   color: AppTheme.getSecondaryTextColor(context),
//                   height: 1.4,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildNoDataContent(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(32),
//             decoration: BoxDecoration(
//               color: AppTheme.getSecondaryTextColor(context).withValues(alpha: 0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(
//               Icons.person_off,
//               color: AppTheme.getSecondaryTextColor(context),
//               size: 64,
//             ),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             'No User Data Available',
//             style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//               fontWeight: FontWeight.bold,
//               color: AppTheme.getPrimaryTextColor(context),
//             ),
//           ),
//           const SizedBox(height: 12),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 48),
//             child: Text(
//               'Please log in to view your profile information and access the application features.',
//               style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                 color: AppTheme.getSecondaryTextColor(context),
//                 height: 1.5,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildErrorContent(BuildContext context, Object error) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(32),
//               decoration: BoxDecoration(
//                 color: AppTheme.errorRed.withValues(alpha: 0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.error_outline,
//                 color: AppTheme.errorRed,
//                 size: 64,
//               ),
//             ),
//             const SizedBox(height: 24),
//             Text(
//               'Failed to Load Profile',
//               style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                 fontWeight: FontWeight.bold,
//                 color: AppTheme.getPrimaryTextColor(context),
//               ),
//             ),
//             const SizedBox(height: 12),
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: AppTheme.errorRed.withValues(alpha: 0.1),
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(
//                   color: AppTheme.errorRed.withValues(alpha: 0.3),
//                 ),
//               ),
//               child: Text(
//                 'Error: $error',
//                 style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                   color: AppTheme.errorRed,
//                   fontFamily: 'monospace',
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/user_data_provider.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  String _getInitials(String? name) {
    final trimmed = (name ?? '').trim();
    if (trimmed.isEmpty) return '';
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return trimmed.substring(0, trimmed.length >= 2 ? 2 : 1).toUpperCase();
  }

  Future<void> _copyToClipboard(
    BuildContext context,
    String label,
    String value,
  ) async {
    if (value.trim().isEmpty) return;
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userDataAsync = ref.watch(userDataProvider);

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Profile'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: AppTheme.getBorderColor(context),
          ),
        ),
      ),
      body: userDataAsync.when(
        data: (userData) => userData != null
            ? _buildProfileContent(context, userData)
            : _buildNoDataContent(context),
        loading: () => Center(
          child: CircularProgressIndicator(
            color: AppTheme.getPrimaryColor(context),
          ),
        ),
        error: (error, _) => _buildErrorContent(context, ref, error),
      ),
    );
  }

  Widget _buildProfileContent(BuildContext context, dynamic userData) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final successColor = AppTheme.getSuccessColor(context);
    final textPrimary = AppTheme.getPrimaryTextColor(context);
    final textSecondary = AppTheme.getSecondaryTextColor(context);
    final borderColor = AppTheme.getBorderColor(context);

    final String userName = (userData.userName ?? 'User').toString();
    final String macAddress = (userData.macAddress ?? 'Not assigned')
        .toString();
    final String initials = _getInitials(userName);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Clean Identity Header Card (matches AppDrawer avatar language)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppTheme.getCardDecoration(context),
            child: Row(
              children: [
                Hero(
                  tag: 'profile_avatar',
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: AppTheme.getTonalIconDecoration(
                      context,
                      primaryColor,
                      radius: 20,
                    ),
                    alignment: Alignment.center,
                    child: initials.isNotEmpty
                        ? Text(
                            initials,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: primaryColor,
                              letterSpacing: -0.5,
                            ),
                          )
                        : Icon(
                            Icons.person_rounded,
                            size: 30,
                            color: primaryColor,
                          ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          color: textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Mobile Sales App · Active Session',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Account Details Card
          Container(
            decoration: AppTheme.getCardDecoration(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
                  child: Text(
                    'Account Details',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                    ),
                  ),
                ),
                Divider(height: 1, color: borderColor),
                _buildDetailRow(
                  context: context,
                  icon: Icons.person_outline_rounded,
                  label: 'Username',
                  value: userName,
                ),
                Divider(height: 1, indent: 56, color: borderColor),
                _buildDetailRow(
                  context: context,
                  icon: Icons.router_outlined,
                  label: 'Device ID (MAC Address)',
                  value: macAddress,
                  isMonospace: true,
                  onCopy: userData.macAddress != null
                      ? () =>
                            _copyToClipboard(context, 'MAC Address', macAddress)
                      : null,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Security & Device Info Card
          Container(
            decoration: AppTheme.getCardDecoration(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Security & Device',
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: textPrimary,
                              ),
                        ),
                      ),
                      Text(
                        'Protected',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: successColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: borderColor),
                _buildSecurityRow(
                  context: context,
                  icon: Icons.verified_user_outlined,
                  iconColor: primaryColor,
                  title: 'Authentication',
                  description: 'Your username authenticates all synced sales orders and collections.',
                ),
                Divider(height: 1, indent: 56, color: borderColor),
                _buildSecurityRow(
                  context: context,
                  icon: Icons.fingerprint_rounded,
                  iconColor: primaryColor,
                  title: 'Device Binding',
                  description: 'MAC address uniquely links this handheld to your company route.',
                ),
                Divider(height: 1, indent: 56, color: borderColor),
                _buildSecurityRow(
                  context: context,
                  icon: Icons.lock_outline_rounded,
                  iconColor: successColor,
                  title: 'Local Privacy',
                  description: 'Credentials and session data are stored encrypted on this device.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
    bool isMonospace = false,
    VoidCallback? onCopy,
  }) {
    final primaryColor = AppTheme.getPrimaryColor(context);
    final textPrimary = AppTheme.getPrimaryTextColor(context);
    final textSecondary = AppTheme.getSecondaryTextColor(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: AppTheme.getTonalIconDecoration(
              context,
              primaryColor,
              radius: 10,
            ),
            child: Icon(icon, size: 18, color: primaryColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                    fontFamily: isMonospace ? 'monospace' : null,
                    letterSpacing: isMonospace ? 0.3 : 0,
                  ),
                ),
              ],
            ),
          ),
          if (onCopy != null)
            IconButton(
              onPressed: onCopy,
              tooltip: 'Copy $label',
              icon: Icon(Icons.copy_rounded, size: 18, color: primaryColor),
              style: IconButton.styleFrom(
                backgroundColor: primaryColor.withValues(alpha: 0.08),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSecurityRow({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: AppTheme.getTonalIconDecoration(
              context,
              iconColor,
              radius: 10,
            ),
            child: Icon(icon, size: 17, color: iconColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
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

  Widget _buildNoDataContent(BuildContext context) {
    final textSecondary = AppTheme.getSecondaryTextColor(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: AppTheme.getTonalIconDecoration(
                context,
                textSecondary,
                radius: 20,
              ),
              child: Icon(
                Icons.person_off_rounded,
                color: textSecondary,
                size: 32,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'No User Data Available',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Sign in to view your account details and bound handheld identifier.',
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: textSecondary, height: 1.5),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorContent(BuildContext context, WidgetRef ref, Object error) {
    final errorColor = AppTheme.getErrorColor(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: AppTheme.getTonalIconDecoration(
                context,
                errorColor,
                radius: 20,
              ),
              child: Icon(
                Icons.error_outline_rounded,
                color: errorColor,
                size: 32,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Failed to Load Profile',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error.toString(),
              style: TextStyle(
                fontSize: 12.5,
                fontFamily: 'monospace',
                color: errorColor,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () => ref.invalidate(userDataProvider),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
