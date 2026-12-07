import 'package:intl/intl.dart';
import 'package:mobile_sales_app/business_logic/models/receipt_template_models.dart';

class ReceiptTemplateService {
  static const int _receiptWidth = 47;
  final NumberFormat _currencyFormat = NumberFormat("#,###.00");

  /// Generate receipt template based on payment type
  String generateReceipt(ReceiptData data) {
    switch (data.paymentBreakdown.paymentType) {
      case PaymentType.cash:
        return _generateCashReceipt(data);
      case PaymentType.cheque:
        return _generateChequeReceipt(data);
      case PaymentType.mixed:
        return _generateMixedReceipt(data);
      case PaymentType.credit:
        return _generateCreditReceipt(data);
    }
  }

  /// Generate cash-only receipt
  String _generateCashReceipt(ReceiptData data) {
    final buffer = StringBuffer();

    // Company header
    buffer.writeln(_generateCompanyHeader(data.companyInfo));
    buffer.writeln(_generateSeparator());

    // Receipt info
    buffer.writeln(_generateReceiptInfo(data));
    buffer.writeln(_generateSeparator());

    // Customer info
    buffer.writeln(_generateCustomerInfo(data));
    buffer.writeln(_generateSeparator());

    // Item info
    buffer.writeln(_generateItemInfo(data));
    buffer.writeln(_generateSeparator());

    // Payment summary for cash
    buffer.writeln(_generateCashPaymentSummary(data));
    buffer.writeln(_generateSeparator());

    // Amount in words
    buffer.writeln(_generateAmountInWords(data.amountInWords));
    buffer.writeln(_generateSeparator());

    // Footer
    buffer.writeln(_generateFooter(data.operator));

    return buffer.toString();
  }

  /// Generate cheque-only receipt
  String _generateChequeReceipt(ReceiptData data) {
    final buffer = StringBuffer();

    // Company header
    buffer.writeln(_generateCompanyHeader(data.companyInfo));
    buffer.writeln(_generateSeparator());

    // Receipt info
    buffer.writeln(_generateReceiptInfo(data));
    buffer.writeln(_generateSeparator());

    // Customer info
    buffer.writeln(_generateCustomerInfo(data));
    buffer.writeln(_generateSeparator());

    // Item info
    buffer.writeln(_generateItemInfo(data));
    buffer.writeln(_generateSeparator());

    // Payment summary for cheque
    buffer.writeln(_generateChequePaymentSummary(data));
    buffer.writeln(_generateSeparator());

    // Cheque details
    buffer.writeln(_generateChequeDetails(data.paymentBreakdown.cheques));
    buffer.writeln(_generateSeparator());

    // Amount in words
    buffer.writeln(_generateAmountInWords(data.amountInWords));
    buffer.writeln(_generateSeparator());

    // Footer
    buffer.writeln(_generateFooter(data.operator));

    return buffer.toString();
  }

  /// Generate mixed payment receipt (cash + cheques)
  String _generateMixedReceipt(ReceiptData data) {
    final buffer = StringBuffer();

    // Company header
    buffer.writeln(_generateCompanyHeader(data.companyInfo));
    buffer.writeln(_generateSeparator());

    // Receipt info
    buffer.writeln(_generateReceiptInfo(data));
    buffer.writeln(_generateSeparator());

    // Customer info
    buffer.writeln(_generateCustomerInfo(data));
    buffer.writeln(_generateSeparator());

    // Item info
    buffer.writeln(_generateItemInfo(data));
    buffer.writeln(_generateSeparator());

    // Mixed payment summary
    buffer.writeln(_generateMixedPaymentSummary(data));
    buffer.writeln(_generateSeparator());

    // Cheque details
    buffer.writeln(_generateChequeDetails(data.paymentBreakdown.cheques));
    buffer.writeln(_generateSeparator());

    // Amount in words
    buffer.writeln(_generateAmountInWords(data.amountInWords));
    buffer.writeln(_generateSeparator());

    // Footer
    buffer.writeln(_generateFooter(data.operator));

    return buffer.toString();
  }

  /// Generate credit receipt (for sales only)
  String _generateCreditReceipt(ReceiptData data) {
    final buffer = StringBuffer();

    // Company header
    buffer.writeln(_generateCompanyHeader(data.companyInfo));
    buffer.writeln(_generateSeparator());

    // Receipt info
    buffer.writeln(_generateReceiptInfo(data));
    buffer.writeln(_generateSeparator());

    // Customer info
    buffer.writeln(_generateCustomerInfo(data));
    buffer.writeln(_generateSeparator());

    // Item info
    buffer.writeln(_generateItemInfo(data));
    buffer.writeln(_generateSeparator());

    // Credit payment summary
    buffer.writeln(_generateCreditPaymentSummary(data));
    buffer.writeln(_generateSeparator());

    // Amount in words
    buffer.writeln(_generateAmountInWords(data.amountInWords));
    buffer.writeln(_generateSeparator());

    // Footer
    buffer.writeln(_generateFooter(data.operator));

    return buffer.toString();
  }

  // Helper methods for generating sections
  String _generateCompanyHeader(CompanyInfo company) {
    return _centerText(
      '${company.name}\n${company.address}\n${company.telephone}\nCUSTOMER INVOICE',
    );
  }

  String _generateReceiptInfo(ReceiptData data) {
    return _formatTwoColumns(
      'REF NO:\nDATE:\nTIME:\nAGR NO:',
      '${data.receiptType}_${data.referenceNo}\n${data.date}\n${data.time}\n${data.agreementNo}',
    );
  }

