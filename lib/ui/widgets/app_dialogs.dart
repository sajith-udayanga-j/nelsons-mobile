// import 'package:material_ui/material_ui.dart';
// import 'package:lottie/lottie.dart';
// import 'package:mobile_sales_app/core/database/app_database.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';

// class AppDialogs {
//   static GlobalKey<NavigatorState>? navigatorKey;

//   /// Show success dialog
//   static Future<void> showSuccess({
//     required BuildContext context,
//     required String title,
//     required String message,
//     String? buttonText,
//     VoidCallback? onPressed,
//   }) async {
//     return showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder:
//           (context) => _AppDialog(
//             icon: Icons.check_circle,
//             iconColor: AppTheme.successGreen,
//             title: title,
//             message: message,
//             buttonText: buttonText ?? 'OK',
//             onPressed: onPressed ?? () => Navigator.of(context).pop(),
//           ),
//     );
//   }

//   /// Show items table dialog
//   static Future<void> showItemsTable({
//     required BuildContext context,
//     required String title,
//     required List<ArrearsListItemData> items,
//   }) async {
//     return showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (context) => _ItemsTableDialog(
//         title: title,
//         items: items,
//       ),
//     );
//   }

//   /// Show error dialog
//   static Future<void> showError({
//     required BuildContext context,
//     required String title,
//     required String message,
//     String? buttonText,
//     VoidCallback? onPressed,
//   }) async {
//     return showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder:
//           (context) => _AppDialog(
//             icon: Icons.error,
//             iconColor: AppTheme.errorRed,
//             title: title,
//             message: message,
//             buttonText: buttonText ?? 'OK',
//             onPressed: onPressed ?? () => Navigator.of(context).pop(),
//           ),
//     );
//   }

//   /// Show warning dialog
//   static Future<void> showWarning({
//     required BuildContext context,
//     required String title,
//     required String message,
//     String? buttonText,
//     VoidCallback? onPressed,
//   }) async {
//     return showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder:
//           (context) => _AppDialog(
//             icon: Icons.warning_amber,
//             iconColor: AppTheme.warningAmber,
//             title: title,
//             message: message,
//             buttonText: buttonText ?? 'OK',
//             onPressed: onPressed ?? () => Navigator.of(context).pop(),
//           ),
//     );
//   }

//   /// Show confirmation dialog
//   static Future<bool?> showConfirm({
//     required BuildContext context,
//     required String title,
//     required String message,
//     String? confirmText,
//     String? cancelText,
//   }) async {
//     return showDialog<bool>(
//       context: context,
//       barrierDismissible: false,
//       builder:
//           (context) => AlertDialog(
//             title: Text(title),
//             content: Text(message),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.of(context).pop(false),
//                 child: Text(cancelText ?? 'Cancel'),
//               ),
//               ElevatedButton(
//                 onPressed: () => Navigator.of(context).pop(true),
//                 child: Text(confirmText ?? 'Confirm'),
//               ),
//             ],
//           ),
//     );
//   }

//   /// Show loading dialog
//   static void showLoading({required BuildContext context, String? message}) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => _LoadingDialog(message: message),
//     );
//   }

//   /// Hide loading dialog
//   static void hideLoading(BuildContext context) {
//     Navigator.of(context).pop();
//   }

//   /// Show custom dialog
//   static Future<T?> showCustom<T>({
//     required BuildContext context,
//     required Widget child,
//     bool barrierDismissible = true,
//   }) async {
//     return showDialog<T>(
//       context: context,
//       barrierDismissible: barrierDismissible,
//       builder:
//           (context) => Dialog(
//             backgroundColor: Colors.transparent,
//             child: Container(
//               decoration: AppTheme.getBusinessCardDecoration(context),
//               child: child,
//             ),
//           ),
//     );
//   }

