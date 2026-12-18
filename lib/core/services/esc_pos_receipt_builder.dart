import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/services.dart';
// import 'package:image/image.dart' as img;
import 'package:intl/intl.dart';
import 'package:mobile_sales_app/business_logic/models/printer_config.dart';
import 'package:mobile_sales_app/business_logic/models/receipt_template_models.dart';

class EscPosReceiptBuilder {
  // static const String _logoAssetPath = 'assets/images/logo_monochrome.png';
  final NumberFormat _currency = NumberFormat('#,##0.00');
  final DateFormat _dateTimeFormat = DateFormat('yyyy-MM-dd HH:mm:ss');

  CapabilityProfile? _cachedProfile;
  // final Map<int, img.Image?> _cachedLogos = {};

  Future<CapabilityProfile> _getProfile() async {
    _cachedProfile ??= await CapabilityProfile.load();
    return _cachedProfile!;
  }

  // Future<img.Image?> _loadLogo(int maxWidthPx) async {
  //   if (_cachedLogos.containsKey(maxWidthPx)) {
  //     return _cachedLogos[maxWidthPx];
  //   }
  //   try {
  //     final byteData = await rootBundle.load(_logoAssetPath);
  //     final rawBytes = byteData.buffer.asUint8List();
  //     final decoded = img.decodeImage(rawBytes);
  //     if (decoded == null) {
  //       _cachedLogos[maxWidthPx] = null;
  //       return null;
  //     }
  //
  //     // Composite onto white background if image has alpha channel
  //     final flattened = img.Image(width: decoded.width, height: decoded.height);
  //     img.fill(flattened, color: img.ColorRgb8(255, 255, 255));
  //     img.compositeImage(flattened, decoded);
  //
  //     // Ensure final width is strictly divisible by 8 (esc_pos_utils_plus bug
  //     // throws "Cannot add to a fixed-length list" when width % 8 != 0).
  //     final cappedWidth =
  //         flattened.width > maxWidthPx ? maxWidthPx : flattened.width;
  //     final alignedWidth = (cappedWidth ~/ 8) * 8;
  //     final safeWidth = alignedWidth < 8 ? 8 : alignedWidth;
  //
  //     final resized =
  //         flattened.width != safeWidth
  //             ? img.copyResize(flattened, width: safeWidth)
  //             : flattened;
  //
  //     _cachedLogos[maxWidthPx] = resized;
  //     return resized;
  //   } catch (e) {
  //     if (kDebugMode) {
  //       debugPrint('EscPosReceiptBuilder: Could not load logo asset: $e');
  //     }
  //     _cachedLogos[maxWidthPx] = null;
  //     return null;
  //   }
  // }

