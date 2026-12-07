import 'dart:async';
// import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:geolocator/geolocator.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/core/services/api_service.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/services/location_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';

class AutoLocationTrackingService {
  final AppDatabase db;
  final Logger _logger = Logger();
  Timer? _timer;
  bool _isTickInProgress = false;

  AutoLocationTrackingService(this.db);

  // Future<void> start({Duration interval = const Duration(minutes: 5)}) async {
  //   final service = LocationService();
  //   final enabled = await service.isLocationServiceEnabled();
  //   var permission = await service.checkPermission();
  //   if (!enabled || permission == LocationPermission.denied) {
  //     permission = await service.requestPermission();
  //     if (permission == LocationPermission.denied ||
  //         permission == LocationPermission.deniedForever) {
  //       return;
  //     }
  //   }

  //   final prefs = await SharedPreferences.getInstance();
  //   final isAuthenticated = prefs.getBool('isAuthenticated') ?? false;

  //   if (!isAuthenticated) {
  //     return;
  //   }

  //   final username = prefs.getString('username') ?? '';

  //   _timer?.cancel();
  //   _timer = Timer.periodic(interval, (timer) async {

  //     final location = await service.getCurrentLocation();
  //     final user = await db.getCurrentUserLogin(username);
  //     if (location != null) {
  //       await db.into(db.locationDataTable).insert(
  //         LocationDataTableCompanion.insert(
  //           latitude: location.latitude,
  //           longitude: location.longitude,
  //           accuracy: location.accuracy ?? 0.0,
  //           timestamp: location.timestamp.toIso8601String(),
  //           branch: Value(user?.branch ?? ''),
  //           cluster: Value(user?.cluster ?? ''),
  //           route: Value(null),
  //           username: Value(username),
  //           userId: Value((user?.code ?? '').toString()),
  //         ),
  //       );
  //     }
  //   });
  // }

  Future<void> start({Duration interval = const Duration(minutes: 5)}) async {
    final service = LocationService();
    final enabled = await service.isLocationServiceEnabled();
    var permission = await service.checkPermission();
    if (!enabled || permission == LocationPermission.denied) {
      permission = await service.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return;
      }
    }

    final prefs = await SharedPreferences.getInstance();
    final isAuthenticated = prefs.getBool('isAuthenticated') ?? false;
    if (!isAuthenticated) {
      return;
    }

    final username = prefs.getString('username') ?? '';
    final routeCode = prefs.getString('last_downloaded_collection_route');

    _logger.d('Starting location tracking (route: ${routeCode ?? 'none'})');

    _timer?.cancel();
    _timer = Timer.periodic(interval, (timer) async {
      await executeTrackingTick(
        service: service,
        username: username,
        routeCode: routeCode,
      );
    });
  }

  /// Executes a single tracking tick with a re-entrancy guard so slow network
  /// or GPS calls cannot overlap and double-insert/upload location records.
  Future<void> executeTrackingTick({
    LocationService? service,
    required String username,
    String? routeCode,
  }) async {
    if (_isTickInProgress) return;
    _isTickInProgress = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!(prefs.getBool('isAuthenticated') ?? false)) {
        stop();
        return;
      }

      final locService = service ?? LocationService();
      final location = await locService.getCurrentLocation();
      final user = await db.getCurrentUserLogin(username);

      // sync any unsynced records
      await syncUnsyncedLocations();

      if (location != null) {
        final locationData = {
          'LOCATION_DATA': {
            'longitude': location.longitude,
            'latitude': location.latitude,
            'accuracy': location.accuracy ?? 0.0,
            'timestamp': location.timestamp.toIso8601String(),
            'branch': user?.branch ?? '',
            'cluster': user?.cluster ?? '',
            'route': routeCode ?? '',
            'username': username,
            'user_id': (user?.code ?? '').toString(),
          },
        };

        try {
          final api = ApiService();
          final response = await api.post(
            api.uploadLocation,
            data: locationData,
          );

          if (response is! Map || response['status'] != 200) {
            throw Exception('Upload failed');
          }
        } catch (e) {
          // On failure, save to local database as unsynced
          await db
              .into(db.locationDataTable)
              .insert(
                LocationDataTableCompanion.insert(
                  latitude: location.latitude,
                  longitude: location.longitude,
                  accuracy: location.accuracy ?? 0.0,
                  timestamp: location.timestamp.toIso8601String(),
                  branch: Value(user?.branch ?? ''),
                  cluster: Value(user?.cluster ?? ''),
                  route: Value(routeCode ?? ''),
                  username: Value(username),
                  userId: Value((user?.code ?? '').toString()),
                  synced: const Value(false),
                ),
              );
        }
      }
    } finally {
      _isTickInProgress = false;
    }
  }

  Future<void> syncUnsyncedLocations() async {
    final api = ApiService();
    final unsynced =
        await (db.select(db.locationDataTable)
          ..where((tbl) => tbl.synced.equals(false))).get();

    for (final record in unsynced) {
      final locationData = {
        'LOCATION_DATA': {
          'latitude': record.latitude,
          'longitude': record.longitude,
          'accuracy': record.accuracy,
          'timestamp': record.timestamp,
          'branch': record.branch,
          'cluster': record.cluster,
          'route': record.route,
          'username': record.username,
          'user_id': record.userId,
        },
      };

      try {
        final response = await api.post(api.uploadLocation, data: locationData);
        if (response is Map && response['status'] == 200) {
          // Mark as synced
          await (db.update(db.locationDataTable)..where(
            (tbl) => tbl.id.equals(record.id),
          )).write(LocationDataTableCompanion(synced: Value(true)));
        }
      } catch (e) {
        Logger().e('Failed to sync location: $e');
      }
    }
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }
}

final autoLocationTrackingProvider = Provider<AutoLocationTrackingService>((
  ref,
) {
  final db = ref.read(appDatabaseProvider);
  return AutoLocationTrackingService(db);
});