//   /// Show info dialog
//   static Future<void> showInfo({
//     required BuildContext context,
//     required String title,
//     required String message,
//     String? buttonText,
//     VoidCallback? onPressed,
//   }) async {
//     return showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder:
//           (context) => _AppDialog(
//             icon: Icons.info,
//             iconColor: AppTheme.primaryBlue,
//             title: title,
//             message: message,
//             buttonText: buttonText ?? 'OK',
//             onPressed: onPressed ?? () => Navigator.of(context).pop(),
//           ),
//     );
//   }

//   /// Show action sheet with multiple options
//   static Future<T?> showActionSheet<T>({
//     required BuildContext context,
//     required String title,
//     String? message,
//     required List<ActionSheetOption<T>> options,
//     bool showCancelButton = true,
//   }) async {
//     return showModalBottomSheet<T>(
//       context: context,
//       backgroundColor: Colors.transparent,
//       isScrollControlled: true,
//       builder:
//           (context) => _ActionSheet<T>(
//             title: title,
//             message: message,
//             options: options,
//             showCancelButton: showCancelButton,
//           ),
//     );
//   }

//   // Add to AppDialogs class
//   static Future<String?> showTextInput({
//     required BuildContext context,
//     required String title,
//     required String message,
//     String? hintText,
//     bool obscureText = false,
//     String confirmText = 'OK',
//     String cancelText = 'Cancel',
//   }) async {
//     final controller = TextEditingController();
//     return showDialog<String>(
//       context: context,
//       builder:
//           (context) => AlertDialog(
//             title: Text(title),
//             content: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(message),
//                 const SizedBox(height: 16),
//                 TextField(
//                   controller: controller,
//                   obscureText: obscureText,
//                   decoration: InputDecoration(hintText: hintText),
//                 ),
//               ],
//             ),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.of(context).pop(),
//                 child: Text(cancelText),
//               ),
//               ElevatedButton(
//                 onPressed: () => Navigator.of(context).pop(controller.text),
//                 child: Text(confirmText),
//               ),
//             ],
//           ),
//     );
//   }
// }

// /// Items Table Dialog Widget
// class _ItemsTableDialog extends StatelessWidget {
//   final String title;
//   final List<ArrearsListItemData> items;

//   const _ItemsTableDialog({
//     required this.title,
//     required this.items,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       child: Container(
//         constraints: BoxConstraints(
//           maxHeight: MediaQuery.of(context).size.height * 0.8,
//           maxWidth: MediaQuery.of(context).size.width * 0.9,
//         ),
//         decoration: AppTheme.getBusinessCardDecoration(context),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Header
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: AppTheme.primaryBlue.withValues(alpha: 0.1),
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(16),
//                   topRight: Radius.circular(16),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.list_alt, color: AppTheme.primaryBlue),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Text(
//                       title,
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: AppTheme.getPrimaryTextColor(context),
//                       ),
//                     ),
//                   ),
//                   IconButton(
//                     onPressed: () => Navigator.pop(context),
//                     icon: const Icon(Icons.close),
//                     color: AppTheme.getSecondaryTextColor(context),
//                   ),
//                 ],
//               ),
//             ),

