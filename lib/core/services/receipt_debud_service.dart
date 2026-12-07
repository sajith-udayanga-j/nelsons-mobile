import 'package:flutter/foundation.dart';

class ReceiptDebugService {
  static void printReceiptDebug(String receiptTemplate, String receiptType) {
    if (!kDebugMode) return;
    final lines = receiptTemplate.split('\n');
    final longest = lines.isEmpty
        ? 0
        : lines.map((l) => l.length).reduce((a, b) => a > b ? a : b);
    debugPrint(
      'ReceiptDebug[$receiptType]: ${lines.length} lines, '
      '${receiptTemplate.length} chars, maxWidth=$longest',
    );
  }

  static void simulateBluetoothPrint(String receiptTemplate) {
    if (!kDebugMode) return;
    debugPrint('Bluetooth print simulation started (${receiptTemplate.length} chars)');
  }
}
