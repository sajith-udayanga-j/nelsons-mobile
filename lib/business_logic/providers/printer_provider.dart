import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/printer_config.dart';
import 'package:mobile_sales_app/business_logic/models/receipt_template_models.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/user_data_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart'
    show AppDatabase;
import 'package:mobile_sales_app/core/services/app_diagnostic_logger.dart';
import 'package:mobile_sales_app/core/services/bluetooth_printer_service.dart';
import 'package:mobile_sales_app/core/services/esc_pos_receipt_builder.dart';
import 'package:mobile_sales_app/core/services/pdf_receipt_builder.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrinterState {
  final SavedPrinterConfig config;
  final List<BluetoothPrinterDevice> availableDevices;
  final bool isScanning;
  final bool isConnecting;
  final bool isPrinting;
  final bool isConnected;
  final String? connectingMac;
  final String? error;
  final String? statusMessage;

  const PrinterState({
    this.config = const SavedPrinterConfig(),
    this.availableDevices = const [],
    this.isScanning = false,
    this.isConnecting = false,
    this.isPrinting = false,
    this.isConnected = false,
    this.connectingMac,
    this.error,
    this.statusMessage,
  });

  bool get hasSavedPrinter => config.hasSavedPrinter;

  PrinterState copyWith({
    SavedPrinterConfig? config,
    List<BluetoothPrinterDevice>? availableDevices,
    bool? isScanning,
    bool? isConnecting,
    bool? isPrinting,
    bool? isConnected,
    String? connectingMac,
    bool clearConnectingMac = false,
    String? error,
    bool clearError = false,
    String? statusMessage,
    bool clearStatusMessage = false,
  }) {
    return PrinterState(
      config: config ?? this.config,
      availableDevices: availableDevices ?? this.availableDevices,
      isScanning: isScanning ?? this.isScanning,
      isConnecting: isConnecting ?? this.isConnecting,
      isPrinting: isPrinting ?? this.isPrinting,
      isConnected: isConnected ?? this.isConnected,
      connectingMac:
          clearConnectingMac ? null : (connectingMac ?? this.connectingMac),
      error: clearError ? null : (error ?? this.error),
      statusMessage:
          clearStatusMessage ? null : (statusMessage ?? this.statusMessage),
    );
  }
}

class PrinterNotifier extends StateNotifier<PrinterState> {
  static const String _keyPrinterName = 'bt_printer_name';
  static const String _keyPrinterMac = 'bt_printer_mac';
  static const String _keyPaperSize = 'bt_printer_paper_size';
  static const String _keyPrintMode = 'bt_printer_mode';
  static const String _keyImmediatePrint = 'bt_printer_immediate_print';
  static const String _keyCompanyAddress = 'bt_printer_company_address';
  static const String _keyCompanyPhone = 'bt_printer_company_phone';
  static const String _keyPrintLogo = 'bt_printer_print_logo';

  final BluetoothPrinterService _bluetoothService;
  final EscPosReceiptBuilder _receiptBuilder;
  final PdfReceiptBuilder _pdfReceiptBuilder;
  final AppDatabase _database;
  final Ref _ref;

  PrinterNotifier(
    this._bluetoothService,
    this._receiptBuilder,
    this._pdfReceiptBuilder,
    this._database,
    this._ref,
  ) : super(const PrinterState()) {
    loadSavedConfig();
  }

  Future<void> loadSavedConfig() async {
    final prefs = await SharedPreferences.getInstance();
    final config = SavedPrinterConfig(
      name: prefs.getString(_keyPrinterName),
      macAddress: prefs.getString(_keyPrinterMac),
      paperSize: ThermalPaperSize.fromStorage(prefs.getString(_keyPaperSize)),
      printMode: PrintMode.fromStorage(prefs.getString(_keyPrintMode)),
      immediatePrint: prefs.getBool(_keyImmediatePrint) ?? false,
      companyAddress: prefs.getString(_keyCompanyAddress) ?? '',
      companyPhone: prefs.getString(_keyCompanyPhone) ?? '',
      printLogo: prefs.getBool(_keyPrintLogo) ?? true,
    );

    final connected = await _bluetoothService.isConnected();
    state = state.copyWith(
      config: config,
      isConnected: connected && config.hasSavedPrinter,
    );
  }

  Future<void> _persistConfig(SavedPrinterConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    if (config.name != null) {
      await prefs.setString(_keyPrinterName, config.name!);
    } else {
      await prefs.remove(_keyPrinterName);
    }
    if (config.macAddress != null) {
      await prefs.setString(_keyPrinterMac, config.macAddress!);
    } else {
      await prefs.remove(_keyPrinterMac);
    }
    await prefs.setString(_keyPaperSize, config.paperSize.name);
    await prefs.setString(_keyPrintMode, config.printMode.name);
    await prefs.setBool(_keyImmediatePrint, config.immediatePrint);
    await prefs.setString(_keyCompanyAddress, config.companyAddress);
    await prefs.setString(_keyCompanyPhone, config.companyPhone);
    await prefs.setBool(_keyPrintLogo, config.printLogo);
  }