//             // Items Table
//             if (items.isEmpty)
//               Padding(
//                 padding: const EdgeInsets.all(32),
//                 child: Column(
//                   children: [
//                     Icon(
//                       Icons.inbox_outlined,
//                       size: 48,
//                       color: AppTheme.getSecondaryTextColor(context),
//                     ),
//                     const SizedBox(height: 16),
//                     Text(
//                       'No items found',
//                       style: TextStyle(
//                         fontSize: 16,
//                         color: AppTheme.getSecondaryTextColor(context),
//                       ),
//                     ),
//                   ],
//                 ),
//               )
//             else
//               Flexible(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(16),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: AppTheme.getBorderColor(context),
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Table(
//                       border: TableBorder.all(
//                         color: AppTheme.getBorderColor(context),
//                         width: 0.5,
//                       ),
//                       columnWidths: const {
//                         0: FlexColumnWidth(1),
//                         1: FlexColumnWidth(3),
//                       },
//                       children: [
//                         // Header Row
//                         TableRow(
//                           decoration: BoxDecoration(
//                             color: AppTheme.getSurfaceColor(context),
//                           ),
//                           children: [
//                             _buildTableCell(
//                               context,
//                               '#',
//                               isHeader: true,
//                             ),
//                             _buildTableCell(
//                               context,
//                               'Item Name',
//                               isHeader: true,
//                             ),
//                           ],
//                         ),
//                         // Data Rows
//                         ...items.asMap().entries.map(
//                           (entry) => TableRow(
//                             children: [
//                               _buildTableCell(
//                                 context,
//                                 '${entry.key + 1}',
//                               ),
//                               _buildTableCell(
//                                 context,
//                                 entry.value.itemName,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),

//             // Footer
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: AppTheme.getSurfaceColor(context),
//                 borderRadius: const BorderRadius.only(
//                   bottomLeft: Radius.circular(16),
//                   bottomRight: Radius.circular(16),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Icon(
//                     Icons.info_outline,
//                     size: 16,
//                     color: AppTheme.getSecondaryTextColor(context),
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     'Total: ${items.length} item${items.length != 1 ? 's' : ''}',
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: AppTheme.getSecondaryTextColor(context),
//                     ),
//                   ),
//                   const Spacer(),
//                   TextButton(
//                     onPressed: () => Navigator.pop(context),
//                     child: const Text('Close'),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTableCell(
//     BuildContext context,
//     String text, {
//     bool isHeader = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.all(12),
//       child: Text(
//         text,
//         style: TextStyle(
//           fontSize: isHeader ? 14 : 13,
//           fontWeight: isHeader ? FontWeight.w600 : FontWeight.w400,
//           color: isHeader
//               ? AppTheme.getPrimaryTextColor(context)
//               : AppTheme.getSecondaryTextColor(context),
//         ),
//       ),
//     );
//   }
// }

// /// Single action dialog widget
// class _AppDialog extends StatelessWidget {
//   final IconData icon;
//   final Color iconColor;
//   final String title;
//   final String message;
//   final String buttonText;
//   final VoidCallback onPressed;

//   const _AppDialog({
//     required this.icon,
//     required this.iconColor,
//     required this.title,
//     required this.message,
//     required this.buttonText,
//     required this.onPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       child: Container(
//         padding: const EdgeInsets.all(24),
//         decoration: AppTheme.getBusinessCardDecoration(context),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Icon Container
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: iconColor.withValues(alpha: 0.1),
//                 shape: BoxShape.circle,
//                 border: Border.all(
//                   color: iconColor.withValues(alpha: 0.2),
//                   width: 1,
//                 ),
//               ),
//               child: Icon(icon, color: iconColor, size: 48),
//             ),
//             const SizedBox(height: 20),

//             // Title
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w600,
//                 color: AppTheme.getPrimaryTextColor(context),
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 12),

//             // Message
//             Text(
//               message,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: AppTheme.getSecondaryTextColor(context),
//                 height: 1.4,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 24),

//             // Action Button
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: onPressed,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: iconColor,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   elevation: 0,
//                 ),
//                 child: Text(
//                   buttonText,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// Loading dialog widget
// class _LoadingDialog extends StatelessWidget {
//   final String? message;

//   const _LoadingDialog({this.message});

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       child: Container(
//         padding: const EdgeInsets.all(24),
//         decoration: AppTheme.getBusinessCardDecoration(context),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Lottie Animation
//             SizedBox(
//               width: 120,
//               height: 120,
//               child: Lottie.asset(
//                 'assets/animations/truck_drive.json',
//                 repeat: true,
//                 fit: BoxFit.contain,
//               ),
//             ),
//             const SizedBox(height: 16),

//             // Loading Text
//             if (message != null) ...[
//               Text(
//                 message!,
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                   color: AppTheme.getPrimaryTextColor(context),
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 8),
//             ],