  String _generateCustomerInfo(ReceiptData data) {
    return 'CUSTOMER: ${data.customerName}\nADDRESS: ${data.customerAddress}';
  }

  String _generateItemInfo(ReceiptData data) {
    return 'ITEM NAME: ${data.itemName}';
  }

  String _generateCashPaymentSummary(ReceiptData data) {
    return _formatTwoColumns(
      'Tot Outstanding:\nCASH PAID:',
      '${_currencyFormat.format(data.totalOutstanding)}\n${_currencyFormat.format(data.paymentBreakdown.cashAmount)}',
    );
  }

  String _generateChequePaymentSummary(ReceiptData data) {
    return _formatTwoColumns(
      'Tot Outstanding:\nCHEQUE PAID:',
      '${_currencyFormat.format(data.totalOutstanding)}\n${_currencyFormat.format(data.paymentBreakdown.chequeAmount)}',
    );
  }

  String _generateMixedPaymentSummary(ReceiptData data) {
    final breakdown = data.paymentBreakdown;
    return _formatTwoColumns(
      'Tot Outstanding:\nCASH PAID:\nCHEQUE PAID (${breakdown.chequeCount}):\nTOTAL PAID:',
      '${_currencyFormat.format(data.totalOutstanding)}\n${_currencyFormat.format(breakdown.cashAmount)}\n${_currencyFormat.format(breakdown.chequeAmount)}\n${_currencyFormat.format(data.paidAmount)}',
    );
  }

  String _generateCreditPaymentSummary(ReceiptData data) {
    final breakdown = data.paymentBreakdown;
    final buffer = StringBuffer();

    buffer.write(
      _formatTwoColumns(
        'Tot Outstanding:',
        _currencyFormat.format(data.totalOutstanding),
      ),
    );

    if (breakdown.hasCash) {
      buffer.write(
        _formatTwoColumns(
          'CASH PAID:',
          _currencyFormat.format(breakdown.cashAmount),
        ),
      );
    }

    if (breakdown.hasCheques) {
      buffer.write(
        _formatTwoColumns(
          'CHEQUE PAID (${breakdown.chequeCount}):',
          _currencyFormat.format(breakdown.chequeAmount),
        ),
      );
    }

    buffer.write(
      _formatTwoColumns(
        'CREDIT AMOUNT:\nTOTAL PAID:',
        '${_currencyFormat.format(breakdown.creditAmount)}\n${_currencyFormat.format(data.paidAmount)}',
      ),
    );

    return buffer.toString();
  }

  /// Generate cheque details section
  String _generateChequeDetails(List<ChequeInfo> cheques) {
    if (cheques.isEmpty) return '';

    final buffer = StringBuffer();
    buffer.write('CHEQUE DETAILS:');

    for (int i = 0; i < cheques.length; i++) {
      final cheque = cheques[i];
      
      buffer.write('\n');
      buffer.write('Cheque ${i + 1}:');
      buffer.write('\n  Chq-No    : ${cheque.chequeNo}');
      buffer.write('\n  Chq-Date  : ${cheque.chequeDate}');
      buffer.write('\n  Amount    : ${_currencyFormat.format(cheque.amount)}');
      
      if (cheque.bank != null && cheque.bank!.isNotEmpty) {
        buffer.write('\n  Bank      : ${cheque.bank}');
        buffer.write('\n  Branch    : ${cheque.branch ?? 'N/A'}');
      }
      
      if (cheque.accountNo != null && cheque.accountNo!.isNotEmpty) {
        buffer.write('\n  Account   : ${cheque.accountNo}');
      }
      
      // Add spacing between cheques (but not after the last one)
      if (i < cheques.length - 1) {
        buffer.write('\n');
      }
    }

    return buffer.toString();
  }

  String _generateAmountInWords(String amountInWords) {
    return _centerText('$amountInWords rupees only.');
  }

  String _generateFooter(String operator) {
    return 'Operator: $operator\n\n${_centerText('solution by softmaster')}';
  }

  // Utility methods
  String _centerText(String text) {
    final lines = text.split('\n');
    final buffer = StringBuffer();

    for (final line in lines) {
      final padding = ((_receiptWidth - line.length) / 2).floor();
      buffer.writeln(' ' * padding + line);
    }

    return buffer.toString();
  }

  String _formatTwoColumns(String left, String right) {
    final leftLines = left.split('\n');
    final rightLines = right.split('\n');
    final maxLines = [
      leftLines.length,
      rightLines.length,
    ].reduce((a, b) => a > b ? a : b);

    final buffer = StringBuffer();
    for (int i = 0; i < maxLines; i++) {
      final leftText = i < leftLines.length ? leftLines[i] : '';
      final rightText = i < rightLines.length ? rightLines[i] : '';

      // Ensure the line doesn't exceed receipt width
      final maxLeftWidth = 20; // Reserve 20 chars for left column
      final maxRightWidth = _receiptWidth - maxLeftWidth - 1; // Remaining for right column

      final truncatedLeft = leftText.length > maxLeftWidth
          ? leftText.substring(0, maxLeftWidth)
          : leftText;

      final truncatedRight = rightText.length > maxRightWidth
          ? rightText.substring(0, maxRightWidth)
          : rightText;

      final totalUsed = truncatedLeft.length + truncatedRight.length;
      final padding = _receiptWidth - totalUsed;
      final paddingSpaces = padding > 0 ? ' ' * padding : '';

      if (i > 0) buffer.write('\n');
      buffer.write('$truncatedLeft$paddingSpaces$truncatedRight');
    }

    return buffer.toString();
  }

  String _generateSeparator() {
    return '-' * _receiptWidth + '\n';
  }
}