  Future<void> refreshConnectionStatus() async {
    final connected = await _bluetoothService.isConnected();
    state = state.copyWith(
      isConnected: connected && state.config.hasSavedPrinter,
    );
  }

  Future<void> scanPairedPrinters() async {
    state = state.copyWith(
      isScanning: true,
      clearError: true,
      clearStatusMessage: true,
    );

    try {
      final devices = await _bluetoothService.getPairedDevices();
      final connected = await _bluetoothService.isConnected();
      state = state.copyWith(
        availableDevices: devices,
        isScanning: false,
        isConnected: connected && state.config.hasSavedPrinter,
        statusMessage:
            devices.isEmpty
                ? 'No paired Bluetooth devices found. Pair your printer in Android Bluetooth Settings first.'
                : 'Found ${devices.length} paired Bluetooth device(s).',
      );
    } catch (e, st) {
      AppDiagnosticLogger.instance.logError(
        'PRINT',
        'Bluetooth scan failed: $e',
        stackTrace: st,
      );
      state = state.copyWith(
        isScanning: false,
        error: e.toString(),
      );
    }
  }

  /// Connects to [device], saves it in SharedPreferences, and automatically
  /// triggers a professional Test Print if [autoTestPrint] is true.
  Future<bool> connectAndSavePrinter(
    BluetoothPrinterDevice device, {
    bool autoTestPrint = true,
  }) async {
    state = state.copyWith(
      isConnecting: true,
      connectingMac: device.macAddress,
      clearError: true,
      clearStatusMessage: true,
    );

    try {
      await _bluetoothService.connect(device.macAddress);

      final updatedConfig = state.config.copyWith(
        name: device.name,
        macAddress: device.macAddress,
      );
      await _persistConfig(updatedConfig);

      state = state.copyWith(
        config: updatedConfig,
        isConnecting: false,
        clearConnectingMac: true,
        isConnected: true,
        statusMessage: 'Connected to ${device.name}.',
      );

      if (autoTestPrint) {
        final testOk = await printTestReceipt();
        if (testOk) {
          state = state.copyWith(
            statusMessage:
                'Connected to ${device.name} and test print completed!',
          );
        }
        return testOk;
      }

      return true;
    } catch (e, st) {
      AppDiagnosticLogger.instance.logError(
        'PRINT',
        'Printer connect failed (${device.macAddress}): $e',
        stackTrace: st,
      );
      state = state.copyWith(
        isConnecting: false,
        clearConnectingMac: true,
        isConnected: false,
        error: e.toString(),
      );
      return false;
    }
  }

  Future<void> updatePaperSize(ThermalPaperSize paperSize) async {
    final updated = state.config.copyWith(paperSize: paperSize);
    await _persistConfig(updated);
    state = state.copyWith(config: updated);
  }

  Future<void> updatePrintMode(PrintMode printMode) async {
    final updated = state.config.copyWith(printMode: printMode);
    await _persistConfig(updated);
    state = state.copyWith(config: updated);
  }

  Future<void> updateImmediatePrint(bool immediatePrint) async {
    final updated = state.config.copyWith(immediatePrint: immediatePrint);
    await _persistConfig(updated);
    state = state.copyWith(config: updated);
  }

  Future<void> updateHeaderSettings({
    required String address,
    required String phone,
    required bool printLogo,
  }) async {
    final updated = state.config.copyWith(
      companyAddress: address.trim(),
      companyPhone: phone.trim(),
      printLogo: printLogo,
    );
    await _persistConfig(updated);
    state = state.copyWith(
      config: updated,
      statusMessage: 'Printer receipt settings saved.',
    );
  }

  Future<void> disconnectAndForget() async {
    await _bluetoothService.disconnect();
    final cleared = state.config.copyWith(clearPrinter: true);
    await _persistConfig(cleared);
    state = state.copyWith(
      config: cleared,
      isConnected: false,
      clearError: true,
      statusMessage: 'Printer disconnected and removed.',
    );
  }

  Future<bool> openSystemAppSettings() =>
      _bluetoothService.openSystemAppSettings();

  Future<String> _resolveCompanyName() async {
    try {
      final companies = await _database.companyDao.getAllCompanies();
      if (companies.isNotEmpty && companies.first.name.trim().isNotEmpty) {
        return companies.first.name.trim();
      }
    } catch (_) {
      // Fall back to default
    }
    return 'NELSONS';
  }

