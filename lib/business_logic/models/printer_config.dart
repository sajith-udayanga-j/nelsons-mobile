import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';

enum ThermalPaperSize {
  mm58,
  mm80;

  String get label => this == ThermalPaperSize.mm58 ? '58mm' : '80mm';

  int get charsPerLine => this == ThermalPaperSize.mm58 ? 32 : 48;

  int get logoMaxWidthPx => this == ThermalPaperSize.mm58 ? 224 : 344;

  /// Printable pixel width at 203 DPI (multiple of 8 for ESC/POS raster).
  int get rasterWidthPx => this == ThermalPaperSize.mm58 ? 384 : 576;

  PaperSize get escPosPaperSize =>
      this == ThermalPaperSize.mm58 ? PaperSize.mm58 : PaperSize.mm80;

  static ThermalPaperSize fromStorage(String? value) {
    if (value == 'mm80') return ThermalPaperSize.mm80;
    return ThermalPaperSize.mm58;
  }
}

enum PrintMode {
  escPosText,
  pdfImage;

  String get label =>
      this == PrintMode.escPosText ? 'ESC/POS Text' : 'PDF Image';

  String get description =>
      this == PrintMode.escPosText
          ? 'Fast native thermal text commands'
          : 'Universal PDF-to-image print (works on all printer brands)';

  static PrintMode fromStorage(String? value) {
    if (value == 'pdfImage') return PrintMode.pdfImage;
    return PrintMode.escPosText;
  }
}

class SavedPrinterConfig {
  final String? name;
  final String? macAddress;
  final ThermalPaperSize paperSize;
  final PrintMode printMode;
  final bool immediatePrint;
  final String companyAddress;
  final String companyPhone;
  final bool printLogo;

  const SavedPrinterConfig({
    this.name,
    this.macAddress,
    this.paperSize = ThermalPaperSize.mm58,
    this.printMode = PrintMode.escPosText,
    this.immediatePrint = false,
    this.companyAddress = '',
    this.companyPhone = '',
    this.printLogo = true,
  });

  bool get hasSavedPrinter =>
      macAddress != null && macAddress!.trim().isNotEmpty;

  String get displayName =>
      (name != null && name!.trim().isNotEmpty)
          ? name!.trim()
          : 'Thermal Printer';

  SavedPrinterConfig copyWith({
    String? name,
    String? macAddress,
    ThermalPaperSize? paperSize,
    PrintMode? printMode,
    bool? immediatePrint,
    String? companyAddress,
    String? companyPhone,
    bool? printLogo,
    bool clearPrinter = false,
  }) {
    return SavedPrinterConfig(
      name: clearPrinter ? null : (name ?? this.name),
      macAddress: clearPrinter ? null : (macAddress ?? this.macAddress),
      paperSize: paperSize ?? this.paperSize,
      printMode: printMode ?? this.printMode,
      immediatePrint: immediatePrint ?? this.immediatePrint,
      companyAddress: companyAddress ?? this.companyAddress,
      companyPhone: companyPhone ?? this.companyPhone,
      printLogo: printLogo ?? this.printLogo,
    );
  }
}
