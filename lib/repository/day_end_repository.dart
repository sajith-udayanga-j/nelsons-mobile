// import 'dart:convert';

import 'package:battery_plus/battery_plus.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
// import 'package:mobile_sales_app/business_logic/models/receipt.dart';
// import 'package:mobile_sales_app/business_logic/providers/collection_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/downloads_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/item_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/payment_provider.dart';
// import 'package:mobile_sales_app/business_logic/providers/receipt_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/repository/sale_order_repository.dart';
import 'package:mobile_sales_app/repository/receipt_repository.dart';

class DayEndRepository {
  final AppDatabase _database;
  final Logger _logger = Logger();
  final Battery _battery = Battery();
  final Connectivity _connectivity = Connectivity();
  final SaleOrderRepository _saleOrderRepository;
  final ReceiptRepository _receiptRepository;

  DayEndRepository(
    this._database, {
    SaleOrderRepository? saleOrderRepository,
    ReceiptRepository? receiptRepository,
  }) : _saleOrderRepository =
           saleOrderRepository ?? SaleOrderRepository(_database),
       _receiptRepository = receiptRepository ?? ReceiptRepository(_database);

  AppDatabase get database => _database;

  Future<int> getPendingSalesCount() =>
      _saleOrderRepository.getPendingOrdersCount();

  Future<int> getPendingReceiptsCount() =>
      _receiptRepository.getPendingReceiptsCount();

  /// Returns true when receipt table is empty
  Future<bool> isReceiptsEmpty() async {
    try {
      final rows = await _database.select(_database.receipt).get();
      return rows.isEmpty;
    } catch (e) {
      _logger.e('Error checking receipt table: $e');
      // Fail-safe: assume not empty so we don't automatically skip anything
      return false;
    }
  }

  /// Returns true if any sales-related tables contain data
  /// (t_sl_sum, t_sl_det, item_free, itemTable (items), itemMovement)
  Future<bool> hasSalesRelatedData() async {
    try {
      final slSum = await _database.select(_database.tSLSum).get();
      if (slSum.isNotEmpty) return true;

      final slDet = await _database.select(_database.tSLSalesDetail).get();
      if (slDet.isNotEmpty) return true;

      final itemFree = await _database.select(_database.itemFree).get();
      if (itemFree.isNotEmpty) return true;

      final items = await _database.select(_database.itemTable).get();
      if (items.isNotEmpty) return true;

      final itemMovement = await _database.select(_database.itemMovement).get();
      if (itemMovement.isNotEmpty) return true;

      return false;
    } catch (e) {
      _logger.e('Error checking sales-related tables: $e');
      // Fail-safe: assume true so we don't allow starting new day inadvertently
      return true;
    }
  }

  /// Check if device is ready for day end upload
  Future<DayEndPreflightResult> checkPreflightConditions() async {
    try {
      // Check network connectivity
      final connectivityResult = await _connectivity.checkConnectivity();
      final bool hasInternet =
          connectivityResult.contains(ConnectivityResult.mobile) ||
          connectivityResult.contains(ConnectivityResult.wifi);

      if (!hasInternet) {
        return DayEndPreflightResult(
          isReady: false,
          error:
              'No internet connection available. Please check your network connection.',
        );
      }

      // Check battery level
      final batteryLevel = await _battery.batteryLevel;
      if (batteryLevel < 20) {
        return DayEndPreflightResult(
          isReady: false,
          error:
              'Battery level is too low ($batteryLevel%). Please charge your device before proceeding.',
        );
      }

      // Check if device is charging when battery is low
      if (batteryLevel < 30) {
        final batteryState = await _battery.batteryState;
        if (batteryState != BatteryState.charging) {
          return DayEndPreflightResult(
            isReady: false,
            error:
                'Battery level is low ($batteryLevel%). Please connect charger before proceeding.',
          );
        }
      }

      return DayEndPreflightResult(isReady: true);
    } catch (e) {
      _logger.e('Error checking preflight conditions: $e');
      return DayEndPreflightResult(
        isReady: false,
        error: 'Unable to verify device conditions. Please try again.',
      );
    }
  }

  /// Upload sales data to server using saveSaleOrders
  Future<bool> uploadSalesData(Function(String) onProgress) async {
    try {
      onProgress('Checking pending sales orders...');
      final pendingCount = await getPendingSalesCount();
      if (pendingCount == 0) {
        onProgress('No pending sales orders to upload');
        return true;
      }

      onProgress('Uploading $pendingCount pending sales order(s)...');
      await _saleOrderRepository.uploadPendingOrders(onProgress: onProgress);

      final remaining = await getPendingSalesCount();
      if (remaining > 0) {
        throw Exception('Failed to upload $remaining pending sale order(s)');
      }

      onProgress('Sales data uploaded successfully');
      return true;
    } catch (e) {
      _logger.e('Error uploading sales data: $e');
      onProgress('Error uploading sales data: $e');
      rethrow;
    }
  }

