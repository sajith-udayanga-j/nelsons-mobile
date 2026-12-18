import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/printer_config.dart';
import 'package:mobile_sales_app/business_logic/providers/printer_provider.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class BluetoothPrinterSetupSheet extends ConsumerStatefulWidget {
  const BluetoothPrinterSetupSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const BluetoothPrinterSetupSheet(),
    );
  }

  @override
  ConsumerState<BluetoothPrinterSetupSheet> createState() =>
      _BluetoothPrinterSetupSheetState();
}

class _BluetoothPrinterSetupSheetState
    extends ConsumerState<BluetoothPrinterSetupSheet> {
  late final TextEditingController _addressController;
  late final TextEditingController _phoneController;
  bool _showHeaderEditor = false;
  bool _printLogo = true;

  @override
  void initState() {
    super.initState();
    final config = ref.read(printerProvider).config;
    _addressController = TextEditingController(text: config.companyAddress);
    _phoneController = TextEditingController(text: config.companyPhone);
    _printLogo = config.printLogo;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(printerProvider.notifier).scanPairedPrinters();
    });
  }

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final printerState = ref.watch(printerProvider);
    final config = printerState.config;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      margin: EdgeInsets.fromLTRB(12, 48, 12, 12 + bottomInset),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.88,
      ),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle & Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 12, 8),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.getBorderColor(context),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryBlue.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.bluetooth_connected,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bluetooth Printer Setup',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                          Text(
                            'Connect, save & auto test print',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Scrollable Body
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status / Error banners
                  if (printerState.error != null) ...[
                    _buildBanner(
                      context,
                      icon: Icons.error_outline,
                      color: AppTheme.errorRed,
                      text: printerState.error!,
                      actionLabel:
                          printerState.error!.toLowerCase().contains('settings')
                              ? 'Open Settings'
                              : null,
                      onAction:
                          () =>
                              ref
                                  .read(printerProvider.notifier)
                                  .openSystemAppSettings(),
                    ),
                    const SizedBox(height: 12),
                  ] else if (printerState.statusMessage != null) ...[
                    _buildBanner(
                      context,
                      icon: Icons.check_circle_outline,
                      color: AppTheme.successGreen,
                      text: printerState.statusMessage!,
                    ),
                    const SizedBox(height: 12),
                  ],

                  // Saved Printer Card
                  if (config.hasSavedPrinter) ...[
                    _buildSavedPrinterCard(context, printerState),
                    const SizedBox(height: 16),
                  ],

                  // Paper Size Selection (58mm / 80mm)
                  Text(
                    'Thermal Paper Width',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children:
                        ThermalPaperSize.values.map((size) {
                          final selected = config.paperSize == size;
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: size == ThermalPaperSize.mm58 ? 8 : 0,
                              ),
                              child: ChoiceChip(
                                label: Center(
                                  child: Text(
                                    '${size.label} (${size.charsPerLine} cols)',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color:
                                          selected
                                              ? Colors.white
                                              : AppTheme.getPrimaryTextColor(
                                                context,
                                              ),
                                    ),
                                  ),
                                ),
                                selected: selected,
                                selectedColor: AppTheme.primaryBlue,
                                onSelected:
                                    (_) => ref
                                        .read(printerProvider.notifier)
                                        .updatePaperSize(size),
                              ),
                            ),
                          );
                        }).toList(),
                  ),

                  const SizedBox(height: 16),

                  // Print Mode Selection (ESC/POS Text vs PDF Image)
                  Text(
                    'Print Mode',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getPrimaryTextColor(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children:
                        PrintMode.values.map((mode) {
                          final selected = config.printMode == mode;
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: mode == PrintMode.escPosText ? 8 : 0,
                              ),
                              child: ChoiceChip(
                                label: Center(
                                  child: Text(
                                    mode.label,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color:
                                          selected
                                              ? Colors.white
                                              : AppTheme.getPrimaryTextColor(
                                                context,
                                              ),
                                    ),
                                  ),
                                ),
                                selected: selected,
                                selectedColor: AppTheme.primaryBlue,
                                onSelected:
                                    (_) => ref
                                        .read(printerProvider.notifier)
                                        .updatePrintMode(mode),
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    config.printMode.description,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: AppTheme.getSecondaryTextColor(context),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Immediate Print Toggle
                  Material(
                    type: MaterialType.transparency,
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Immediate Print (Skip Preview)',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.getPrimaryTextColor(context),
                        ),
                      ),
                      subtitle: Text(
                        config.immediatePrint
                            ? 'Prints directly after Sale, Order or Collection'
                            : 'Shows receipt preview dialog with Print button',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.getSecondaryTextColor(context),
                        ),
                      ),
                      value: config.immediatePrint,
                      onChanged:
                          (val) => ref
                              .read(printerProvider.notifier)
                              .updateImmediatePrint(val),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Collapsible Receipt Header Customization
                  InkWell(
                    onTap: () {
                      setState(() => _showHeaderEditor = !_showHeaderEditor);
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Icon(
                            Icons.receipt_long_outlined,
                            size: 18,
                            color: AppTheme.primaryBlue,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Receipt Logo & Header Details',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                          ),
                          Icon(
                            _showHeaderEditor
                                ? Icons.expand_less
                                : Icons.expand_more,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_showHeaderEditor) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.getSurfaceColor(context),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTheme.getBorderColor(context),
                        ),
                      ),
                      child: Column(
                        children: [
                          Material(
                            type: MaterialType.transparency,
                            child: SwitchListTile(
                              contentPadding: EdgeInsets.zero,
                              title: const Text(
                                'Print Company Logo',
                                style: TextStyle(fontSize: 14),
                              ),
                              subtitle: const Text(
                                'Monochrome logo at top of receipt',
                                style: TextStyle(fontSize: 12),
                              ),
                              value: _printLogo,
                              onChanged: (val) => setState(() => _printLogo = val),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _addressController,
                            decoration: const InputDecoration(
                              labelText: 'Company Address (optional)',
                              hintText: 'e.g. No. 123, Main Street, Colombo',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              labelText: 'Company Hotline / Tel (optional)',
                              hintText: 'e.g. 011-2345678',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                ref
                                    .read(printerProvider.notifier)
                                    .updateHeaderSettings(
                                      address: _addressController.text,
                                      phone: _phoneController.text,
                                      printLogo: _printLogo,
                                    );
                              },
                              icon: const Icon(Icons.save_outlined, size: 18),
                              label: const Text('Save Header Settings'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 16),

                  // Paired Devices Header + Scan button
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Paired Bluetooth Printers',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.getPrimaryTextColor(context),
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed:
                            printerState.isScanning
                                ? null
                                : () =>
                                    ref
                                        .read(printerProvider.notifier)
                                        .scanPairedPrinters(),
                        icon:
                            printerState.isScanning
                                ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                                : const Icon(Icons.refresh, size: 18),
                        label: Text(
                          printerState.isScanning ? 'Scanning...' : 'Scan',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  if (printerState.isScanning &&
                      printerState.availableDevices.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 28),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (printerState.availableDevices.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.getSurfaceColor(context),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTheme.getBorderColor(context),
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.bluetooth_searching,
                            size: 36,
                            color: AppTheme.getSecondaryTextColor(context),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No paired printers found',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.getPrimaryTextColor(context),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Pair your Bluetooth thermal printer in Android Bluetooth Settings, then tap Scan.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.getSecondaryTextColor(context),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: printerState.availableDevices.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final device = printerState.availableDevices[index];
                        final isSaved =
                            config.macAddress == device.macAddress;
                        final isThisConnecting =
                            printerState.isConnecting &&
                            printerState.connectingMac == device.macAddress;

                        return Container(
                          decoration: BoxDecoration(
                            color:
                                isSaved
                                    ? AppTheme.primaryBlue.withValues(
                                      alpha: 0.08,
                                    )
                                    : AppTheme.getSurfaceColor(context),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color:
                                  isSaved
                                      ? AppTheme.primaryBlue
                                      : AppTheme.getBorderColor(context),
                            ),
                          ),
                          child: Material(
                            type: MaterialType.transparency,
                            borderRadius: BorderRadius.circular(12),
                            child: ListTile(
                            leading: Icon(
                              Icons.print_outlined,
                              color:
                                  isSaved
                                      ? AppTheme.primaryBlue
                                      : AppTheme.getSecondaryTextColor(context),
                            ),
                            title: Text(
                              device.name,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                            subtitle: Text(
                              device.macAddress,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                            trailing:
                                isThisConnecting
                                    ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                    : ElevatedButton(
                                      onPressed:
                                          printerState.isConnecting ||
                                                  printerState.isPrinting
                                              ? null
                                              : () async {
                                                await ref
                                                    .read(
                                                      printerProvider.notifier,
                                                    )
                                                    .connectAndSavePrinter(
                                                      device,
                                                      autoTestPrint: true,
                                                    );
                                              },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            isSaved && printerState.isConnected
                                                ? AppTheme.successGreen
                                                : AppTheme.primaryBlue,
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        minimumSize: Size.zero,
                                      ),
                                        child: Text(
                                          isSaved && printerState.isConnected
                                              ? 'Reconnect'
                                              : 'Connect',
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ),
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavedPrinterCard(
    BuildContext context,
    PrinterState printerState,
  ) {
    final config = printerState.config;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.primaryBlue.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppTheme.primaryBlue.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.print, color: AppTheme.primaryBlue, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      config.displayName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppTheme.getPrimaryTextColor(context),
                      ),
                    ),
                    Text(
                      '${config.macAddress} • ${config.paperSize.label}',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color:
                      printerState.isConnected
                          ? AppTheme.successGreen
                          : AppTheme.warningAmber,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  printerState.isConnected ? 'Connected' : 'Saved',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed:
                      printerState.isPrinting || printerState.isConnecting
                          ? null
                          : () =>
                              ref
                                  .read(printerProvider.notifier)
                                  .printTestReceipt(),
                  icon:
                      printerState.isPrinting
                          ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                          : const Icon(Icons.print_outlined, size: 18),
                  label: Text(
                    printerState.isPrinting ? 'Printing...' : 'Test Print',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryBlue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed:
                    printerState.isPrinting || printerState.isConnecting
                        ? null
                        : () =>
                            ref
                                .read(printerProvider.notifier)
                                .disconnectAndForget(),
                icon: const Icon(Icons.link_off, size: 18),
                label: const Text('Remove'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.errorRed,
                  side: BorderSide(
                    color: AppTheme.errorRed.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBanner(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String text,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 12.5, color: color),
            ),
          ),
          if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              child: Text(actionLabel),
            ),
        ],
      ),
    );
  }
}
