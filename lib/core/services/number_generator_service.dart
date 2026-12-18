import 'package:drift/drift.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NumberGeneratorService {
  final AppDatabase db;

  NumberGeneratorService(this.db);

  String _formatYyMmDd(DateTime now) {
    final yy = (now.year % 100).toString().padLeft(2, '0');
    final mm = now.month.toString().padLeft(2, '0');
    final dd = now.day.toString().padLeft(2, '0');
    return '$yy$mm$dd';
  }

  Future<String> _resolveOperatorCode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final username = prefs.getString('username') ?? '';
      if (username.isNotEmpty) {
        final login = await db.getCurrentUserLogin(username);
        final rawCode = login?.code.trim() ?? '';
        final cleaned =
            rawCode.replaceAll(RegExp(r'[^A-Za-z0-9]'), '').toUpperCase();
        if (cleaned.isNotEmpty) {
          return cleaned.length > 4 ? cleaned.substring(0, 4) : cleaned;
        }
      }
    } catch (_) {
      // Fallback below
    }
    return '0';
  }

  String _numericOperatorPart(String opCode) {
    final digits = opCode.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isNotEmpty) {
      return digits.length > 3 ? digits.substring(digits.length - 3) : digits;
    }
    // Deterministic 2-digit fallback (10..99) for non-numeric operator codes
    final hash = (opCode.codeUnits.fold<int>(0, (a, b) => a + b) % 90) + 10;
    return hash.toString();
  }

  Future<bool> _salesOrInvoiceExists(String salesNo, String invoiceNo) async {
    final existingSum =
        await (db.select(db.tSLSum)
              ..where(
                (t) => t.slNo.equals(salesNo) | t.invNo.equals(invoiceNo),
              )
              ..limit(1))
            .getSingleOrNull();
    if (existingSum != null) return true;

    final existingTemp =
        await (db.select(db.tSLSumTemp)
              ..where(
                (t) => t.slNo.equals(salesNo) | t.invNo.equals(invoiceNo),
              )
              ..limit(1))
            .getSingleOrNull();
    return existingTemp != null;
  }

  /// Generate unique invoice number: INV-YYMMDD-OP-001
  Future<String> generateInvoiceNumber() async {
    final pair = await generateSalesAndInvoiceNumbers();
    return pair['invoiceNo']!;
  }

  /// Generate unique sales number: SL-YYMMDD-OP-001
  Future<String> generateSalesNumber() async {
    final pair = await generateSalesAndInvoiceNumbers();
    return pair['salesNo']!;
  }

  /// Generate both numbers together using a persistent daily sequence:
  /// Format: INV-YYMMDD-OP-001 & SL-YYMMDD-OP-001
  Future<Map<String, String>> generateSalesAndInvoiceNumbers() async {
    final now = DateTime.now();
    final datePart = _formatYyMmDd(now);
    final prefs = await SharedPreferences.getInstance();
    final prefKey = 'seq_sales_$datePart';

    var seq = (prefs.getInt(prefKey) ?? 0) + 1;
    late String invoiceNo;
    late String salesNo;

    while (true) {
      final seqStr = seq.toString().padLeft(3, '0');
      invoiceNo = '$datePart$seqStr';
      salesNo = '$datePart$seqStr';
      if (!await _salesOrInvoiceExists(salesNo, invoiceNo)) {
        break;
      }
      seq++;
    }

    await prefs.setInt(prefKey, seq);

    return {
      'invoiceNo': invoiceNo,
      'salesNo': salesNo,
    };
  }

  /// Generate compact unique integer receipt number:
  /// Format: YYMMDD + numeric(OP) + 001 (e.g., 2612111001)
  Future<String> generateReceiptNumber() async {
    final now = DateTime.now();
    final datePart = _formatYyMmDd(now);
    final opCode = await _resolveOperatorCode();
    final opDigits = _numericOperatorPart(opCode);
    final prefs = await SharedPreferences.getInstance();
    final prefKey = 'seq_receipt_$datePart';

    var seq = (prefs.getInt(prefKey) ?? 0) + 1;
    late String receiptNo;

    while (true) {
      final seqStr = seq.toString().padLeft(3, '0');
      receiptNo = '$datePart$opDigits$seqStr';
      if (!await _receiptNumberExists(receiptNo)) {
        break;
      }
      seq++;
    }

    await prefs.setInt(prefKey, seq);
    return receiptNo;
  }

  /// Check if receipt number already exists
  Future<bool> _receiptNumberExists(String receiptNo) async {
    final existing =
        await (db.select(db.receipt)
              ..where((tbl) => tbl.receiptNo.equals(int.parse(receiptNo)))
              ..limit(1))
            .getSingleOrNull();

    return existing != null;
  }

  /// Generate incremental nno for receipts
  Future<int> generateReceiptNno() async {
    final lastReceipt =
        await (db.selectOnly(db.receipt)
              ..addColumns([db.receipt.nno.max()]))
            .getSingleOrNull();

    final lastNno = lastReceipt?.read(db.receipt.nno.max()) ?? 0;
    return lastNno + 1;
  }
}