  /// Sends a professional Test Print to the saved printer (auto-reconnecting if needed).
  Future<bool> printTestReceipt() async {
    if (!state.config.hasSavedPrinter) {
      state = state.copyWith(
        error: 'No saved Bluetooth printer. Please select and connect a printer first.',
      );
      return false;
    }

    state = state.copyWith(
      isPrinting: true,
      clearError: true,
      clearStatusMessage: true,
    );

    try {
      final companyName = await _resolveCompanyName();
      final userData = _ref.read(userDataProvider).valueOrNull;

      final bytes =
          state.config.printMode == PrintMode.pdfImage
              ? await _pdfReceiptBuilder.buildTestReceiptEscPos(
                config: state.config,
                companyName: companyName,
                operatorName: userData?.userName,
                branchName: userData?.branch,
              )
              : await _receiptBuilder.buildTestReceipt(
                config: state.config,
                companyName: companyName,
                operatorName: userData?.userName,
                branchName: userData?.branch,
              );

      await _bluetoothService.printBytes(
        bytes,
        fallbackMacAddress: state.config.macAddress,
      );

      state = state.copyWith(
        isPrinting: false,
        isConnected: true,
        statusMessage: 'Test receipt sent to ${state.config.displayName}.',
      );
      return true;
    } catch (e, st) {
      AppDiagnosticLogger.instance.logError(
        'PRINT',
        'Test print failed: $e',
        stackTrace: st,
      );
      state = state.copyWith(
        isPrinting: false,
        isConnected: false,
        error: e.toString(),
      );
      return false;
    }
  }

  /// Prints a structured Sales or Collection [ReceiptData] to the saved Bluetooth printer.
  Future<bool> printReceipt(
    ReceiptData data, {
    bool isDuplicate = false,
  }) async {
    if (!state.config.hasSavedPrinter) {
      state = state.copyWith(
        error:
            'No Bluetooth printer configured. Please go to Settings → Setup Printer first.',
      );
      return false;
    }

    state = state.copyWith(
      isPrinting: true,
      clearError: true,
      clearStatusMessage: true,
    );

    try {
      final enrichedCompany = CompanyInfo(
        name:
            data.companyInfo.name.trim().isNotEmpty
                ? data.companyInfo.name.trim()
                : await _resolveCompanyName(),
        address:
            state.config.companyAddress.trim().isNotEmpty
                ? state.config.companyAddress.trim()
                : data.companyInfo.address,
        telephone:
            state.config.companyPhone.trim().isNotEmpty
                ? state.config.companyPhone.trim()
                : data.companyInfo.telephone,
      );

      final finalData = data.copyWith(
        isDuplicate: isDuplicate || data.isDuplicate,
        companyInfo: enrichedCompany,
      );

      final bytes =
          state.config.printMode == PrintMode.pdfImage
              ? await _pdfReceiptBuilder.buildReceiptEscPos(
                data: finalData,
                config: state.config,
              )
              : await _receiptBuilder.buildReceipt(
                data: finalData,
                config: state.config,
              );

      await _bluetoothService.printBytes(
        bytes,
        fallbackMacAddress: state.config.macAddress,
      );

      state = state.copyWith(
        isPrinting: false,
        isConnected: true,
        statusMessage:
            finalData.isDuplicate
                ? 'Duplicate copy sent to ${state.config.displayName}.'
                : 'Receipt sent to ${state.config.displayName}.',
      );
      return true;
    } catch (e, st) {
      AppDiagnosticLogger.instance.logError(
        'PRINT',
        'Receipt print failed (${data.receiptType} #${data.referenceNo}): $e',
        stackTrace: st,
      );
      state = state.copyWith(
        isPrinting: false,
        isConnected: false,
        error: e.toString(),
      );
      return false;
    }
  }

  void clearMessages() {
    state = state.copyWith(clearError: true, clearStatusMessage: true);
  }
}

final bluetoothPrinterServiceProvider = Provider<BluetoothPrinterService>((
  ref,
) {
  return BluetoothPrinterService();
});

final escPosReceiptBuilderProvider = Provider<EscPosReceiptBuilder>((ref) {
  return EscPosReceiptBuilder();
});

final pdfReceiptBuilderProvider = Provider<PdfReceiptBuilder>((ref) {
  return PdfReceiptBuilder();
});

final printerProvider = StateNotifierProvider<PrinterNotifier, PrinterState>((
  ref,
) {
  final btService = ref.read(bluetoothPrinterServiceProvider);
  final builder = ref.read(escPosReceiptBuilderProvider);
  final pdfBuilder = ref.read(pdfReceiptBuilderProvider);
  final db = ref.read(appDatabaseProvider);
  return PrinterNotifier(btService, builder, pdfBuilder, db, ref);
});
