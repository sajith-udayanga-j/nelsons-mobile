import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/repository/receipt_repository.dart';

final receiptRepositoryProvider = Provider<ReceiptRepository>((ref) {
  final db = ref.read(appDatabaseProvider);
  return ReceiptRepository(db);
});

Future<void> resetAllPaymentStates(Ref ref) async {
  try {
    // Invalidate all payment summary providers
    ref.invalidate(paymentSummaryProvider);
    ref.invalidate(paymentHistoryProvider);
    
    // Clear the stream controller
    _paymentUpdateController.add('RESET_ALL');
  } catch (e) {
    // Handle error silently
  }
}

// Stream controller for payment updates
final _paymentUpdateController = StreamController<String>.broadcast();

// Stream provider that emits when payments are updated
final paymentUpdateStreamProvider = StreamProvider<String>((ref) {
  return _paymentUpdateController.stream;
});

// Updated payment summary provider that rebuilds on stream updates
final paymentSummaryProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, mobRef) async {
  // Listen to payment updates
  ref.listen(paymentUpdateStreamProvider, (previous, next) {
    // Invalidate this provider when any payment is updated
    ref.invalidateSelf();
  });
  
  final repository = ref.read(receiptRepositoryProvider);
  return await repository.getPaymentSummary(mobRef);
});

// Provider for payment history of a specific mobRef
final paymentHistoryProvider = FutureProvider.family<List<Map<String, dynamic>>, String>((ref, mobRef) async {
  final repository = ref.read(receiptRepositoryProvider);
  return await repository.getPaymentHistory(mobRef);
});

// Function to notify payment update
void notifyPaymentUpdate(String mobRef) {
  _paymentUpdateController.add(mobRef);
}