  /// Build a professional Test Print receipt sent right after connecting or manually from Settings.
  Future<List<int>> buildTestReceipt({
    required SavedPrinterConfig config,
    String companyName = 'NELSONS',
    String? operatorName,
    String? branchName,
  }) async {
    final profile = await _getProfile();
    final generator = Generator(config.paperSize.escPosPaperSize, profile);
    final List<int> bytes = [];

    bytes.addAll(generator.reset());

    // Optional monochrome logo (temporarily commented out)
    // if (config.printLogo) {
    //   final logo = await _loadLogo(config.paperSize.logoMaxWidthPx);
    //   if (logo != null) {
    //     bytes.addAll(generator.imageRaster(logo, align: PosAlign.center));
    //     bytes.addAll(generator.feed(1));
    //   }
    // }

    // Company Header
    bytes.addAll(
      generator.text(
        _sanitize(companyName.toUpperCase()),
        styles: const PosStyles(
          align: PosAlign.center,
          bold: true,
          height: PosTextSize.size2,
          width: PosTextSize.size1,
        ),
      ),
    );
    if (config.companyAddress.trim().isNotEmpty) {
      bytes.addAll(
        generator.text(
          _sanitize(config.companyAddress.trim()),
          styles: const PosStyles(align: PosAlign.center),
        ),
      );
    }
    if (config.companyPhone.trim().isNotEmpty) {
      bytes.addAll(
        generator.text(
          'Tel: ${_sanitize(config.companyPhone.trim())}',
          styles: const PosStyles(align: PosAlign.center),
        ),
      );
    }

    bytes.addAll(generator.hr(ch: '='));
    bytes.addAll(
      generator.text(
        'PRINTER TEST RECEIPT',
        styles: const PosStyles(align: PosAlign.center, bold: true),
      ),
    );
    bytes.addAll(generator.hr(ch: '='));

    bytes.addAll(_keyValueRow(generator, 'Printer:', config.displayName));
    bytes.addAll(
      _keyValueRow(generator, 'MAC:', config.macAddress ?? 'Not Configured'),
    );
    bytes.addAll(
      _keyValueRow(
        generator,
        'Paper Size:',
        '${config.paperSize.label} (${config.paperSize.charsPerLine} cols)',
      ),
    );
    bytes.addAll(
      _keyValueRow(
        generator,
        'Date/Time:',
        _dateTimeFormat.format(DateTime.now()),
      ),
    );
    if (operatorName != null && operatorName.trim().isNotEmpty) {
      bytes.addAll(_keyValueRow(generator, 'Operator:', operatorName.trim()));
    }

    bytes.addAll(generator.hr());
    bytes.addAll(
      generator.text(
        'Connection Successful!',
        styles: const PosStyles(align: PosAlign.center, bold: true),
      ),
    );
    bytes.addAll(
      generator.text(
        'Printer is ready for Sales & Receipts',
        styles: const PosStyles(align: PosAlign.center),
      ),
    );
    bytes.addAll(generator.hr());
    bytes.addAll(
      generator.text(
        'powered by www.softmaster.lk',
        styles: const PosStyles(
          align: PosAlign.center,
          fontType: PosFontType.fontB,
        ),
      ),
    );

    bytes.addAll(generator.feed(3));
    bytes.addAll(generator.cut());
    return bytes;
  }

