import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:mobile_sales_app/core/services/app_diagnostic_logger.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class DiagnosticLogsScreen extends StatefulWidget {
  const DiagnosticLogsScreen({super.key});

  @override
  State<DiagnosticLogsScreen> createState() => _DiagnosticLogsScreenState();
}

class _DiagnosticLogsScreenState extends State<DiagnosticLogsScreen> {
  static const List<String> _categories = ['ALL', 'CRASH', 'API', 'PRINT'];
  final DateFormat _timeFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
  String _selectedCategory = 'ALL';

  Future<void> _copyAllLogs() async {
    final text = AppDiagnosticLogger.instance.exportAsText(
      category: _selectedCategory,
    );
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Diagnostic logs copied to clipboard'),
        backgroundColor: AppTheme.getSuccessColor(context),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _clearAllLogs() async {
    final confirmed = await AppDialogs.showConfirm(
      context: context,
      title: 'Clear Diagnostic Logs?',
      message: 'This will remove all saved error and diagnostic logs.',
      confirmText: 'Clear',
      cancelText: 'Cancel',
    );
    if (confirmed == true) {
      await AppDiagnosticLogger.instance.clearLogs();
      if (mounted) setState(() {});
    }
  }

  Color _categoryColor(BuildContext context, String category) {
    switch (category) {
      case 'CRASH':
        return AppTheme.getErrorColor(context);
      case 'API':
        return AppTheme.getWarningColor(context);
      case 'PRINT':
        return AppTheme.getPrimaryColor(context);
      default:
        return AppTheme.getSuccessColor(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final logs = AppDiagnosticLogger.instance.getLogs(
      category: _selectedCategory,
    );
    final primary = AppTheme.getPrimaryColor(context);
    final actionPrimary = AppTheme.getPrimaryActionColor(context);
    final errorColor = AppTheme.getErrorColor(context);
    final disabledColor = AppTheme.getDisabledTextColor(context);

    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Diagnostic Logs',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            Text(
              '${logs.length} entr${logs.length == 1 ? 'y' : 'ies'} • $_selectedCategory',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                fontFeatures: const [FontFeature.tabularFigures()],
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.copy_all_rounded,
              color: logs.isEmpty
                  ? disabledColor
                  : AppTheme.getPrimaryTextColor(context),
            ),
            tooltip: 'Copy All Logs',
            onPressed: logs.isEmpty ? null : _copyAllLogs,
          ),
          IconButton(
            icon: Icon(
              Icons.delete_outline_rounded,
              color: logs.isEmpty ? disabledColor : errorColor,
            ),
            tooltip: 'Clear Logs',
            onPressed: logs.isEmpty ? null : _clearAllLogs,
          ),
          const SizedBox(width: 4),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: AppTheme.getBorderColor(context),
          ),
        ),
      ),
      body: Column(
        children: [
          // Segmented Category Filter Bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            decoration: BoxDecoration(
              color: AppTheme.getCardColor(context),
              border: Border(
                bottom: BorderSide(
                  color: AppTheme.getBorderColor(context),
                  width: 1,
                ),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppTheme.getSurfaceColor(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.getBorderColor(context)),
              ),
              child: Row(
                children: _categories.map((cat) {
                  final selected = _selectedCategory == cat;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedCategory = cat),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: selected ? actionPrimary : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          cat,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: selected
                                ? Colors.white
                                : AppTheme.getSecondaryTextColor(context),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Log List or Empty State
          Expanded(
            child: logs.isEmpty
                ? _buildEmptyState(context)
                : RefreshIndicator(
                    color: primary,
                    onRefresh: () async => setState(() {}),
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                      itemCount: logs.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final entry = logs[index];
                        final catColor = _categoryColor(
                          context,
                          entry.category,
                        );

                        return Container(
                          decoration: AppTheme.getCardDecoration(context),
                          child: Theme(
                            data: Theme.of(context)
                                .copyWith(dividerColor: Colors.transparent),
                            child: ExpansionTile(
                              tilePadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              childrenPadding: const EdgeInsets.fromLTRB(
                                14,
                                0,
                                14,
                                14,
                              ),
                              iconColor: AppTheme.getSecondaryTextColor(
                                context,
                              ),
                              collapsedIconColor: AppTheme.getTertiaryTextColor(
                                context,
                              ),
                              title: Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: catColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 7),
                                  Text(
                                    entry.category,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.4,
                                      color: catColor,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      _timeFormat.format(entry.timestamp),
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontFeatures: const [
                                          FontFeature.tabularFigures(),
                                        ],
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
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(
                                  entry.message,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13,
                                    height: 1.35,
                                    fontWeight: FontWeight.w500,
                                    color: AppTheme.getPrimaryTextColor(
                                      context,
                                    ),
                                  ),
                                ),
                              ),
                              children: [
                                Divider(
                                  height: 1,
                                  color: AppTheme.getBorderColor(context),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppTheme.getSurfaceColor(context),
                                    borderRadius: BorderRadius.circular(
                                      AppTheme.radiusSm,
                                    ),
                                    border: Border.all(
                                      color: AppTheme.getBorderColor(context),
                                    ),
                                  ),
                                  child: SelectableText(
                                    entry.formatText(),
                                    style: TextStyle(
                                      fontFamily: 'monospace',
                                      fontSize: 11,
                                      height: 1.45,
                                      color: AppTheme.getPrimaryTextColor(
                                        context,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton.icon(
                                    onPressed: () async {
                                      await Clipboard.setData(
                                        ClipboardData(text: entry.formatText()),
                                      );
                                      if (!context.mounted) return;
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: const Text(
                                            'Log entry copied to clipboard',
                                          ),
                                          backgroundColor: actionPrimary,
                                          behavior: SnackBarBehavior.floating,
                                          duration: const Duration(seconds: 2),
                                        ),
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.copy_rounded,
                                      size: 15,
                                    ),
                                    label: const Text(
                                      'Copy Entry',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    style: TextButton.styleFrom(
                                      foregroundColor: primary,
                                      backgroundColor: primary.withValues(
                                        alpha: 0.08,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 7,
                                      ),
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final successColor = AppTheme.getSuccessColor(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: AppTheme.getTonalIconDecoration(
                context,
                successColor,
                radius: 20,
              ),
              child: Icon(
                Icons.check_circle_outline_rounded,
                size: 32,
                color: successColor,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'No logs recorded',
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'App crashes, API errors, and printer diagnostics in release mode will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.4,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
