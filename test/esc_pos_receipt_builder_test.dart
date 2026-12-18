import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/business_logic/models/printer_config.dart';
import 'package:mobile_sales_app/business_logic/models/receipt_template_models.dart';
import 'package:mobile_sales_app/core/services/esc_pos_receipt_builder.dart';
import 'package:mobile_sales_app/core/services/pdf_receipt_builder.dart';
import 'package:mobile_sales_app/core/services/receipt_template_service.dart';
import 'package:mobile_sales_app/repository/receipt_template_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ReceiptTemplateRepository.convertAmountToWords', () {
    test('converts zero, hundreds, thousands, and cents accurately', () {
      expect(
        ReceiptTemplateRepository.convertAmountToWords(0),
        'Zero Rupees Only',
      );
      expect(
        ReceiptTemplateRepository.convertAmountToWords(450),
        'Four Hundred Fifty Rupees Only',
      );
      expect(
        ReceiptTemplateRepository.convertAmountToWords(15000),
        'Fifteen Thousand Rupees Only',
      );
      expect(
        ReceiptTemplateRepository.convertAmountToWords(125450.50),
        'One Hundred Twenty Five Thousand Four Hundred Fifty Rupees and Fifty Cents Only',
      );
      expect(
        ReceiptTemplateRepository.convertAmountToWords(1000000),
        'One Million Rupees Only',
      );
    });
  });

  group('EscPosReceiptBuilder & ReceiptTemplateService', () {
    final builder = EscPosReceiptBuilder();
    final previewService = ReceiptTemplateService();

    const sampleConfig58 = SavedPrinterConfig(
      name: 'RPP02N',
      macAddress: 'AA:BB:CC:DD:EE:FF',
      paperSize: ThermalPaperSize.mm58,
      companyAddress: 'No. 10, Galle Road, Colombo',
      companyPhone: '011-2345678',
      printLogo: false,
    );

    const sampleConfig80 = SavedPrinterConfig(
      name: 'XP-80',
      macAddress: '11:22:33:44:55:66',
      paperSize: ThermalPaperSize.mm80,
      companyAddress: 'No. 10, Galle Road, Colombo',
      companyPhone: '011-2345678',
      printLogo: false,
    );

    final sampleSalesReceipt = ReceiptData(
      receiptType: 'SALES',
      referenceNo: 'INV-1001',
      date: '2026-12-07',
      time: '16:45:00',
      agreementNo: 'SL-2001',
      customerName: 'Kasun Perera',
      customerAddress: 'Colombo 05',
      customerPhone: '0771234567',
      itemName: 'Item A (2)',
      items: const [
        ReceiptLineItem(
          code: 'ITM01',
          description: 'Premium Fabric Roll',
          qty: 2,
          unitPrice: 2500.0,
          lineTotal: 5000.0,
          freeQty: 1,
        ),
        ReceiptLineItem(
          code: 'ITM02',
          description: 'Damaged Roll',
          qty: 1,
          unitPrice: 500.0,
          lineTotal: 500.0,
          isReturn: true,
        ),
      ],
      grossAmount: 5000.0,
      discountAmount: 200.0,
      returnTotal: 500.0,
      totalOutstanding: 4300.0,
      paidAmount: 4300.0,
      amountInWords: ReceiptTemplateRepository.convertAmountToWords(4300.0),
      balance: 0.0,
      operator: 'sajith',
      branchName: 'Colombo',
      paymentBreakdown: const PaymentBreakdown(
        cashAmount: 2300.0,
        chequeAmount: 2000.0,
        creditAmount: 0.0,
        cheques: [
          ChequeInfo(
            chequeNo: 'CHQ-9988',
            amount: 2000.0,
            bank: 'BOC',
            branch: 'Nugegoda',
            accountNo: '12345678',
            chequeDate: '2026-12-15',
          ),
        ],
        paymentType: PaymentType.mixed,
      ),
      companyInfo: const CompanyInfo(
        name: 'NELSONS',
        address: 'No. 10, Galle Road, Colombo',
        telephone: '011-2345678',
      ),
    );

    test('builds non-empty ESC/POS test receipt bytes for 58mm and 80mm (with logo)', () async {
      final bytes58 = await builder.buildTestReceipt(
        config: sampleConfig58.copyWith(printLogo: true),
        companyName: 'NELSONS',
        operatorName: 'sajith',
        branchName: 'Colombo',
      );
      final bytes80 = await builder.buildTestReceipt(
        config: sampleConfig80.copyWith(printLogo: true),
        companyName: 'NELSONS',
      );

      expect(bytes58, isNotEmpty);
      expect(bytes80, isNotEmpty);

      final text58 = latin1.decode(bytes58, allowInvalid: true);
      expect(text58, contains('PRINTER TEST RECEIPT'));
      expect(text58, contains('RPP02N'));
      expect(text58, contains('Connection Successful!'));
    });

    test('builds professional ESC/POS sales receipt and duplicate copy', () async {
      final bytes = await builder.buildReceipt(
        data: sampleSalesReceipt,
        config: sampleConfig58,
      );
      final duplicateBytes = await builder.buildReceipt(
        data: sampleSalesReceipt.copyWith(isDuplicate: true),
        config: sampleConfig80,
      );

      final decoded = latin1.decode(bytes, allowInvalid: true);
      expect(decoded, contains('SALES INVOICE'));
      expect(decoded, contains('INV-1001'));
      expect(decoded, contains('Premium Fabric Roll'));
      expect(decoded, contains('CHQ-9988'));
      expect(decoded, contains('Customer Signature'));
      expect(decoded, contains('Solution by SoftMaster'));
      expect(decoded, isNot(contains('DUPLICATE COPY')));

      final dupDecoded = latin1.decode(duplicateBytes, allowInvalid: true);
      expect(dupDecoded, contains('*** DUPLICATE COPY ***'));
    });

    test('generates monospace preview matching 58mm and 80mm widths', () {
      final preview58 = previewService.generateReceipt(
        sampleSalesReceipt,
        receiptWidth: 32,
      );
      final preview80 = previewService.generateReceipt(
        sampleSalesReceipt.copyWith(isDuplicate: true),
        receiptWidth: 48,
      );

      expect(preview58, contains('SALES INVOICE'));
      expect(preview58, contains('Premium Fabric Roll'));
      expect(preview58, contains('Customer Signature'));
      expect(preview80, contains('*** DUPLICATE COPY ***'));
    });

    test('builds SALES ORDER ESC/POS bytes and preview without payment details', () async {
      final sampleOrder = ReceiptData(
        receiptType: 'ORDER',
        referenceNo: '1765164000000000',
        date: '2026-12-08',
        time: '09:05:00',
        agreementNo: '',
        customerName: 'Nimal Silva',
        customerAddress: 'Kandy Road, Kiribathgoda',
        customerPhone: '0779876543',
        itemName: 'Premium Fabric Roll (3)',
        items: const [
          ReceiptLineItem(
            code: 'ITM01',
            description: 'Premium Fabric Roll',
            qty: 3,
            unitPrice: 1500.0,
            lineTotal: 4500.0,
            freeQty: 1,
          ),
        ],
        grossAmount: 4500.0,
        discountAmount: 250.0,
        returnTotal: 0.0,
        totalOutstanding: 4250.0,
        paidAmount: 0.0,
        amountInWords: ReceiptTemplateRepository.convertAmountToWords(4250.0),
        balance: 4250.0,
        operator: 'sajith',
        branchName: 'Colombo',
        paymentBreakdown: const PaymentBreakdown(
          cashAmount: 0.0,
          chequeAmount: 0.0,
          creditAmount: 0.0,
          cheques: [],
          paymentType: PaymentType.credit,
        ),
        companyInfo: const CompanyInfo(
          name: 'NELSONS',
          address: 'No. 10, Galle Road, Colombo',
          telephone: '011-2345678',
        ),
      );

      final orderBytes = await builder.buildReceipt(
        data: sampleOrder,
        config: sampleConfig58,
      );
      final orderDecoded = latin1.decode(orderBytes, allowInvalid: true);
      expect(orderDecoded, contains('SALES ORDER'));
      expect(orderDecoded, contains('Order No:'));
      expect(orderDecoded, contains('Premium Fabric Roll'));
      expect(orderDecoded, contains('NET TOTAL:'));
      expect(orderDecoded, contains('Customer Signature'));
      expect(orderDecoded, isNot(contains('PAYMENT DETAILS')));
      expect(orderDecoded, isNot(contains('CHEQUE DETAILS')));

      final orderPreview = previewService.generateReceipt(
        sampleOrder,
        receiptWidth: 32,
      );
      expect(orderPreview, contains('SALES ORDER'));
      expect(orderPreview, contains('Order No:'));
      expect(orderPreview, isNot(contains('PAYMENT DETAILS')));
    });

    test('PdfReceiptBuilder generates valid PDF bytes for Test, Sales, and Order', () async {
      final pdfBuilder = PdfReceiptBuilder();
      final testPdf58 = await pdfBuilder.buildTestPdf(
        config: sampleConfig58.copyWith(printMode: PrintMode.pdfImage),
        companyName: 'NELSONS',
      );
      final salesPdf80 = await pdfBuilder.buildReceiptPdf(
        data: sampleSalesReceipt,
        config: sampleConfig80.copyWith(printMode: PrintMode.pdfImage),
      );
      final orderPdf58 = await pdfBuilder.buildReceiptPdf(
        data: ReceiptData(
          receiptType: 'ORDER',
          referenceNo: '10001',
          date: '2026-12-09',
          time: '09:00:00',
          agreementNo: '',
          customerName: 'Test Customer',
          customerAddress: 'Colombo',
          itemName: 'Item 1',
          totalOutstanding: 1500.0,
          paidAmount: 0.0,
          amountInWords: 'One Thousand Five Hundred Rupees Only',
          balance: 1500.0,
          operator: 'rep1',
          paymentBreakdown: const PaymentBreakdown(
            cashAmount: 0.0,
            chequeAmount: 0.0,
            creditAmount: 0.0,
            cheques: [],
            paymentType: PaymentType.credit,
          ),
          companyInfo: const CompanyInfo(
            name: 'NELSONS',
            address: 'Colombo',
            telephone: '011-2345678',
          ),
        ),
        config: sampleConfig58.copyWith(printMode: PrintMode.pdfImage),
      );

      expect(testPdf58, isNotEmpty);
      expect(utf8.decode(testPdf58.take(5).toList()), '%PDF-');
      expect(salesPdf80, isNotEmpty);
      expect(utf8.decode(salesPdf80.take(5).toList()), '%PDF-');
      expect(orderPdf58, isNotEmpty);
      expect(utf8.decode(orderPdf58.take(5).toList()), '%PDF-');
    });
  });
}