  /// Build a professional Sales Invoice or Collection Receipt in ESC/POS format.
  Future<List<int>> buildReceipt({
    required ReceiptData data,
    required SavedPrinterConfig config,
  }) async {
    final profile = await _getProfile();
    final generator = Generator(config.paperSize.escPosPaperSize, profile);
    final List<int> bytes = [];

    bytes.addAll(generator.reset());

    // 1. Optional Monochrome Logo (temporarily commented out)
    // if (config.printLogo) {
    //   final logo = await _loadLogo(config.paperSize.logoMaxWidthPx);
    //   if (logo != null) {
    //     bytes.addAll(generator.imageRaster(logo, align: PosAlign.center));
    //     bytes.addAll(generator.feed(1));
    //   }
    // }

    // 2. Company Header
    bytes.addAll(
      generator.text(
        _sanitize(data.companyInfo.name.toUpperCase()),
        styles: const PosStyles(
          align: PosAlign.center,
          bold: true,
          height: PosTextSize.size2,
          width: PosTextSize.size1,
        ),
      ),
    );
    if (data.companyInfo.address.trim().isNotEmpty) {
      bytes.addAll(
        generator.text(
          _sanitize(data.companyInfo.address.trim()),
          styles: const PosStyles(align: PosAlign.center),
        ),
      );
    }
    if (data.companyInfo.telephone.trim().isNotEmpty) {
      bytes.addAll(
        generator.text(
          'Tel: ${_sanitize(data.companyInfo.telephone.trim())}',
          styles: const PosStyles(align: PosAlign.center),
        ),
      );
    }

    bytes.addAll(generator.hr(ch: '='));

    // 3. Document Title & Copy Badge
    final docTitle = data.isOrder
        ? 'SALES ORDER'
        : data.isSales
        ? 'SALES INVOICE'
        : 'COLLECTION RECEIPT';
    bytes.addAll(
      generator.text(
        docTitle,
        styles: const PosStyles(align: PosAlign.center, bold: true),
      ),
    );
    if (data.isDuplicate) {
      bytes.addAll(
        generator.text(
          '*** DUPLICATE COPY ***',
          styles: const PosStyles(align: PosAlign.center, bold: true),
        ),
      );
    }
    bytes.addAll(generator.hr(ch: '='));

    // 4. Receipt / Invoice / Order Metadata
    bytes.addAll(
      _keyValueRow(
        generator,
        data.isOrder
            ? 'Order No:'
            : data.isSales
            ? 'Invoice No:'
            : 'Receipt No:',
        data.referenceNo,
        boldValue: true,
      ),
    );
    if (data.agreementNo.trim().isNotEmpty) {
      bytes.addAll(
        _keyValueRow(
          generator,
          data.isSales ? 'Sales No:' : 'Agr / Ref:',
          data.agreementNo,
        ),
      );
    }
    bytes.addAll(_keyValueRow(generator, 'Date:', '${data.date} ${data.time}'));
    if (data.operator.trim().isNotEmpty) {
      bytes.addAll(_keyValueRow(generator, 'Operator:', data.operator.trim()));
    }

    bytes.addAll(generator.hr());

    // 5. Customer Info
    bytes.addAll(
      generator.text(
        'CUSTOMER: ${_sanitize(data.customerName)}',
        styles: const PosStyles(bold: true),
      ),
    );
    if (data.customerAddress.trim().isNotEmpty) {
      bytes.addAll(
        generator.text('ADDR: ${_sanitize(data.customerAddress.trim())}'),
      );
    }
    if (data.customerPhone != null && data.customerPhone!.trim().isNotEmpty) {
      bytes.addAll(
        generator.text('TEL : ${_sanitize(data.customerPhone!.trim())}'),
      );
    }

    bytes.addAll(generator.hr());

    // 6. Items Section (Sales Invoice / Sales Order) or Description (Collection)
    if (data.hasLineItems && data.items.isNotEmpty) {
      bytes.addAll(_buildSalesItemsTable(generator, data.items));
      bytes.addAll(generator.hr());
      bytes.addAll(_buildSalesTotals(generator, data));
    } else if (data.hasLineItems && data.itemName.trim().isNotEmpty) {
      bytes.addAll(
        generator.text('ITEMS:', styles: const PosStyles(bold: true)),
      );
      bytes.addAll(generator.text(_sanitize(data.itemName)));
      bytes.addAll(generator.hr());
      bytes.addAll(_buildSalesTotals(generator, data));
    } else {
      bytes.addAll(
        _keyValueRow(
          generator,
          'Description:',
          data.itemName.trim().isEmpty ? 'Collection Payment' : data.itemName,
        ),
      );
      bytes.addAll(generator.hr());
      bytes.addAll(_buildCollectionSummary(generator, data));
    }

    // 7. Payment Breakdown (omitted for Sales Orders)
    if (!data.isOrder) {
      bytes.addAll(generator.hr());
      bytes.addAll(_buildPaymentBreakdown(generator, data));

      // 8. Cheque Details (if any)
      if (data.paymentBreakdown.hasCheques) {
        bytes.addAll(generator.hr());
        bytes.addAll(
          _buildChequeDetails(generator, data.paymentBreakdown.cheques),
        );
      }
    }

    // 9. Amount in Words
    if (data.amountInWords.trim().isNotEmpty) {
      bytes.addAll(generator.hr());
      bytes.addAll(
        generator.text(
          'In Words: ${_sanitize(data.amountInWords.trim())}',
          styles: const PosStyles(align: PosAlign.center),
        ),
      );
    }

    bytes.addAll(generator.hr(ch: '='));

    // 10. Footer
    bytes.addAll(generator.feed(1));
    bytes.addAll(
      generator.text(
        'Thank you for your business!',
        styles: const PosStyles(align: PosAlign.center, bold: true),
      ),
    );
    bytes.addAll(
      generator.text(
        'powered by www.softmaster.lk',
        styles: const PosStyles(
          align: PosAlign.center,
          fontType: PosFontType.fontB,
        ),
      ),
    );

    bytes.addAll(generator.feed(3));
    bytes.addAll(generator.cut());
    return bytes;
  }

