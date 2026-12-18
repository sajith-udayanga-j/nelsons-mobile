// import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class DayEndStatusService {
  static const String _keyPrefix = 'day_end_status_';
  static const String _keySales = 'sales_completed';
  static const String _keyCollections = 'collections_completed';
  static const String _keyDate = 'completion_date';
  static const String _keyTime = 'completion_time';

  /// Get today's date key (YYYY-MM-DD format)
  static String _getTodayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  /// Save sales day end completion
  static Future<void> saveSalesCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    final todayKey = _getTodayKey();
    final now = DateTime.now();

    await prefs.setBool('$_keyPrefix${todayKey}_$_keySales', true);
    await prefs.setString('$_keyPrefix${todayKey}_sales_$_keyDate', todayKey);
    await prefs.setString(
      '$_keyPrefix${todayKey}_sales_$_keyTime',
      '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}',
    );
  }

  /// Save collections day end completion
  static Future<void> saveCollectionsCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    final todayKey = _getTodayKey();
    final now = DateTime.now();

    await prefs.setBool('$_keyPrefix${todayKey}_$_keyCollections', true);
    await prefs.setString(
      '$_keyPrefix${todayKey}_collections_$_keyDate',
      todayKey,
    );
    await prefs.setString(
      '$_keyPrefix${todayKey}_collections_$_keyTime',
      '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}',
    );
  }

  /// Check if sales day end is completed for today
  static Future<bool> isSalesCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    final todayKey = _getTodayKey();
    return prefs.getBool('$_keyPrefix${todayKey}_$_keySales') ?? false;
  }

  /// Check if collections day end is completed for today
  static Future<bool> isCollectionsCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    final todayKey = _getTodayKey();
    return prefs.getBool('$_keyPrefix${todayKey}_$_keyCollections') ?? false;
  }

  /// Get sales completion time
  static Future<String?> getSalesCompletionTime() async {
    final prefs = await SharedPreferences.getInstance();
    final todayKey = _getTodayKey();
    return prefs.getString('$_keyPrefix${todayKey}_sales_$_keyTime');
  }

  /// Get collections completion time
  static Future<String?> getCollectionsCompletionTime() async {
    final prefs = await SharedPreferences.getInstance();
    final todayKey = _getTodayKey();
    return prefs.getString('$_keyPrefix${todayKey}_collections_$_keyTime');
  }

  /// Get day end status for today
  static Future<DayEndStatus> getTodayStatus() async {
    final salesCompleted = await isSalesCompleted();
    final collectionsCompleted = await isCollectionsCompleted();
    final salesTime = await getSalesCompletionTime();
    final collectionsTime = await getCollectionsCompletionTime();

    return DayEndStatus(
      salesCompleted: salesCompleted,
      collectionsCompleted: collectionsCompleted,
      salesCompletionTime: salesTime,
      collectionsCompletionTime: collectionsTime,
      date: _getTodayKey(),
    );
  }

  /// Clear all day end status (useful for testing or admin reset)
  static Future<void> clearAllStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys();
    final dayEndKeys = keys.where((key) => key.startsWith(_keyPrefix));

    for (final key in dayEndKeys) {
      await prefs.remove(key);
    }
  }

  /// Clear only today's status
  static Future<void> clearTodayStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final todayKey = _getTodayKey();

    await prefs.remove('$_keyPrefix${todayKey}_$_keySales');
    await prefs.remove('$_keyPrefix${todayKey}_$_keyCollections');
    await prefs.remove('$_keyPrefix${todayKey}_sales_$_keyDate');
    await prefs.remove('$_keyPrefix${todayKey}_sales_$_keyTime');
    await prefs.remove('$_keyPrefix${todayKey}_collections_$_keyDate');
    await prefs.remove('$_keyPrefix${todayKey}_collections_$_keyTime');
  }

  static const String _sessionCodeKey = 'current_session_code';

  /// Returns the current persisted business session code (starts at 1).
  static Future<int> getCurrentSessionCode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_sessionCodeKey) ?? 1;
  }

  /// Increments and persists the business session code.
  static Future<int> incrementSessionCode() async {
    final prefs = await SharedPreferences.getInstance();
    final next = (prefs.getInt(_sessionCodeKey) ?? 1) + 1;
    await prefs.setInt(_sessionCodeKey, next);
    return next;
  }

  /// Start a new business day - clears day-end status and download statuses
  static Future<void> startNewBusinessDay() async {
    // Clear today's day-end completion status
    await clearTodayStatus();

    // Reset all download statuses to allow fresh downloads
    await resetAllDownloadStatuses();

    // Advance persistent session code for the new business day
    await incrementSessionCode();
  }

  /// Reset all download statuses when day end is completed
  static Future<void> resetAllDownloadStatuses() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Reset master data download statuses
      await prefs.remove('customers_downloaded');
      await prefs.remove('customers_downloaded_at');

      // Reset item download statuses - make sure ALL keys are cleared
      await prefs.remove('items_downloaded');
      await prefs.remove('items_downloaded_at');
      await prefs.remove('last_downloaded_store');
      await prefs.remove('last_downloaded_store_code');

      // Reset collection download statuses
      await prefs.remove('collection_data_downloaded');
      await prefs.remove('collection_data_downloaded_at');
      await prefs.remove('last_downloaded_collection_store');

      // Reset receipts download statuses (backward compatibility)
      await prefs.remove('receipts_downloaded');
      await prefs.remove('receipts_downloaded_at');

      // Clear any other download-related keys
      final allKeys = prefs.getKeys();
      final downloadKeys = allKeys.where(
        (key) =>
            key.contains('downloaded') ||
            key.contains('last_downloaded') ||
            key.contains('download_'),
      );

      for (final key in downloadKeys) {
        await prefs.remove(key);
      }
    } catch (e) {
      // Handle error silently
    }
  }

  static Future<bool> isBothDayEndsCompleted() async {
    final sales = await isSalesCompleted();
    final collections = await isCollectionsCompleted();
    return sales && collections;
  }
}

/// Data class to hold day end status
class DayEndStatus {
  final bool salesCompleted;
  final bool collectionsCompleted;
  final String? salesCompletionTime;
  final String? collectionsCompletionTime;
  final String date;

  const DayEndStatus({
    required this.salesCompleted,
    required this.collectionsCompleted,
    this.salesCompletionTime,
    this.collectionsCompletionTime,
    required this.date,
  });

  bool get isFullyCompleted => salesCompleted && collectionsCompleted;
  bool get hasAnyCompleted => salesCompleted || collectionsCompleted;
}