//             // Progress Indicator (as fallback)
//             SizedBox(
//               width: 24,
//               height: 24,
//               child: CircularProgressIndicator(
//                 strokeWidth: 2,
//                 valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
//                 backgroundColor: AppTheme.getBorderColor(context),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// Action Sheet Widget
// class _ActionSheet<T> extends StatelessWidget {
//   final String title;
//   final String? message;
//   final List<ActionSheetOption<T>> options;
//   final bool showCancelButton;

//   const _ActionSheet({
//     required this.title,
//     this.message,
//     required this.options,
//     required this.showCancelButton,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.all(16),
//       decoration: AppTheme.getBusinessCardDecoration(context),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Header
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               children: [
//                 // Handle
//                 Container(
//                   width: 40,
//                   height: 4,
//                   decoration: BoxDecoration(
//                     color: AppTheme.getBorderColor(context),
//                     borderRadius: BorderRadius.circular(2),
//                   ),
//                 ),
//                 const SizedBox(height: 16),

//                 // Title
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                     color: AppTheme.getPrimaryTextColor(context),
//                   ),
//                   textAlign: TextAlign.center,
//                 ),

//                 // Message
//                 if (message != null) ...[
//                   const SizedBox(height: 8),
//                   Text(
//                     message!,
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: AppTheme.getSecondaryTextColor(context),
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                 ],
//               ],
//             ),
//           ),

//           // Options
//           Column(
//             children:
//                 options.map((option) => _buildOption(context, option)).toList(),
//           ),

