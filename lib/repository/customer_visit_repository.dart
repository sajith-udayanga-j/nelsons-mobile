import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:geolocator/geolocator.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/business_logic/models/customer_visit.dart';
import 'package:mobile_sales_app/business_logic/models/location_data_model.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/services/api_service.dart';
import 'package:mobile_sales_app/core/services/location_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class CustomerVisitRepository {
  final Logger _logger = Logger();
  final String _visitsKey = 'customer_visits';
  final LocationService _locationService = LocationService();

  final AppDatabase db;

  CustomerVisitRepository(this.db);

  Future<String> generateVisitId() async {
    return const Uuid().v4();
  }

  /// Save a customer visit with location data
  Future<void> saveVisit(CustomerVisit visit) async {
    try {
      await db
          .into(db.customerVisitTable)
          .insert(
            CustomerVisitTableCompanion(
              customerCode: Value(visit.customerCode),
              customerName: Value(visit.customerName),
              visitDate: Value(visit.markedDate.toIso8601String()),
              visitTime: Value(visit.markedTime.toIso8601String()),
              reason: Value(visit.reason.name),
              otherReason: Value(visit.reasonOther),
              latitude: Value(visit.location?.latitude.toString()),
              longitude: Value(visit.location?.longitude.toString()),
              synced: Value(visit.synced),
            ),
          );
      _logger.i(
        'Visit saved to DB: ${visit.visitId} at location: ${visit.location?.latitude}, ${visit.location?.longitude}',
      );
    } catch (e) {
      _logger.e('Error saving visit to DB: $e');
      rethrow;
    }
  }

  /// Create a new visit with current location
  Future<CustomerVisit> createVisitWithLocation({
    required String customerCode,
    required String customerName,
    required VisitReason reason,
    String? reasonOther,
  }) async {
    try {
      final visitId = await generateVisitId();
      final markedTime = DateTime.now();
      final markedDate = DateTime.now();

      // Get current location
      LocationData? location;
      try {
        location = await _locationService.getCurrentLocation(
          timeout: const Duration(seconds: 15),
          accuracy: LocationAccuracy.high,
        );
        _logger.i(
          'Location obtained for visit: ${location?.latitude}, ${location?.longitude}',
        );
      } catch (e) {
        _logger.w('Failed to get location for visit: $e');
        // Continue without location - don't fail the visit
        location = null;
      }

      final visit = CustomerVisit(
        visitId: visitId,
        customerCode: customerCode,
        customerName: customerName,
        reason: reason,
        reasonOther: reasonOther,
        markedTime: markedTime,
        markedDate: markedDate,
        location: location,
        synced: false,
      );

      await saveVisit(visit);
      return visit;
    } catch (e) {
      _logger.e('Error creating visit with location: $e');
      rethrow;
    }
  }

  /// Get all visits from Drift
  Future<List<CustomerVisit>> getVisits() async {
    try {
      final rows = await db.select(db.customerVisitTable).get();
      return rows
          .map(
            (row) => CustomerVisit(
              visitId: '', // Not stored in DB, can be generated if needed
              customerCode: row.customerCode,
              customerName: row.customerName,
              reason: VisitReason.values.firstWhere(
                (r) => r.name == row.reason,
                orElse: () => VisitReason.other,
              ),
              markedTime: DateTime.parse('${row.visitDate}T${row.visitTime}'),
              markedDate: DateTime.parse(row.visitDate),
              location:
                  (row.latitude != null && row.latitude!.isNotEmpty)
                      ? LocationData(
                        latitude: double.tryParse(row.latitude ?? '') ?? 0.0,
                        longitude: double.tryParse(row.longitude ?? '') ?? 0.0,
                        timestamp: DateTime.parse(
                          '${row.visitDate}T${row.visitTime}',
                        ),
                      )
                      : null,
              synced: true, // You can add a synced field to the table if needed
            ),
          )
          .toList();
    } catch (e) {
      _logger.e('Error loading visits from DB: $e');
      return [];
    }
  }

  Future<List<CustomerVisit>> getUnsyncedVisits() async {
    final visits = await getVisits();
    return visits.where((visit) => !visit.synced).toList();
  }

  Future<void> markVisitAsSynced(String visitId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final visitsJson = prefs.getString(_visitsKey) ?? '[]';
      final visitsList = jsonDecode(visitsJson) as List;

      for (var visitMap in visitsList) {
        if (visitMap['visitId'] == visitId) {
          visitMap['synced'] = true;
          break;
        }
      }

      await prefs.setString(_visitsKey, jsonEncode(visitsList));
      _logger.i('Visit marked as synced: $visitId');
    } catch (e) {
      _logger.e('Error marking visit as synced: $e');
      rethrow;
    }
  }

  /// Get visits by customer code
  Future<List<CustomerVisit>> getVisitsByCustomer(String customerCode) async {
    final visits = await getVisits();
    return visits.where((visit) => visit.customerCode == customerCode).toList();
  }

  /// Get visits within a date range
  Future<List<CustomerVisit>> getVisitsByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final visits = await getVisits();
    return visits.where((visit) {
      return visit.markedTime.isAfter(startDate) &&
          visit.markedTime.isBefore(endDate);
    }).toList();
  }

  /// Clear all visits (for testing or reset purposes)
  Future<void> clearAllVisits() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_visitsKey);
      _logger.i('All visits cleared');
    } catch (e) {
      _logger.e('Error clearing visits: $e');
      rethrow;
    }
  }

  /// Check if customer has any visit records
  Future<bool> hasCustomerVisit(String customerCode) async {
    try {
      final count =
          await (db.selectOnly(db.customerVisitTable)
                ..addColumns([db.customerVisitTable.id.count()])
                ..where(
                  db.customerVisitTable.customerCode.equals(customerCode),
                ))
              .getSingleOrNull();

      final visitCount = count?.read(db.customerVisitTable.id.count()) ?? 0;
      return visitCount > 0;
    } catch (e) {
      _logger.e('Error checking customer visits: $e');
      return false;
    }
  }

  /// Get latest visit for a customer
  Future<CustomerVisitTableData?> getLatestCustomerVisit(
    String customerCode,
  ) async {
    try {
      return await (db.select(db.customerVisitTable)
            ..where((tbl) => tbl.customerCode.equals(customerCode))
            ..orderBy([
              (tbl) =>
                  OrderingTerm(expression: tbl.id, mode: OrderingMode.desc),
            ])
            ..limit(1))
          .getSingleOrNull();
    } catch (e) {
      _logger.e('Error getting latest visit: $e');
      return null;
    }
  }

  /// Get visit count for a customer
  Future<int> getCustomerVisitCount(String customerCode) async {
    try {
      final count =
          await (db.selectOnly(db.customerVisitTable)
                ..addColumns([db.customerVisitTable.id.count()])
                ..where(
                  db.customerVisitTable.customerCode.equals(customerCode),
                ))
              .getSingleOrNull();

      return await count?.read(db.customerVisitTable.id.count()) ?? 0;
    } catch (e) {
      _logger.e('Error getting visit count: $e');
      return 0;
    }
  }

  /// Try to upload visit to API, fallback to local DB if failed
  Future<void> createVisitWithApiFallback({
    required String customerCode,
    required String customerName,
    required VisitReason reason,
    String? reasonOther,
  }) async {
    final visitId = await generateVisitId();
    final markedTime = DateTime.now();
    final markedDate = DateTime.now();

    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? '';

    final user = await db.getCurrentUserLogin(username);
    final routeCode = prefs.getString('last_downloaded_collection_route');

    // Get current location
    LocationData? location;
    try {
      location = await _locationService.getCurrentLocation(
        timeout: const Duration(seconds: 15),
        accuracy: LocationAccuracy.high,
      );
      _logger.i(
        'Location obtained for visit: ${location?.latitude}, ${location?.longitude}',
      );
    } catch (e) {
      _logger.w('Failed to get location for visit: $e');
      location = null;
    }

    final visit = CustomerVisit(
      visitId: visitId,
      customerCode: customerCode,
      customerName: customerName,
      reason: reason,
      reasonOther: reasonOther,
      markedTime: markedTime,
      markedDate: markedDate,
      location: location,
      synced: false,
    );

    // Try to upload to API first
    final api = ApiService();
    final data = {
      'VISIT_DATA': {
        'customer_code': visit.customerCode,
        'customer_name': visit.customerName,
        'longitude': visit.location?.longitude,
        'latitude': visit.location?.latitude,
        'user_id': user?.code,
        'reason': visit.reason.name,
        'reason_other': visit.reasonOther,
        'date': visit.markedDate.toIso8601String().substring(0, 10),
        'timestamp': visit.markedTime.toIso8601String(),
        'branch': user?.branch,
        'cluster': user?.cluster,
        'route': routeCode,
      },
    };

    bool success = false;
    try {
      final response = await api.post(api.customerVisit, data: data);
      success = response is Map && response['status'] == 200;
    } catch (e) {
      _logger.w('Visit upload failed, saving locally: $visitId');
    }

    if (success) {
      // Save as synced in DB (optional, for history)
      await saveVisit(visit.copyWith(synced: true));
    } else {
      // Save as unsynced in DB
      await saveVisit(visit.copyWith(synced: false));
    }
  }
}