  // Upload a single sale (realtime sync) or any pending orders
  Future<bool> uploadSingleSale(
    String slNo,
    Function(String) onProgress,
  ) async {
    try {
      onProgress('Uploading sale $slNo...');
      await _saleOrderRepository.uploadPendingOrders(onProgress: onProgress);
      return true;
    } catch (e) {
      _logger.e('Error uploading sale $slNo: $e');
      onProgress('Error uploading sale $slNo: $e');
      rethrow;
    }
  }

  // NEW: Mark one or more sl_no rows as uploaded (is_upload = 1) in both summary and details
  Future<void> markSalesAsUploaded(List<String> slNos) async {
    try {
      for (final sl in slNos) {
        // Use parameterized statement for safety
        await _database.customStatement(
          'UPDATE t_sl_sum SET is_upload = 1 WHERE sl_no = ?',
          [sl],
        );
        await _database.customStatement(
          'UPDATE t_sl_det SET is_upload = 1 WHERE sl_no = ?',
          [sl],
        );
      }
      _logger.i('Marked sales as uploaded: ${slNos.join(', ')}');
    } catch (e) {
      _logger.e('Error marking sales as uploaded: $e');
      rethrow;
    }
  }

  /// Upload collections data to server using saveSaleReceipts
  Future<bool> uploadCollectionsData(Function(String) onProgress) async {
    try {
      onProgress('Checking pending receipts...');
      final pendingCount = await getPendingReceiptsCount();
      if (pendingCount == 0) {
        onProgress('No pending receipts to upload');
        return true;
      }

      onProgress('Uploading $pendingCount pending receipt(s)...');
      await _receiptRepository.uploadPendingReceipts(onProgress: onProgress);

      final remaining = await getPendingReceiptsCount();
      if (remaining > 0) {
        throw Exception('Failed to upload $remaining pending receipt(s)');
      }

      onProgress('Collections data uploaded successfully');
      return true;
    } catch (e) {
      _logger.e('Error uploading collections data: $e');
      onProgress('Error uploading collections data: $e');
      rethrow;
    }
  }

  /// Clear all data from local database after successful upload
  Future<void> clearAllData(Function(String) onProgress) async {
    try {
      onProgress('Clearing local data...');

      // Clear all tables
      await _database.delete(_database.tSLSum).go();
      onProgress('Cleared sales summary data');

      await _database.delete(_database.tSLSalesDetail).go();
      onProgress('Cleared sales details data');

      await _database.delete(_database.itemTable).go();
      onProgress('Cleared items data');

      await _database.delete(_database.itemFree).go();
      onProgress('Cleared free items data');

      await _database.delete(_database.arrearsList).go();
      onProgress('Cleared arrears list data');

      await _database.delete(_database.arrearsListItem).go();
      onProgress('Cleared arrears list items');

      await _database.delete(_database.bankDetails).go();
      onProgress('Cleared bank details');

      await _database.delete(_database.customer).go();
      onProgress('Cleared customer data');

      await _database.delete(_database.itemMovement).go();
      onProgress('Cleared item movement data');

      await _database.delete(_database.receipt).go();
      onProgress('Cleared receipt data');

      await _database.delete(_database.receiptHistory).go();
      onProgress('Cleared receipt history');

      onProgress('All local data cleared successfully');
      _logger.i('Day end: All local data cleared successfully');
    } catch (e) {
      _logger.e('Error clearing local data: $e');
      onProgress('Error clearing local data: $e');
      rethrow;
    }
  }

  /// Complete day end process (both sales and collections)
  Future<bool> completeDayEnd(Function(String) onProgress) async {
    try {
      // Step 1: Check preflight conditions
      onProgress('Checking device conditions...');
      final preflightResult = await checkPreflightConditions();
      if (!preflightResult.isReady) {
        throw Exception(preflightResult.error);
      }

      // Step 2: Upload sales data using saveSaleOrders
      onProgress('Starting sales data upload...');
      final salesSuccess = await uploadSalesData(onProgress);
      if (!salesSuccess) {
        throw Exception('Failed to upload sales data');
      }

      // Step 3: Upload collections data using saveSaleReceipts
      onProgress('Starting collections data upload...');
      final collectionsSuccess = await uploadCollectionsData(onProgress);
      if (!collectionsSuccess) {
        throw Exception('Failed to upload collections data');
      }

      // Step 4: Clear all local data
      onProgress('Clearing local data...');
      await clearAllData(onProgress);

      onProgress('Day end completed successfully!');
      return true;
    } catch (e) {
      _logger.e('Day end error: $e');
      onProgress('Day end failed: $e');
      rethrow;
    }
  }

