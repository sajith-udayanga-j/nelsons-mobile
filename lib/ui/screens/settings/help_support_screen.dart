import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_drawer.dart';
import 'package:url_launcher/url_launcher.dart';

/// Centralized customer support contact details (update before release).
class SupportContactConfig {
  static const String companyName = 'Nelsons Enterprises Support';
  static const String phoneDisplay = '+94 11 000 0000';
  static const String phoneDial = '+94110000000';
  static const String email = 'support@nelsons.lk';
  static const String operatingHours = 'Mon – Sat, 8:30 AM – 5:30 PM';
  static const String address = 'Colombo, Sri Lanka';
}

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  Future<void> _launchUri(
    BuildContext context,
    Uri uri, {
    required String fallbackCopyValue,
    required String fallbackLabel,
  }) async {
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        await _copyFallback(context, fallbackCopyValue, fallbackLabel);
      }
    } catch (_) {
      if (context.mounted) {
        await _copyFallback(context, fallbackCopyValue, fallbackLabel);
      }
    }
  }

  Future<void> _copyFallback(
    BuildContext context,
    String value,
    String label,
  ) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard: $value'),
        backgroundColor: AppTheme.getPrimaryActionColor(context),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = AppTheme.getPrimaryColor(context);
    final successColor = AppTheme.getSuccessColor(context);
    final warningColor = AppTheme.getWarningColor(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Help & Support',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            Text(
              'Customer care & diagnostics',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: AppTheme.getBorderColor(context),
          ),
        ),
      ),
      drawer: const AppDrawer(currentRoute: RouteNames.help),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          // Editorial Support Identity Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: AppTheme.getCardDecoration(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: AppTheme.getTonalIconDecoration(
                        context,
                        primary,
                        radius: AppTheme.radiusMd,
                      ),
                      child: Icon(
                        Icons.support_agent_rounded,
                        color: primary,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            SupportContactConfig.companyName,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(
                                Icons.schedule_rounded,
                                size: 13.5,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                              const SizedBox(width: 5),
                              Expanded(
                                child: Text(
                                  SupportContactConfig.operatingHours,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.getSecondaryTextColor(
                                      context,
                                    ),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.getSurfaceColor(context),
                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                    border: Border.all(color: AppTheme.getBorderColor(context)),
                  ),
                  child: Text(
                    'Tap a contact option below to reach our team, or long-press to copy details.',
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.35,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),
          _buildSectionHeader(context, 'CONTACT CHANNELS'),
          const SizedBox(height: 10),

          // Unified Contact Channels Card
          Container(
            decoration: AppTheme.getCardDecoration(context),
            child: Column(
              children: [
                _buildContactRow(
                  context,
                  icon: Icons.phone_outlined,
                  iconColor: successColor,
                  title: 'Call Support',
                  subtitle: SupportContactConfig.phoneDisplay,
                  actionLabel: 'Call',
                  isTop: true,
                  onTap: () => _launchUri(
                    context,
                    Uri(scheme: 'tel', path: SupportContactConfig.phoneDial),
                    fallbackCopyValue: SupportContactConfig.phoneDisplay,
                    fallbackLabel: 'Phone number',
                  ),
                  onLongPress: () => _copyFallback(
                    context,
                    SupportContactConfig.phoneDisplay,
                    'Phone number',
                  ),
                ),
                Divider(
                  height: 1,
                  indent: 66,
                  color: AppTheme.getBorderColor(context),
                ),
                _buildContactRow(
                  context,
                  icon: Icons.email_outlined,
                  iconColor: primary,
                  title: 'Email Support',
                  subtitle: SupportContactConfig.email,
                  actionLabel: 'Email',
                  onTap: () => _launchUri(
                    context,
                    Uri(
                      scheme: 'mailto',
                      path: SupportContactConfig.email,
                      queryParameters: const {
                        'subject': 'Mobile Sales App Support',
                      },
                    ),
                    fallbackCopyValue: SupportContactConfig.email,
                    fallbackLabel: 'Email address',
                  ),
                  onLongPress: () => _copyFallback(
                    context,
                    SupportContactConfig.email,
                    'Email address',
                  ),
                ),
                Divider(
                  height: 1,
                  indent: 66,
                  color: AppTheme.getBorderColor(context),
                ),
                _buildInfoRow(
                  context,
                  icon: Icons.location_on_outlined,
                  title: 'Office Location',
                  subtitle: SupportContactConfig.address,
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),
          _buildSectionHeader(context, 'QUICK TOOLS'),
          const SizedBox(height: 10),

          // Unified Quick Tools Card
          Container(
            decoration: AppTheme.getCardDecoration(context),
            child: Column(
              children: [
                _buildToolRow(
                  context,
                  icon: Icons.explore_outlined,
                  iconColor: primary,
                  title: 'Replay App Tour',
                  subtitle: 'View onboarding guide again',
                  isTop: true,
                  onTap: () =>
                      context.push('${RouteNames.onboarding}?replay=true'),
                ),
                Divider(
                  height: 1,
                  indent: 66,
                  color: AppTheme.getBorderColor(context),
                ),
                _buildToolRow(
                  context,
                  icon: Icons.bug_report_outlined,
                  iconColor: warningColor,
                  title: 'Diagnostic Logs',
                  subtitle: 'View or copy error logs for support',
                  isBottom: true,
                  onTap: () => context.push(RouteNames.diagnosticLogs),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Powered by',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.getTertiaryTextColor(context),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDark ? 12 : 6,
                    vertical: isDark ? 6 : 2,
                  ),
                  decoration: isDark
                      ? BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.94),
                          borderRadius: BorderRadius.circular(8),
                        )
                      : null,
                  child: Image.asset(
                    'assets/images/soft-master-logo.png',
                    height: 28,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => Text(
                      'SoftMaster',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: isDark
                            ? AppTheme.primaryBlue
                            : AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
        color: AppTheme.getSecondaryTextColor(context),
      ),
    );
  }

  Widget _buildContactRow(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String actionLabel,
    bool isTop = false,
    required VoidCallback onTap,
    required VoidCallback onLongPress,
  }) {
    final radius = isTop
        ? const BorderRadius.vertical(top: Radius.circular(AppTheme.radiusCard))
        : BorderRadius.zero;

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: AppTheme.getTonalIconDecoration(
                  context,
                  iconColor,
                  radius: AppTheme.radiusSm,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: onTap,
                style: TextButton.styleFrom(
                  foregroundColor: iconColor,
                  backgroundColor: iconColor.withValues(alpha: 0.1),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  actionLabel,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final secondaryText = AppTheme.getSecondaryTextColor(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: AppTheme.getTonalIconDecoration(
              context,
              secondaryText,
              radius: AppTheme.radiusSm,
            ),
            child: Icon(icon, color: secondaryText, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12.5, color: secondaryText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolRow(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    bool isTop = false,
    bool isBottom = false,
    required VoidCallback onTap,
  }) {
    final radius = BorderRadius.vertical(
      top: isTop ? const Radius.circular(AppTheme.radiusCard) : Radius.zero,
      bottom: isBottom
          ? const Radius.circular(AppTheme.radiusCard)
          : Radius.zero,
    );

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: AppTheme.getTonalIconDecoration(
                  context,
                  iconColor,
                  radius: AppTheme.radiusSm,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: AppTheme.getTertiaryTextColor(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
