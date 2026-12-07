import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mobile_sales_app/business_logic/models/location_data_model.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/services/auto_location_tracking_service.dart';
import 'package:mobile_sales_app/core/services/location_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _SlowLocationService implements LocationService {
  final Completer<void> started = Completer<void>();
  final Completer<void> release = Completer<void>();
  int calls = 0;

  @override
  Future<LocationData?> getCurrentLocation({
    LocationAccuracy accuracy = LocationAccuracy.high,
    Duration timeout = const Duration(seconds: 15),
  }) async {
    calls++;
    if (!started.isCompleted) {
      started.complete();
    }
    await release.future;
    return null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('executeTrackingTick prevents overlapping concurrent ticks', () async {
    SharedPreferences.setMockInitialValues({
      'isAuthenticated': true,
      'username': 'rep1',
    });
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    final trackingService = AutoLocationTrackingService(db);
    final slowLocation = _SlowLocationService();

    final firstTick = trackingService.executeTrackingTick(
      service: slowLocation,
      username: 'rep1',
    );
    await slowLocation.started.future;

    // Second tick while first is still in progress should return immediately.
    await trackingService.executeTrackingTick(
      service: slowLocation,
      username: 'rep1',
    );
    expect(slowLocation.calls, 1);

    slowLocation.release.complete();
    await firstTick;
  });
}