  /// Complete sales day end only
  Future<bool> completeSalesDayEnd(Function(String) onProgress) async {
    try {
      // Step 1: Check preflight conditions
      onProgress('Checking device conditions...');
      final preflightResult = await checkPreflightConditions();
      if (!preflightResult.isReady) {
        throw Exception(preflightResult.error);
      }

      // Step 2: Upload sales data
      onProgress('Starting sales data upload...');
      final salesSuccess = await uploadSalesData(onProgress);
      if (!salesSuccess) {
        throw Exception('Failed to upload sales data');
      }

      // Step 3: Clear only sales-related data
      onProgress('Clearing sales data...');
      await clearSalesData(onProgress);

      onProgress('Sales day end completed successfully!');
      return true;
    } catch (e) {
      _logger.e('Sales day end error: $e');
      onProgress('Sales day end failed: $e');
      rethrow;
    }
  }

  /// Complete collections day end only
  Future<bool> completeCollectionsDayEnd(Function(String) onProgress) async {
    try {
      // Step 1: Check preflight conditions
      onProgress('Checking device conditions...');
      final preflightResult = await checkPreflightConditions();
      if (!preflightResult.isReady) {
        throw Exception(preflightResult.error);
      }

      // Step 2: Upload collections data using saveSaleReceipts
      onProgress('Starting collections data upload...');
      final collectionsSuccess = await uploadCollectionsData(onProgress);
      if (!collectionsSuccess) {
        throw Exception('Failed to upload collections data');
      }

      // Step 3: Clear only collections-related data
      onProgress('Clearing collections data...');
      await clearCollectionsData(onProgress);

      onProgress('Collections day end completed successfully!');
      return true;
    } catch (e) {
      _logger.e('Collections day end error: $e');
      onProgress('Collections day end failed: $e');
      rethrow;
    }
  }

  /// Clear only sales-related data
  Future<void> clearSalesData(Function(String) onProgress) async {
    try {
      onProgress('Clearing sales data...');

      await _database.delete(_database.tSLSum).go();
      onProgress('Cleared sales summary data');

      await _database.delete(_database.tSLSalesDetail).go();
      onProgress('Cleared sales details data');

      // Clear sales-related cheques
      await _database.delete(_database.chequeDetails).go();
      onProgress('Cleared sales cheque details');

      // Clear master data used for sales (customers, items, item free)
      onProgress('Clearing customer data...');
      await _database.delete(_database.customer).go();
      onProgress('Cleared customer data');

      onProgress('Clearing item data...');
      await _database.delete(_database.itemTable).go();
      onProgress('Cleared items data');

      onProgress('Clearing free items data...');
      await _database.delete(_database.itemFree).go();
      onProgress('Cleared free items data');

      // Clear bank details
      onProgress('Clearing bank details...');
      await _database.delete(_database.bankDetails).go();
      onProgress('Cleared bank details');

      // Clear stores
      onProgress('Clearing store data...');
      await _database.delete(_database.store).go();
      onProgress('Cleared store data');

      // Clear item movements
      await _database.delete(_database.itemMovement).go();
      onProgress('Cleared item movement data');

      onProgress('Sales data cleared successfully');
      _logger.i(
        'Sales day end: Sales data and master data cleared successfully',
      );
    } catch (e) {
      _logger.e('Error clearing sales data: $e');
      onProgress('Error clearing sales data: $e');
      rethrow;
    }
  }

  /// Clear only collections-related data
  Future<void> clearCollectionsData(Function(String) onProgress) async {
    try {
      onProgress('Clearing collections data...');

      await _database.delete(_database.receipt).go();
      onProgress('Cleared receipt data');

      await _database.delete(_database.receiptHistory).go();
      onProgress('Cleared receipt history');

      await _database.delete(_database.arrearsList).go();
      onProgress('Cleared arrears list data');

      await _database.delete(_database.arrearsListItem).go();
      onProgress('Cleared arrears list items');

      // Clear cheque details related to receipts
      await (_database.delete(_database.chequeDetails)
        ..where((tbl) => tbl.type.equals('receipt'))).go();
      onProgress('Cleared receipt-related cheque details');

      onProgress('Collections data cleared successfully');
      _logger.i('Collections day end: Collections data cleared successfully');
    } catch (e) {
      _logger.e('Error clearing collections data: $e');
      onProgress('Error clearing collections data: $e');
      rethrow;
    }
  }

  /// Clear master data (items, customers, etc.) - called when both day ends are complete
  Future<void> clearMasterData(Function(String) onProgress) async {
    try {
      onProgress('Clearing master data...');

      await _database.delete(_database.itemTable).go();
      onProgress('Cleared items data');

      await _database.delete(_database.itemFree).go();
      onProgress('Cleared free items data');

      await _database.delete(_database.bankDetails).go();
      onProgress('Cleared bank details');

      await _database.delete(_database.customer).go();
      onProgress('Cleared customer data');

      await _database.delete(_database.itemMovement).go();
      onProgress('Cleared item movement data');

      onProgress('Master data cleared successfully');
      _logger.i('Day end: Master data cleared successfully');
    } catch (e) {
      _logger.e('Error clearing master data: $e');
      onProgress('Error clearing master data: $e');
      rethrow;
    }
  }
}

/// Result class for preflight checks
class DayEndPreflightResult {
  final bool isReady;
  final String? error;

  DayEndPreflightResult({required this.isReady, this.error});
}
