import 'package:material_ui/material_ui.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class DownloadTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final bool isDisabled;
  final bool isCompleted;
  final Widget? trailing;

  const DownloadTile({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    this.subtitle,
    this.onTap,
    this.isDisabled = false,
    this.isCompleted = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = isDisabled
        ? Colors.grey
        : isCompleted
            ? AppTheme.successGreen
            : color;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: isDisabled ? null : onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.getCardColor(context),
          borderRadius: BorderRadius.circular(16),
          border: isCompleted
              ? Border.all(color: AppTheme.successGreen, width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDisabled ? 0.05 : 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: effectiveColor.withValues(alpha: 0.15),
              radius: 32,
              child: Icon(
                isCompleted ? Icons.check : icon,
                color: effectiveColor,
                size: 32,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: isDisabled
                          ? AppTheme.getSecondaryTextColor(context)
                          : AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            trailing ?? Icon(
              isCompleted
                  ? Icons.check_circle
                  : isDisabled
                      ? Icons.lock
                      : Icons.arrow_forward_ios,
              size: 20,
              color: isDisabled
                  ? Colors.grey
                  : isCompleted
                      ? AppTheme.successGreen
                      : AppTheme.getSecondaryTextColor(context),
            ),
          ],
        ),
      ),
    );
  }
}
