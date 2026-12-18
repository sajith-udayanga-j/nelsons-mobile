import 'dart:typed_data';

import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
import 'package:image/image.dart' as img;
import 'package:intl/intl.dart';
import 'package:mobile_sales_app/business_logic/models/printer_config.dart';
import 'package:mobile_sales_app/business_logic/models/receipt_template_models.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfReceiptBuilder {
  static const int _sliceHeightPx = 240;
  final NumberFormat _currency = NumberFormat('#,##0.00');
  final DateFormat _dateTimeFormat = DateFormat('yyyy-MM-dd HH:mm:ss');

  CapabilityProfile? _cachedProfile;

  Future<CapabilityProfile> _getProfile() async {
    _cachedProfile ??= await CapabilityProfile.load();
    return _cachedProfile!;
  }

  PdfPageFormat _pageFormatFor(ThermalPaperSize paperSize) {
    final widthMm = paperSize == ThermalPaperSize.mm58 ? 58.0 : 80.0;
    return PdfPageFormat(
      widthMm * PdfPageFormat.mm,
      double.infinity,
      marginAll: 3 * PdfPageFormat.mm,
    );
  }

  /// Builds raw PDF bytes for a Test Print receipt.
  Future<Uint8List> buildTestPdf({
    required SavedPrinterConfig config,
    String companyName = 'NELSONS',
    String? operatorName,
    String? branchName,
  }) async {
    final doc = pw.Document();
    final is58 = config.paperSize == ThermalPaperSize.mm58;
    final baseFont = is58 ? 8.5 : 9.5;

    doc.addPage(
      pw.Page(
        pageFormat: _pageFormatFor(config.paperSize),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              pw.Text(
                companyName.toUpperCase(),
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(
                  fontSize: is58 ? 13 : 15,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              if (config.companyAddress.trim().isNotEmpty)
                pw.Text(
                  config.companyAddress.trim(),
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(fontSize: baseFont),
                ),
              if (config.companyPhone.trim().isNotEmpty)
                pw.Text(
                  'Tel: ${config.companyPhone.trim()}',
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(fontSize: baseFont),
                ),
              pw.SizedBox(height: 4),
              pw.Divider(thickness: 1.2),
              pw.Text(
                'PRINTER TEST RECEIPT (PDF)',
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(
                  fontSize: baseFont + 0.5,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Divider(thickness: 1.2),
              _pdfRow('Printer:', config.displayName, baseFont),
              _pdfRow('MAC:', config.macAddress ?? 'Not Configured', baseFont),
              _pdfRow('Paper Size:', config.paperSize.label, baseFont),
              _pdfRow('Print Mode:', config.printMode.label, baseFont),
              _pdfRow(
                'Date/Time:',
                _dateTimeFormat.format(DateTime.now()),
                baseFont,
              ),
              if (operatorName != null && operatorName.trim().isNotEmpty)
                _pdfRow('Operator:', operatorName.trim(), baseFont),
              pw.Divider(thickness: 0.8),
              pw.Text(
                'Connection Successful!',
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(
                  fontSize: baseFont + 1,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                'Universal PDF Image Mode Ready',
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(fontSize: baseFont),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                'powered by www.softmaster.lk',
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(fontSize: baseFont - 1),
              ),
            ],
          );
        },
      ),
    );

    return doc.save();
  }

  /// Builds raw PDF bytes for Sales Invoice, Sales Order, or Collection Receipt.
  Future<Uint8List> buildReceiptPdf({
    required ReceiptData data,
    required SavedPrinterConfig config,
  }) async {
    final doc = pw.Document();
    final is58 = config.paperSize == ThermalPaperSize.mm58;
    final baseFont = is58 ? 8.0 : 9.0;
    final docTitle =
        data.isOrder
            ? 'SALES ORDER'
            : data.isSales
            ? 'SALES INVOICE'
            : 'COLLECTION RECEIPT';

    doc.addPage(
      pw.Page(
        pageFormat: _pageFormatFor(config.paperSize),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              // Header
              pw.Text(
                data.companyInfo.name.toUpperCase(),
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(
                  fontSize: is58 ? 13 : 15,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              if (data.companyInfo.address.trim().isNotEmpty)
                pw.Text(
                  data.companyInfo.address.trim(),
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(fontSize: baseFont),
                ),
              if (data.companyInfo.telephone.trim().isNotEmpty)
                pw.Text(
                  'Tel: ${data.companyInfo.telephone.trim()}',
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(fontSize: baseFont),
                ),
              pw.SizedBox(height: 4),
              pw.Divider(thickness: 1.2),
              pw.Text(
                docTitle,
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(
                  fontSize: baseFont + 1,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              if (data.isDuplicate) ...[
                pw.SizedBox(height: 2),
                pw.Text(
                  '*** DUPLICATE COPY ***',
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(
                    fontSize: baseFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ],
              pw.Divider(thickness: 1.2),

              // Metadata
              _pdfRow(
                data.isOrder
                    ? 'Order No:'
                    : data.isSales
                    ? 'Invoice No:'
                    : 'Receipt No:',
                data.referenceNo,
                baseFont,
                boldValue: true,
              ),
              if (data.agreementNo.trim().isNotEmpty)
                _pdfRow(
                  data.isSales ? 'Sales No:' : 'Agr / Ref:',
                  data.agreementNo,
                  baseFont,
                ),
              _pdfRow('Date:', '${data.date} ${data.time}', baseFont),
              if (data.operator.trim().isNotEmpty)
                _pdfRow('Operator:', data.operator.trim(), baseFont),
              pw.Divider(thickness: 0.8),

              // Customer
              pw.Text(
                'CUSTOMER: ${data.customerName}',
                style: pw.TextStyle(
                  fontSize: baseFont,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              if (data.customerAddress.trim().isNotEmpty)
                pw.Text(
                  'ADDR: ${data.customerAddress.trim()}',
                  style: pw.TextStyle(fontSize: baseFont),
                ),
              if (data.customerPhone != null &&
                  data.customerPhone!.trim().isNotEmpty)
                pw.Text(
                  'TEL : ${data.customerPhone!.trim()}',
                  style: pw.TextStyle(fontSize: baseFont),
                ),
              pw.Divider(thickness: 0.8),

              // Items or Collection Summary
              if (data.hasLineItems && data.items.isNotEmpty) ...[
                _pdfRow(
                  'ITEM / QTY x RATE',
                  'AMOUNT',
                  baseFont,
                  boldLeft: true,
                  boldValue: true,
                ),
                pw.Divider(thickness: 0.5),
                ...data.items.expand((item) {
                  final tag = item.isReturn ? ' [RET]' : '';
                  final qtyStr = _formatQty(item.qty);
                  final priceStr = _currency.format(item.unitPrice);
                  final totalStr =
                      item.isReturn
                          ? '-${_currency.format(item.lineTotal.abs())}'
                          : _currency.format(item.lineTotal);
                  return [
                    pw.Text(
                      '${item.description}$tag',
                      style: pw.TextStyle(
                        fontSize: baseFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    _pdfRow('  $qtyStr x $priceStr', totalStr, baseFont),
                    if (item.freeQty > 0)
                      pw.Text(
                        '  + Free Qty: ${_formatQty(item.freeQty)}',
                        style: pw.TextStyle(fontSize: baseFont - 0.5),
                      ),
                  ];
                }),
                pw.Divider(thickness: 0.8),
                if (data.grossAmount > 0 &&
                    (data.discountAmount > 0 || data.returnTotal > 0))
                  _pdfAmountRow('Sub Total:', data.grossAmount, baseFont),
                if (data.discountAmount > 0)
                  _pdfAmountRow('Discount:', -data.discountAmount, baseFont),
                if (data.returnTotal > 0)
                  _pdfAmountRow('Returns:', -data.returnTotal, baseFont),
                _pdfAmountRow(
                  'NET TOTAL:',
                  data.totalOutstanding,
                  baseFont + 1.5,
                  bold: true,
                ),
              ] else if (data.hasLineItems &&
                  data.itemName.trim().isNotEmpty) ...[
                pw.Text(
                  'ITEMS:',
                  style: pw.TextStyle(
                    fontSize: baseFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(data.itemName, style: pw.TextStyle(fontSize: baseFont)),
                pw.Divider(thickness: 0.8),
                _pdfAmountRow(
                  'NET TOTAL:',
                  data.totalOutstanding,
                  baseFont + 1.5,
                  bold: true,
                ),
              ] else ...[
                _pdfRow(
                  'Description:',
                  data.itemName.trim().isEmpty
                      ? 'Collection Payment'
                      : data.itemName,
                  baseFont,
                ),
                pw.Divider(thickness: 0.8),
                _pdfAmountRow('Outstanding:', data.totalOutstanding, baseFont),
                _pdfAmountRow(
                  'Amount Paid:',
                  data.paidAmount,
                  baseFont,
                  bold: true,
                ),
                _pdfAmountRow(
                  'Balance Due:',
                  data.balance > 0 ? data.balance : 0.0,
                  baseFont,
                  bold: true,
                ),
              ],

              // Payment Breakdown (omitted for Sales Orders)
              if (!data.isOrder) ...[
                pw.Divider(thickness: 0.8),
                pw.Text(
                  'PAYMENT DETAILS',
                  style: pw.TextStyle(
                    fontSize: baseFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                if (data.paymentBreakdown.hasCash)
                  _pdfAmountRow(
                    'Cash Paid:',
                    data.paymentBreakdown.cashAmount,
                    baseFont,
                  ),
                if (data.paymentBreakdown.hasCheques)
                  _pdfAmountRow(
                    'Cheque (${data.paymentBreakdown.chequeCount}):',
                    data.paymentBreakdown.chequeAmount,
                    baseFont,
                  ),
                if (data.paymentBreakdown.hasCredit)
                  _pdfAmountRow(
                    'Credit Amount:',
                    data.paymentBreakdown.creditAmount,
                    baseFont,
                  ),
                _pdfAmountRow(
                  'TOTAL PAID:',
                  data.paidAmount,
                  baseFont,
                  bold: true,
                ),
                if (data.isSales && data.balance > 0.005)
                  _pdfAmountRow(
                    'Balance Due:',
                    data.balance,
                    baseFont,
                    bold: true,
                  ),
                if (data.paymentBreakdown.hasCheques) ...[
                  pw.Divider(thickness: 0.8),
                  pw.Text(
                    'CHEQUE DETAILS',
                    style: pw.TextStyle(
                      fontSize: baseFont,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  ...data.paymentBreakdown.cheques.asMap().entries.expand((e) {
                    final chq = e.value;
                    final branchPart =
                        (chq.branch != null && chq.branch!.trim().isNotEmpty)
                            ? ' / ${chq.branch!.trim()}'
                            : '';
                    return [
                      pw.Text(
                        '${e.key + 1}. Chq# ${chq.chequeNo} (${chq.chequeDate})',
                        style: pw.TextStyle(
                          fontSize: baseFont,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      if (chq.bank != null && chq.bank!.trim().isNotEmpty)
                        pw.Text(
                          '   Bank: ${chq.bank!.trim()}$branchPart',
                          style: pw.TextStyle(fontSize: baseFont),
                        ),
                      if (chq.accountNo != null &&
                          chq.accountNo!.trim().isNotEmpty)
                        pw.Text(
                          '   Acc : ${chq.accountNo!.trim()}',
                          style: pw.TextStyle(fontSize: baseFont),
                        ),
                      _pdfAmountRow('   Amount:', chq.amount, baseFont),
                    ];
                  }),
                ],
              ],

              if (data.amountInWords.trim().isNotEmpty) ...[
                pw.Divider(thickness: 0.8),
                pw.Text(
                  'In Words: ${data.amountInWords.trim()}',
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(fontSize: baseFont),
                ),
              ],

              pw.Divider(thickness: 1.2),
              pw.SizedBox(height: 6),
              pw.Text(
                'Thank you for your business!',
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(
                  fontSize: baseFont,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                'powered by www.softmaster.lk',
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(fontSize: baseFont - 1),
              ),
            ],
          );
        },
      ),
    );

    return doc.save();
  }

  /// Rasterizes [pdfBytes] at 203 DPI and converts into sliced ESC/POS raster bytes.
  Future<List<int>> rasterizePdfToEscPosBytes(
    Uint8List pdfBytes,
    SavedPrinterConfig config,
  ) async {
    final profile = await _getProfile();
    final generator = Generator(config.paperSize.escPosPaperSize, profile);
    final List<int> bytes = [];
    bytes.addAll(generator.reset());

    final targetWidth = config.paperSize.rasterWidthPx;

    await for (final page in Printing.raster(pdfBytes, dpi: 203)) {
      final pngBytes = await page.toPng();
      final decoded = img.decodeImage(pngBytes);
      if (decoded == null) continue;

      final flattened = img.Image(width: decoded.width, height: decoded.height);
      img.fill(flattened, color: img.ColorRgb8(255, 255, 255));
      img.compositeImage(flattened, decoded);

      final alignedWidth = (targetWidth ~/ 8) * 8;
      final resized =
          flattened.width != alignedWidth
              ? img.copyResize(flattened, width: alignedWidth)
              : flattened;

      // Slice vertically into chunks so Bluetooth SPP buffers never drop bytes
      for (int y = 0; y < resized.height; y += _sliceHeightPx) {
        final chunkHeight =
            (y + _sliceHeightPx > resized.height)
                ? resized.height - y
                : _sliceHeightPx;
        final slice = img.copyCrop(
          resized,
          x: 0,
          y: y,
          width: resized.width,
          height: chunkHeight,
        );
        bytes.addAll(generator.imageRaster(slice, align: PosAlign.center));
      }
    }

    bytes.addAll(generator.feed(3));
    bytes.addAll(generator.cut());
    return bytes;
  }

  Future<List<int>> buildTestReceiptEscPos({
    required SavedPrinterConfig config,
    String companyName = 'NELSONS',
    String? operatorName,
    String? branchName,
  }) async {
    final pdfBytes = await buildTestPdf(
      config: config,
      companyName: companyName,
      operatorName: operatorName,
      branchName: branchName,
    );
    return rasterizePdfToEscPosBytes(pdfBytes, config);
  }

  Future<List<int>> buildReceiptEscPos({
    required ReceiptData data,
    required SavedPrinterConfig config,
  }) async {
    final pdfBytes = await buildReceiptPdf(data: data, config: config);
    return rasterizePdfToEscPosBytes(pdfBytes, config);
  }

  pw.Widget _pdfRow(
    String left,
    String right,
    double fontSize, {
    bool boldLeft = false,
    bool boldValue = false,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 1),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(
            flex: 5,
            child: pw.Text(
              left,
              style: pw.TextStyle(
                fontSize: fontSize,
                fontWeight:
                    boldLeft ? pw.FontWeight.bold : pw.FontWeight.normal,
              ),
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            flex: 6,
            child: pw.Text(
              right,
              textAlign: pw.TextAlign.right,
              style: pw.TextStyle(
                fontSize: fontSize,
                fontWeight:
                    boldValue ? pw.FontWeight.bold : pw.FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _pdfAmountRow(
    String label,
    double amount,
    double fontSize, {
    bool bold = false,
  }) {
    final formatted =
        amount < 0
            ? '-Rs.${_currency.format(amount.abs())}'
            : 'Rs.${_currency.format(amount)}';
    return _pdfRow(
      label,
      formatted,
      fontSize,
      boldLeft: bold,
      boldValue: bold,
    );
  }

  String _formatQty(double qty) {
    if (qty == qty.truncateToDouble()) {
      return qty.toInt().toString();
    }
    return qty.toStringAsFixed(2);
  }
}