  List<int> _buildSalesItemsTable(
    Generator generator,
    List<ReceiptLineItem> items,
  ) {
    final List<int> bytes = [];

    // Table header
    bytes.addAll(
      generator.row([
        PosColumn(
          text: 'ITEM / QTY x RATE',
          width: 8,
          styles: const PosStyles(bold: true, align: PosAlign.left),
        ),
        PosColumn(
          text: 'AMOUNT',
          width: 4,
          styles: const PosStyles(bold: true, align: PosAlign.right),
        ),
      ]),
    );
    bytes.addAll(generator.hr());

    for (final item in items) {
      final tag = item.isReturn ? ' [RET]' : '';
      bytes.addAll(
        generator.text(
          '${_sanitize(item.description)}$tag',
          styles: const PosStyles(bold: true),
        ),
      );

      final qtyStr = _formatQty(item.qty);
      final priceStr = _currency.format(item.unitPrice);
      final totalStr = item.isReturn
          ? '-${_currency.format(item.lineTotal.abs())}'
          : _currency.format(item.lineTotal);

      bytes.addAll(
        generator.row([
          PosColumn(
            text: '  $qtyStr x $priceStr',
            width: 7,
            styles: const PosStyles(align: PosAlign.left),
          ),
          PosColumn(
            text: totalStr,
            width: 5,
            styles: const PosStyles(align: PosAlign.right),
          ),
        ]),
      );

      if (item.freeQty > 0) {
        bytes.addAll(
          generator.text(
            '  + Free Qty: ${_formatQty(item.freeQty)}',
            styles: const PosStyles(fontType: PosFontType.fontB),
          ),
        );
      }
    }

    return bytes;
  }

  List<int> _buildSalesTotals(Generator generator, ReceiptData data) {
    final List<int> bytes = [];

    if (data.grossAmount > 0 &&
        (data.discountAmount > 0 || data.returnTotal > 0)) {
      bytes.addAll(_amountRow(generator, 'Sub Total:', data.grossAmount));
    }
    if (data.discountAmount > 0) {
      bytes.addAll(_amountRow(generator, 'Discount:', -data.discountAmount));
    }
    if (data.returnTotal > 0) {
      bytes.addAll(_amountRow(generator, 'Returns:', -data.returnTotal));
    }

    bytes.addAll(
      generator.row([
        PosColumn(
          text: 'NET TOTAL:',
          width: 6,
          styles: const PosStyles(
            bold: true,
            height: PosTextSize.size2,
            width: PosTextSize.size1,
          ),
        ),
        PosColumn(
          text: 'Rs.${_currency.format(data.totalOutstanding)}',
          width: 6,
          styles: const PosStyles(
            bold: true,
            align: PosAlign.right,
            height: PosTextSize.size2,
            width: PosTextSize.size1,
          ),
        ),
      ]),
    );

    return bytes;
  }

  List<int> _buildCollectionSummary(Generator generator, ReceiptData data) {
    final List<int> bytes = [];
    bytes.addAll(_amountRow(generator, 'Outstanding:', data.totalOutstanding));
    bytes.addAll(
      _amountRow(generator, 'Amount Paid:', data.paidAmount, bold: true),
    );
    final remaining = data.balance > 0 ? data.balance : 0.0;
    bytes.addAll(_amountRow(generator, 'Balance Due:', remaining, bold: true));
    return bytes;
  }

