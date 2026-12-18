import 'package:material_ui/material_ui.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class PrintStatusDialog extends StatelessWidget {
  final bool isLoading;
  final String? error;
  final VoidCallback onRetry;
  final VoidCallback onCancel;

  const PrintStatusDialog({
    super.key,
    required this.isLoading,
    this.error,
    required this.onRetry,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: [
          if (isLoading) ...[
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 12),
            const Text('Printing...'),
          ] else if (error != null) ...[
            Icon(Icons.error, color: AppTheme.errorRed),
            const SizedBox(width: 8),
            const Text('Print Failed'),
          ] else ...[
            Icon(Icons.check_circle, color: AppTheme.successGreen),
            const SizedBox(width: 8),
            const Text('Print Successful'),
          ],
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLoading) ...[
            const Text('Sending receipt to Bluetooth printer...'),
            const SizedBox(height: 16),
            LinearProgressIndicator(),
          ] else if (error != null) ...[
            Text('Error: $error'),
            const SizedBox(height: 8),
            const Text('Would you like to try again?'),
          ] else ...[
            const Text('Receipt has been sent to the printer successfully!'),
          ],
        ],
      ),
      actions: [
        if (!isLoading) ...[
          if (error != null) ...[
            TextButton(
              onPressed: onCancel,
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ] else ...[
            ElevatedButton(
              onPressed: onCancel,
              child: const Text('OK'),
            ),
          ],
        ],
      ],
    );
  }
}