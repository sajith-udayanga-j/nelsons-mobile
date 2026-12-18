import 'package:intl/intl.dart';
import 'package:mobile_sales_app/business_logic/models/receipt_template_models.dart';

class ReceiptTemplateService {
  final NumberFormat _currencyFormat = NumberFormat('#,##0.00');

  /// Generate monospace receipt preview matching the configured paper width
  /// (32 chars for 58mm, 48 chars for 80mm).
  String generateReceipt(ReceiptData data, {int receiptWidth = 32}) {
    final buffer = StringBuffer();

    // Company Header
    buffer.write(_centerText(data.companyInfo.name.toUpperCase(), receiptWidth));
    if (data.companyInfo.address.trim().isNotEmpty) {
      buffer.write(_centerText(data.companyInfo.address.trim(), receiptWidth));
    }
    if (data.companyInfo.telephone.trim().isNotEmpty) {
      buffer.write(
        _centerText('Tel: ${data.companyInfo.telephone.trim()}', receiptWidth),
      );
    }

    buffer.writeln('=' * receiptWidth);
    final docTitle =
        data.isOrder
            ? 'SALES ORDER'
            : data.isSales
            ? 'SALES INVOICE'
            : 'COLLECTION RECEIPT';
    buffer.write(_centerText(docTitle, receiptWidth));
    if (data.isDuplicate) {
      buffer.write(_centerText('*** DUPLICATE COPY ***', receiptWidth));
    }
    buffer.writeln('=' * receiptWidth);

    // Metadata
    buffer.writeln(
      _twoCol(
        data.isOrder
            ? 'Order No:'
            : data.isSales
            ? 'Invoice No:'
            : 'Receipt No:',
        data.referenceNo,
        receiptWidth,
      ),
    );
    if (data.agreementNo.trim().isNotEmpty) {
      buffer.writeln(
        _twoCol(
          data.isSales ? 'Sales No:' : 'Agr / Ref:',
          data.agreementNo,
          receiptWidth,
        ),
      );
    }
    buffer.writeln(_twoCol('Date:', '${data.date} ${data.time}', receiptWidth));
    if (data.operator.trim().isNotEmpty) {
      buffer.writeln(_twoCol('Operator:', data.operator.trim(), receiptWidth));
    }
    buffer.writeln('-' * receiptWidth);

    // Customer Info
    buffer.writeln('CUSTOMER: ${data.customerName}');
    if (data.customerAddress.trim().isNotEmpty) {
      buffer.writeln('ADDR: ${data.customerAddress.trim()}');
    }
    if (data.customerPhone != null && data.customerPhone!.trim().isNotEmpty) {
      buffer.writeln('TEL : ${data.customerPhone!.trim()}');
    }
    buffer.writeln('-' * receiptWidth);

    // Items / Summary
    if (data.hasLineItems && data.items.isNotEmpty) {
      buffer.writeln(_twoCol('ITEM / QTY x RATE', 'AMOUNT', receiptWidth));
      buffer.writeln('-' * receiptWidth);
      for (final item in data.items) {
        final tag = item.isReturn ? ' [RET]' : '';
        buffer.writeln('${item.description}$tag');
        final qtyStr =
            item.qty == item.qty.truncateToDouble()
                ? item.qty.toInt().toString()
                : item.qty.toStringAsFixed(2);
        final lineAmt =
            item.isReturn
                ? '-${_currencyFormat.format(item.lineTotal.abs())}'
                : _currencyFormat.format(item.lineTotal);
        buffer.writeln(
          _twoCol(
            '  $qtyStr x ${_currencyFormat.format(item.unitPrice)}',
            lineAmt,
            receiptWidth,
          ),
        );
        if (item.freeQty > 0) {
          final freeStr =
              item.freeQty == item.freeQty.truncateToDouble()
                  ? item.freeQty.toInt().toString()
                  : item.freeQty.toStringAsFixed(2);
          buffer.writeln('  + Free Qty: $freeStr');
        }
      }
      buffer.writeln('-' * receiptWidth);
      if (data.grossAmount > 0 &&
          (data.discountAmount > 0 || data.returnTotal > 0)) {
        buffer.writeln(
          _twoCol(
            'Sub Total:',
            'Rs.${_currencyFormat.format(data.grossAmount)}',
            receiptWidth,
          ),
        );
      }
      if (data.discountAmount > 0) {
        buffer.writeln(
          _twoCol(
            'Discount:',
            '-Rs.${_currencyFormat.format(data.discountAmount)}',
            receiptWidth,
          ),
        );
      }
      if (data.returnTotal > 0) {
        buffer.writeln(
          _twoCol(
            'Returns:',
            '-Rs.${_currencyFormat.format(data.returnTotal)}',
            receiptWidth,
          ),
        );
      }
      buffer.writeln(
        _twoCol(
          'NET TOTAL:',
          'Rs.${_currencyFormat.format(data.totalOutstanding)}',
          receiptWidth,
        ),
      );
    } else if (data.hasLineItems) {
      buffer.writeln('ITEMS: ${data.itemName}');
      buffer.writeln('-' * receiptWidth);
      buffer.writeln(
        _twoCol(
          'NET TOTAL:',
          'Rs.${_currencyFormat.format(data.totalOutstanding)}',
          receiptWidth,
        ),
      );
    } else {
      buffer.writeln(
        _twoCol(
          'Description:',
          data.itemName.isEmpty ? 'Collection Payment' : data.itemName,
          receiptWidth,
        ),
      );
      buffer.writeln('-' * receiptWidth);
      buffer.writeln(
        _twoCol(
          'Outstanding:',
          'Rs.${_currencyFormat.format(data.totalOutstanding)}',
          receiptWidth,
        ),
      );
      buffer.writeln(
        _twoCol(
          'Amount Paid:',
          'Rs.${_currencyFormat.format(data.paidAmount)}',
          receiptWidth,
        ),
      );
      final remaining = data.balance > 0 ? data.balance : 0.0;
      buffer.writeln(
        _twoCol(
          'Balance Due:',
          'Rs.${_currencyFormat.format(remaining)}',
          receiptWidth,
        ),
      );
    }

    // Payment Breakdown (omitted for Sales Orders)
    final breakdown = data.paymentBreakdown;
    if (!data.isOrder) {
      buffer.writeln('-' * receiptWidth);
      buffer.writeln('PAYMENT DETAILS');
      if (breakdown.hasCash) {
        buffer.writeln(
          _twoCol(
            'Cash Paid:',
            'Rs.${_currencyFormat.format(breakdown.cashAmount)}',
            receiptWidth,
          ),
        );
      }
      if (breakdown.hasCheques) {
        buffer.writeln(
          _twoCol(
            'Cheque (${breakdown.chequeCount}):',
            'Rs.${_currencyFormat.format(breakdown.chequeAmount)}',
            receiptWidth,
          ),
        );
      }
      if (breakdown.hasCredit) {
        buffer.writeln(
          _twoCol(
            'Credit Amount:',
            'Rs.${_currencyFormat.format(breakdown.creditAmount)}',
            receiptWidth,
          ),
        );
      }
      buffer.writeln(
        _twoCol(
          'TOTAL PAID:',
          'Rs.${_currencyFormat.format(data.paidAmount)}',
          receiptWidth,
        ),
      );
      if (data.isSales && data.balance > 0.005) {
        buffer.writeln(
          _twoCol(
            'Balance Due:',
            'Rs.${_currencyFormat.format(data.balance)}',
            receiptWidth,
          ),
        );
      }

      // Cheque Details
      if (breakdown.hasCheques) {
        buffer.writeln('-' * receiptWidth);
        buffer.writeln('CHEQUE DETAILS');
        for (int i = 0; i < breakdown.cheques.length; i++) {
          final chq = breakdown.cheques[i];
          buffer.writeln('${i + 1}. Chq# ${chq.chequeNo} (${chq.chequeDate})');
          if (chq.bank != null && chq.bank!.trim().isNotEmpty) {
            final branchPart =
                (chq.branch != null && chq.branch!.trim().isNotEmpty)
                    ? ' / ${chq.branch!.trim()}'
                    : '';
            buffer.writeln('   Bank: ${chq.bank!.trim()}$branchPart');
          }
          if (chq.accountNo != null && chq.accountNo!.trim().isNotEmpty) {
            buffer.writeln('   Acc : ${chq.accountNo!.trim()}');
          }
          buffer.writeln(
            _twoCol(
              '   Amount:',
              'Rs.${_currencyFormat.format(chq.amount)}',
              receiptWidth,
            ),
          );
        }
      }
    }

    // Amount in words
    if (data.amountInWords.trim().isNotEmpty) {
      buffer.writeln('-' * receiptWidth);
      buffer.write(
        _centerText('In Words: ${data.amountInWords.trim()}', receiptWidth),
      );
    }

    buffer.writeln('=' * receiptWidth);
    buffer.writeln('');
    buffer.write(_centerText('Thank you for your business!', receiptWidth));
    buffer.write(_centerText('powered by www.softmaster.lk', receiptWidth));

    return buffer.toString();
  }

  String _centerText(String text, int width) {
    final lines = text.split('\n');
    final buffer = StringBuffer();
    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.length >= width) {
        buffer.writeln(trimmed);
      } else {
        final padding = ((width - trimmed.length) / 2).floor();
        buffer.writeln('${' ' * padding}$trimmed');
      }
    }
    return buffer.toString();
  }

  String _twoCol(String left, String right, int width) {
    final totalUsed = left.length + right.length;
    if (totalUsed + 1 <= width) {
      return '$left${' ' * (width - totalUsed)}$right';
    }
    final maxLeft = (width - right.length - 1).clamp(1, width);
    final truncatedLeft =
        left.length > maxLeft ? left.substring(0, maxLeft) : left;
    final spaces = (width - truncatedLeft.length - right.length).clamp(1, width);
    return '$truncatedLeft${' ' * spaces}$right';
  }
}
