import 'package:drift/drift.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';

class NumberGeneratorService {
  final AppDatabase db;
  
  NumberGeneratorService(this.db);

  /// Generate unique invoice number using timestamp
  /// Format: INV-YYYYMMDD-HHMM-XXX (e.g., INV-20241201-1430-001)
  Future<String> generateInvoiceNumber() async {
    final now = DateTime.now();
    final datePrefix = '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    final timePrefix = '${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}';
    
    // Use milliseconds for uniqueness
    final uniqueId = (now.millisecondsSinceEpoch % 1000).toString().padLeft(3, '0');
    
    return 'INV-$datePrefix-$timePrefix-$uniqueId';
  }

  /// Generate unique sales number using timestamp
  /// Format: SL-YYYYMMDD-HHMM-XXX (e.g., SL-20241201-1430-001)
  Future<String> generateSalesNumber() async {
    final now = DateTime.now();
    final datePrefix = '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    final timePrefix = '${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}';
    
    // Use milliseconds for uniqueness
    final uniqueId = (now.millisecondsSinceEpoch % 1000).toString().padLeft(3, '0');
    
    return 'SL-$datePrefix-$timePrefix-$uniqueId';
  }

  /// Generate both numbers together to ensure consistency
  Future<Map<String, String>> generateSalesAndInvoiceNumbers() async {
    // Generate both at the same time to ensure they're related
    final now = DateTime.now();
    final datePrefix = '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    final timePrefix = '${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}';
    final uniqueId = (now.millisecondsSinceEpoch % 1000).toString().padLeft(3, '0');
    
    return {
      'invoiceNo': 'INV-$datePrefix-$timePrefix-$uniqueId',
      'salesNo': 'SL-$datePrefix-$timePrefix-$uniqueId',
    };
  }

  /// Generate receipt number using timestamp + milliseconds for uniqueness
  /// Format: YYYYMMDDHHMMSSXXX (e.g., 20241201142530001)
  Future<String> generateReceiptNumber() async {
    final now = DateTime.now();
    
    // Use full timestamp with milliseconds for uniqueness
    final dateStr = '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    final timeStr = '${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
    final milliStr = (now.millisecond % 1000).toString().padLeft(3, '0');
    
    final receiptNo = '$dateStr$timeStr$milliStr';
    
    // Double check for uniqueness in database
    var uniqueReceiptNo = receiptNo;
    var counter = 1;
    
    while (await _receiptNumberExists(uniqueReceiptNo)) {
      // If exists, add counter
      uniqueReceiptNo = '$receiptNo${counter.toString().padLeft(2, '0')}';
      counter++;
      
      // Safety check to prevent infinite loop
      if (counter > 99) {
        throw Exception('Unable to generate unique receipt number after 99 attempts');
      }
    }
    
    return uniqueReceiptNo;
  }

  /// Check if receipt number already exists
  Future<bool> _receiptNumberExists(String receiptNo) async {
    final existing = await (db.select(db.receipt)
      ..where((tbl) => tbl.receiptNo.equals(int.parse(receiptNo)))
      ..limit(1)).getSingleOrNull();
    
    return existing != null;
  }

  /// Generate incremental nno for receipts
  Future<int> generateReceiptNno() async {
    // Get the highest nno from receipts table
    final lastReceipt = await (db.selectOnly(db.receipt)
      ..addColumns([db.receipt.nno.max()])
    ).getSingleOrNull();

    final lastNno = lastReceipt?.read(db.receipt.nno.max()) ?? 0;
    return (lastNno) + 1;
  }
}