//           // Cancel Button
//           if (showCancelButton) ...[
//             Divider(height: 1, color: AppTheme.getBorderColor(context)),
//             ListTile(
//               onTap: () => Navigator.of(context).pop(),
//               title: Text(
//                 'Cancel',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                   color: AppTheme.getSecondaryTextColor(context),
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               contentPadding: const EdgeInsets.symmetric(vertical: 8),
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildOption(BuildContext context, ActionSheetOption<T> option) {
//     return Column(
//       children: [
//         ListTile(
//           leading:
//               option.icon != null
//                   ? Icon(
//                     option.icon,
//                     color:
//                         option.isDestructive
//                             ? AppTheme.errorRed
//                             : AppTheme.primaryBlue,
//                   )
//                   : null,
//           title: Text(
//             option.title,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w500,
//               color:
//                   option.isDestructive
//                       ? AppTheme.errorRed
//                       : AppTheme.getPrimaryTextColor(context),
//             ),
//           ),
//           subtitle:
//               option.subtitle != null
//                   ? Text(
//                     option.subtitle!,
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: AppTheme.getTertiaryTextColor(context),
//                     ),
//                   )
//                   : null,
//           onTap: () {
//             Navigator.of(context).pop(option.value);
//             option.onTap?.call();
//           },
//           contentPadding: const EdgeInsets.symmetric(
//             horizontal: 20,
//             vertical: 8,
//           ),
//         ),
//         if (option != options.last)
//           Divider(
//             height: 1,
//             color: AppTheme.getBorderColor(context),
//             indent: 20,
//             endIndent: 20,
//           ),
//       ],
//     );
//   }
// }

// /// Action Sheet Option Model
// class ActionSheetOption<T> {
//   final String title;
//   final String? subtitle;
//   final IconData? icon;
//   final T value;
//   final bool isDestructive;
//   final VoidCallback? onTap;

//   const ActionSheetOption({
//     required this.title,
//     this.subtitle,
//     this.icon,
//     required this.value,
//     this.isDestructive = false,
//     this.onTap,
//   });
// }

import 'package:material_ui/material_ui.dart';
import 'package:lottie/lottie.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class AppDialogs {
  static GlobalKey<NavigatorState>? navigatorKey;

  static Future<void> showSuccess({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
    VoidCallback? onPressed,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _AppDialog(
        icon: Icons.check_circle_rounded,
        iconColor: AppTheme.getSuccessColor(context),
        buttonColor: AppTheme.successGreen,
        title: title,
        message: message,
        buttonText: buttonText ?? 'Done',
        onPressed: onPressed ?? () => Navigator.of(context).pop(),
      ),
    );
  }

  static Future<void> showItemsTable({
    required BuildContext context,
    required String title,
    required List<ArrearsListItemData> items,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => _ItemsTableDialog(title: title, items: items),
    );
  }

  static Future<void> showError({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
    VoidCallback? onPressed,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _AppDialog(
        icon: Icons.error_rounded,
        iconColor: AppTheme.getErrorColor(context),
        buttonColor: AppTheme.errorRed,
        title: title,
        message: message,
        buttonText: buttonText ?? 'Dismiss',
        onPressed: onPressed ?? () => Navigator.of(context).pop(),
      ),
    );
  }

  static Future<void> showWarning({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
    VoidCallback? onPressed,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _AppDialog(
        icon: Icons.warning_amber_rounded,
        iconColor: AppTheme.getWarningColor(context),
        buttonColor: AppTheme.warningAmber,
        title: title,
        message: message,
        buttonText: buttonText ?? 'Understood',
        onPressed: onPressed ?? () => Navigator.of(context).pop(),
      ),
    );
  }

  static Future<bool?> showConfirm({
    required BuildContext context,
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
  }) async {
    final isDestructive =
        (confirmText ?? '').toLowerCase().contains('cancel') ||
        (confirmText ?? '').toLowerCase().contains('delete') ||
        (confirmText ?? '').toLowerCase().contains('logout');

    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 10),
                Text(message, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text(cancelText ?? 'Cancel'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDestructive
                              ? AppTheme.errorRed
                              : AppTheme.getPrimaryActionColor(context),
                        ),
                        child: Text(confirmText ?? 'Confirm'),
                      ),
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

  static void showLoading({required BuildContext context, String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _LoadingDialog(message: message),
    );
  }

  static void hideLoading(BuildContext context) {
    Navigator.of(context).pop();
  }

  static Future<T?> showCustom<T>({
    required BuildContext context,
    required Widget child,
    bool barrierDismissible = true,
  }) async {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => Dialog(clipBehavior: Clip.antiAlias, child: child),
    );
  }

  static Future<void> showInfo({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
    VoidCallback? onPressed,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _AppDialog(
        icon: Icons.info_rounded,
        iconColor: AppTheme.getPrimaryColor(context),
        buttonColor: AppTheme.getPrimaryActionColor(context),
        title: title,
        message: message,
        buttonText: buttonText ?? 'Got it',
        onPressed: onPressed ?? () => Navigator.of(context).pop(),
      ),
    );
  }

  static Future<T?> showActionSheet<T>({
    required BuildContext context,
    required String title,
    String? message,
    required List<ActionSheetOption<T>> options,
    bool showCancelButton = true,
  }) async {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _ActionSheet<T>(
        title: title,
        message: message,
        options: options,
        showCancelButton: showCancelButton,
      ),
    );
  }

  static Future<String?> showTextInput({
    required BuildContext context,
    required String title,
    required String message,
    String? hintText,
    bool obscureText = false,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) async {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(message, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 16),
                TextField(
                  controller: controller,
                  obscureText: obscureText,
                  autofocus: true,
                  style: TextStyle(
                    fontSize: 15,
                    color: AppTheme.getPrimaryTextColor(context),
                  ),
                  decoration: InputDecoration(hintText: hintText),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(cancelText),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () =>
                            Navigator.of(context).pop(controller.text),
                        child: Text(confirmText),
                      ),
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
}

class _ItemsTableDialog extends StatelessWidget {
  final String title;
  final List<ArrearsListItemData> items;

  const _ItemsTableDialog({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    final primary = AppTheme.getPrimaryColor(context);

    return Dialog(
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.78,
          maxWidth: 460,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 10, 14),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: AppTheme.getTonalIconDecoration(
                      context,
                      primary,
                    ),
                    child: Icon(
                      Icons.list_alt_rounded,
                      color: primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${items.length} ${items.length == 1 ? 'item' : 'items'}',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded, size: 20),
                    color: AppTheme.getSecondaryTextColor(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.all(36),
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox_outlined,
                      size: 40,
                      color: AppTheme.getTertiaryTextColor(context),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No items found',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              )
            else
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 28,
                            child: Text(
                              '${index + 1}.',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.getTertiaryTextColor(context),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              items[index].itemName,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
              child: SizedBox(
                width: double.infinity,
                height: 44,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    backgroundColor: AppTheme.getSurfaceColor(context),
                    foregroundColor: AppTheme.getPrimaryTextColor(context),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Close'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppDialog extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color buttonColor;
  final String title;
  final String message;
  final String buttonText;
  final VoidCallback onPressed;

  const _AppDialog({
    required this.icon,
    required this.iconColor,
    required this.buttonColor,
    required this.title,
    required this.message,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: AppTheme.getTonalIconDecoration(
                  context,
                  iconColor,
                  radius: AppTheme.radiusCard,
                ),
                child: Icon(icon, color: iconColor, size: 30),
              ),
              const SizedBox(height: 18),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  style: ElevatedButton.styleFrom(backgroundColor: buttonColor),
                  child: Text(buttonText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingDialog extends StatelessWidget {
  final String? message;

  const _LoadingDialog({this.message});

  @override
  Widget build(BuildContext context) {
    final primary = AppTheme.getPrimaryColor(context);
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 280),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 96,
                height: 96,
                child: Lottie.asset(
                  'assets/animations/truck_drive.json',
                  repeat: true,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Center(
                    child: SizedBox(
                      width: 32,
                      height: 32,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        color: primary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                message ?? 'Please wait...',
                style: Theme.of(context).textTheme.titleSmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionSheet<T> extends StatelessWidget {
  final String title;
  final String? message;
  final List<ActionSheetOption<T>> options;
  final bool showCancelButton;

  const _ActionSheet({
    required this.title,
    this.message,
    required this.options,
    required this.showCancelButton,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusSheet),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.getBorderColor(context),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
              child: Column(
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  if (message != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      message!,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                children: options
                    .map((option) => _buildOption(context, option))
                    .toList(),
              ),
            ),
            if (showCancelButton)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      backgroundColor: AppTheme.getSurfaceColor(context),
                      foregroundColor: AppTheme.getSecondaryTextColor(context),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      ),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(BuildContext context, ActionSheetOption<T> option) {
    final tint = option.isDestructive
        ? AppTheme.getErrorColor(context)
        : AppTheme.getPrimaryColor(context);

    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      leading: option.icon != null
          ? Container(
              width: 38,
              height: 38,
              decoration: AppTheme.getTonalIconDecoration(context, tint),
              child: Icon(option.icon, color: tint, size: 19),
            )
          : null,
      title: Text(
        option.title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: option.isDestructive
              ? tint
              : AppTheme.getPrimaryTextColor(context),
        ),
      ),
      subtitle: option.subtitle != null
          ? Text(
              option.subtitle!,
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            )
          : null,
      onTap: () {
        Navigator.of(context).pop(option.value);
        option.onTap?.call();
      },
    );
  }
}

class ActionSheetOption<T> {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final T value;
  final bool isDestructive;
  final VoidCallback? onTap;

  const ActionSheetOption({
    required this.title,
    this.subtitle,
    this.icon,
    required this.value,
    this.isDestructive = false,
    this.onTap,
  });
}