  List<int> _buildPaymentBreakdown(Generator generator, ReceiptData data) {
    final List<int> bytes = [];
    final breakdown = data.paymentBreakdown;

    bytes.addAll(
      generator.text('PAYMENT DETAILS', styles: const PosStyles(bold: true)),
    );

    if (breakdown.hasCash) {
      bytes.addAll(_amountRow(generator, 'Cash Paid:', breakdown.cashAmount));
    }
    if (breakdown.hasCheques) {
      bytes.addAll(
        _amountRow(
          generator,
          'Cheque (${breakdown.chequeCount}):',
          breakdown.chequeAmount,
        ),
      );
    }
    if (breakdown.hasCredit) {
      bytes.addAll(
        _amountRow(generator, 'Credit Amount:', breakdown.creditAmount),
      );
    }

    bytes.addAll(
      _amountRow(generator, 'TOTAL PAID:', data.paidAmount, bold: true),
    );

    if (data.isSales && data.balance > 0.005) {
      bytes.addAll(
        _amountRow(generator, 'Balance Due:', data.balance, bold: true),
      );
    }

    return bytes;
  }

  List<int> _buildChequeDetails(Generator generator, List<ChequeInfo> cheques) {
    final List<int> bytes = [];
    bytes.addAll(
      generator.text('CHEQUE DETAILS', styles: const PosStyles(bold: true)),
    );

    for (int i = 0; i < cheques.length; i++) {
      final chq = cheques[i];
      bytes.addAll(
        generator.text(
          '${i + 1}. Chq# ${_sanitize(chq.chequeNo)} (${_sanitize(chq.chequeDate)})',
          styles: const PosStyles(bold: true),
        ),
      );
      if (chq.bank != null && chq.bank!.trim().isNotEmpty) {
        final branchPart = (chq.branch != null && chq.branch!.trim().isNotEmpty)
            ? ' / ${chq.branch!.trim()}'
            : '';
        bytes.addAll(
          generator.text(
            '   Bank: ${_sanitize(chq.bank!.trim() + branchPart)}',
          ),
        );
      }
      if (chq.accountNo != null && chq.accountNo!.trim().isNotEmpty) {
        bytes.addAll(
          generator.text('   Acc : ${_sanitize(chq.accountNo!.trim())}'),
        );
      }
      bytes.addAll(_amountRow(generator, '   Amount:', chq.amount));
    }
    return bytes;
  }

  List<int> _keyValueRow(
    Generator generator,
    String label,
    String value, {
    bool boldValue = false,
  }) {
    return generator.row([
      PosColumn(
        text: _sanitize(label),
        width: 5,
        styles: const PosStyles(align: PosAlign.left),
      ),
      PosColumn(
        text: _sanitize(value),
        width: 7,
        styles: PosStyles(align: PosAlign.right, bold: boldValue),
      ),
    ]);
  }

  List<int> _amountRow(
    Generator generator,
    String label,
    double amount, {
    bool bold = false,
  }) {
    final formatted = amount < 0
        ? '-Rs.${_currency.format(amount.abs())}'
        : 'Rs.${_currency.format(amount)}';
    return generator.row([
      PosColumn(
        text: _sanitize(label),
        width: 6,
        styles: PosStyles(align: PosAlign.left, bold: bold),
      ),
      PosColumn(
        text: formatted,
        width: 6,
        styles: PosStyles(align: PosAlign.right, bold: bold),
      ),
    ]);
  }

  String _formatQty(double qty) {
    if (qty == qty.truncateToDouble()) {
      return qty.toInt().toString();
    }
    return qty.toStringAsFixed(2);
  }

  /// Keeps printable ASCII safe for standard ESC/POS thermal printers.
  String _sanitize(String input) {
    return input
        .replaceAll('\r', '')
        .replaceAll(RegExp(r'[^\x20-\x7E\n]'), ' ');
  }
}
