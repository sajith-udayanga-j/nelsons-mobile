// import 'package:material_ui/material_ui.dart';
// import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';

// enum NewDaySheetAction { none, goToDayEnd, startNewDay }

// class NewDayChecklistSheet extends StatelessWidget {
//   final NewDayReadiness readiness;
//   final String salesLabel;

//   const NewDayChecklistSheet({
//     super.key,
//     required this.readiness,
//     this.salesLabel = 'Sale Orders',
//   });

//   static Future<NewDaySheetAction> show(
//     BuildContext context, {
//     required NewDayReadiness readiness,
//     String salesLabel = 'Sale Orders',
//   }) async {
//     final result = await showModalBottomSheet<NewDaySheetAction>(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: AppTheme.getCardColor(context),
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder:
//           (_) => NewDayChecklistSheet(
//             readiness: readiness,
//             salesLabel: salesLabel,
//           ),
//     );
//     return result ?? NewDaySheetAction.none;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isReady = readiness.isReady;

//     return SafeArea(
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Center(
//               child: Container(
//                 width: 40,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: AppTheme.getBorderColor(context),
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//             Row(
//               children: [
//                 Icon(
//                   isReady ? Icons.check_circle_outline : Icons.info_outline,
//                   color: isReady ? AppTheme.successGreen : AppTheme.accentOrange,
//                   size: 26,
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: Text(
//                     isReady
//                         ? 'Ready to Start New Day'
//                         : 'Finish Day End First',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: AppTheme.getPrimaryTextColor(context),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 6),
//             Text(
//               isReady
//                   ? 'All local records are cleared. Start a new business day to download fresh data.'
//                   : 'To avoid losing transactions, upload and clear the remaining local records in Day End first.',
//               style: TextStyle(
//                 fontSize: 13,
//                 height: 1.4,
//                 color: AppTheme.getSecondaryTextColor(context),
//               ),
//             ),
//             const SizedBox(height: 16),
//             _ChecklistRow(
//               label: salesLabel,
//               isClear: readiness.salesCount == 0 && !readiness.hasExtraSalesData,
//               statusText:
//                   readiness.salesCount > 0
//                       ? '${readiness.salesCount} remaining'
//                       : (readiness.hasExtraSalesData
//                           ? 'Pending data'
//                           : 'Cleared'),
//             ),
//             const SizedBox(height: 8),
//             _ChecklistRow(
//               label: 'Downloaded Stock Items',
//               isClear: readiness.itemCount == 0,
//               statusText:
//                   readiness.itemCount > 0
//                       ? '${readiness.itemCount} items'
//                       : 'Cleared',
//             ),
//             const SizedBox(height: 8),
//             _ChecklistRow(
//               label: 'Collection Receipts',
//               isClear: readiness.receiptCount == 0,
//               statusText:
//                   readiness.receiptCount > 0
//                       ? '${readiness.receiptCount} remaining'
//                       : 'Cleared',
//             ),
//             const SizedBox(height: 20),
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed:
//                         () => Navigator.of(context).pop(NewDaySheetAction.none),
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 13),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: const Text('Cancel'),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   flex: 2,
//                   child: ElevatedButton.icon(
//                     onPressed:
//                         () => Navigator.of(context).pop(
//                           isReady
//                               ? NewDaySheetAction.startNewDay
//                               : NewDaySheetAction.goToDayEnd,
//                         ),
//                     icon: Icon(
//                       isReady ? Icons.download : Icons.flag,
//                       color: Colors.white,
//                       size: 18,
//                     ),
//                     label: Text(
//                       isReady ? 'Start New Day & Download' : 'Go to Day End',
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor:
//                           isReady
//                               ? AppTheme.successGreen
//                               : AppTheme.accentOrange,
//                       padding: const EdgeInsets.symmetric(vertical: 13),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _ChecklistRow extends StatelessWidget {
//   final String label;
//   final bool isClear;
//   final String statusText;

//   const _ChecklistRow({
//     required this.label,
//     required this.isClear,
//     required this.statusText,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final color = isClear ? AppTheme.successGreen : AppTheme.accentOrange;

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
//       decoration: BoxDecoration(
//         color: AppTheme.getSurfaceColor(context),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: color.withValues(alpha: 0.35),
//         ),
//       ),
//       child: Row(
//         children: [
//           Icon(
//             isClear ? Icons.check_circle : Icons.pending_actions,
//             color: color,
//             size: 20,
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontSize: 13.5,
//                 fontWeight: FontWeight.w600,
//                 color: AppTheme.getPrimaryTextColor(context),
//               ),
//             ),
//           ),
//           Text(
//             statusText,
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: color,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

enum NewDaySheetAction { none, goToDayEnd, startNewDay }

class NewDayChecklistSheet extends StatelessWidget {
  final NewDayReadiness readiness;
  final String salesLabel;

  const NewDayChecklistSheet({
    super.key,
    required this.readiness,
    this.salesLabel = 'Sale Orders',
  });

  static Future<NewDaySheetAction> show(
    BuildContext context, {
    required NewDayReadiness readiness,
    String salesLabel = 'Sale Orders',
  }) async {
    final result = await showModalBottomSheet<NewDaySheetAction>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.getCardColor(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusSheet),
        ),
      ),
      builder: (_) =>
          NewDayChecklistSheet(readiness: readiness, salesLabel: salesLabel),
    );
    return result ?? NewDaySheetAction.none;
  }

  @override
  Widget build(BuildContext context) {
    final isReady = readiness.isReady;
    final success = AppTheme.getSuccessColor(context);
    final accent = AppTheme.getAccentColor(context);
    final headerColor = isReady ? success : accent;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.getBorderColor(context),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Header with tonal icon tile
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: AppTheme.getTonalIconDecoration(
                    context,
                    headerColor,
                  ),
                  child: Icon(
                    isReady
                        ? Icons.check_circle_outline_rounded
                        : Icons.flag_outlined,
                    color: headerColor,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isReady
                            ? 'Ready to Start New Day'
                            : 'Finish Day End First',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isReady
                            ? 'All local records are cleared.'
                            : 'Remaining local records need Day End.',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              isReady
                  ? 'Start a new business day to clear previous session state and download fresh master data.'
                  : 'To avoid losing transactions, upload and clear the remaining local records in Day End first.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),

            // Unified checklist surface with hairline dividers
            Container(
              decoration: BoxDecoration(
                color: AppTheme.getSurfaceColor(context),
                borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                border: Border.all(color: AppTheme.getBorderColor(context)),
              ),
              child: Column(
                children: [
                  _ChecklistRow(
                    label: salesLabel,
                    isClear:
                        readiness.salesCount == 0 &&
                        !readiness.hasExtraSalesData,
                    statusText: readiness.salesCount > 0
                        ? '${readiness.salesCount} remaining'
                        : (readiness.hasExtraSalesData
                              ? 'Pending data'
                              : 'Cleared'),
                  ),
                  const Divider(height: 1, indent: 44),
                  _ChecklistRow(
                    label: 'Downloaded Stock Items',
                    isClear: readiness.itemCount == 0,
                    statusText: readiness.itemCount > 0
                        ? '${readiness.itemCount} items'
                        : 'Cleared',
                  ),
                  const Divider(height: 1, indent: 44),
                  _ChecklistRow(
                    label: 'Collection Receipts',
                    isClear: readiness.receiptCount == 0,
                    statusText: readiness.receiptCount > 0
                        ? '${readiness.receiptCount} remaining'
                        : 'Cleared',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Action row inheriting AppTheme button defaults
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () =>
                        Navigator.of(context).pop(NewDaySheetAction.none),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.of(context).pop(
                      isReady
                          ? NewDaySheetAction.startNewDay
                          : NewDaySheetAction.goToDayEnd,
                    ),
                    icon: Icon(
                      isReady ? Icons.download_rounded : Icons.flag_rounded,
                      size: 18,
                    ),
                    label: Text(isReady ? 'Start New Day' : 'Go to Day End'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isReady
                          ? AppTheme.successGreen
                          : AppTheme.accentOrange,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ChecklistRow extends StatelessWidget {
  final String label;
  final bool isClear;
  final String statusText;

  const _ChecklistRow({
    required this.label,
    required this.isClear,
    required this.statusText,
  });

  @override
  Widget build(BuildContext context) {
    final color = isClear
        ? AppTheme.getSuccessColor(context)
        : AppTheme.getAccentColor(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          Icon(
            isClear ? Icons.check_circle_rounded : Icons.schedule_rounded,
            color: color,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
          ),
          Text(
            statusText,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
