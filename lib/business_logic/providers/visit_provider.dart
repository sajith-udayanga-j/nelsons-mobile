import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mobile_sales_app/business_logic/models/customer_visit.dart';
import 'package:mobile_sales_app/business_logic/models/location_data_model.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';
import 'package:mobile_sales_app/core/services/location_service.dart';
import 'package:mobile_sales_app/repository/customer_visit_repository.dart';

class CustomerVisitState {
  final List<CustomerVisit> visits;
  final bool isLoading;
  final String? error;
  final bool isLocationLoading;
  final LocationData? lastLocation;

  CustomerVisitState({
    this.visits = const [],
    this.isLoading = false,
    this.error,
    this.isLocationLoading = false,
    this.lastLocation,
  });

  CustomerVisitState copyWith({
    List<CustomerVisit>? visits,
    bool? isLoading,
    String? error,
    bool? isLocationLoading,
    LocationData? lastLocation,
  }) {
    return CustomerVisitState(
      visits: visits ?? this.visits,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isLocationLoading: isLocationLoading ?? this.isLocationLoading,
      lastLocation: lastLocation ?? this.lastLocation,
    );
  }
}

// Add this provider to track visit updates
final visitUpdateProvider = StateProvider<int>((ref) => 0);

class CustomerVisitNotifier extends StateNotifier<CustomerVisitState> {
  final CustomerVisitRepository _repository;
  final LocationService _locationService = LocationService();
  final Ref _ref;

  CustomerVisitNotifier(this._repository, this._ref) : super(CustomerVisitState());

  /// Create and save a visit with location
  Future<void> createVisit({
    required String customerCode,
    required String customerName,
    required VisitReason reason,
    String? reasonOther,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final visit = await _repository.createVisitWithLocation(
        customerCode: customerCode,
        customerName: customerName,
        reason: reason,
        reasonOther: reasonOther,
      );
      
      final updatedVisits = [...state.visits, visit];
      
      state = state.copyWith(
        visits: updatedVisits,
        isLoading: false,
        lastLocation: visit.location,
      );

      // Notify that visits have been updated to trigger customer list refresh
      _ref.read(visitUpdateProvider.notifier).state++;
      
      // Refresh the customer list with updated visit info
      _ref.read(masterDataProvider.notifier).loadLocalCustomersWithVisitInfo();
      
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to create visit: $e',
        isLoading: false,
      );
    }
  }

  /// Try to upload visit to API, fallback to local DB if failed
  Future<void> createVisitWithApiFallback({
    required String customerCode,
    required String customerName,
    required VisitReason reason,
    String? reasonOther,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _repository.createVisitWithApiFallback(
        customerCode: customerCode,
        customerName: customerName,
        reason: reason,
        reasonOther: reasonOther,
      );
      // Reload visits after save
      await loadVisits();
      state = state.copyWith(isLoading: false);
      _ref.read(visitUpdateProvider.notifier).state++;
      _ref.read(masterDataProvider.notifier).loadLocalCustomersWithVisitInfo();
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to create visit: $e',
        isLoading: false,
      );
    }
  }

  /// Check location permission status
  Future<LocationPermission> checkLocationPermission() async {
    return await _locationService.checkPermission();
  }

  /// Request location permission
  Future<LocationPermission> requestLocationPermission() async {
    return await _locationService.requestPermission();
  }

  /// Get current location for testing
  Future<void> getCurrentLocation() async {
    state = state.copyWith(isLocationLoading: true, error: null);
    
    try {
      final location = await _locationService.getCurrentLocation();
      state = state.copyWith(
        lastLocation: location,
        isLocationLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to get location: $e',
        isLocationLoading: false,
      );
    }
  }

  /// Load all visits
  Future<void> loadVisits() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final visits = await _repository.getVisits();
      state = state.copyWith(
        visits: visits,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to load visits: $e',
        isLoading: false,
      );
    }
  }

  /// Get unsynced visits for upload
  Future<List<CustomerVisit>> getUnsyncedVisits() async {
    return await _repository.getUnsyncedVisits();
  }

  /// Mark visit as synced
  Future<void> markVisitAsSynced(String visitId) async {
    try {
      await _repository.markVisitAsSynced(visitId);
      
      // Update local state
      final updatedVisits = state.visits.map((visit) {
        if (visit.visitId == visitId) {
          return visit.copyWith(synced: true);
        }
        return visit;
      }).toList();
      
      state = state.copyWith(visits: updatedVisits);
    } catch (e) {
      state = state.copyWith(error: 'Failed to mark visit as synced: $e');
    }
  }

  /// Clear error state
  void clearError() {
    state = state.copyWith(error: null);
  }
}

final customerVisitRepositoryProvider = Provider<CustomerVisitRepository>((ref) {
  final db = ref.read(appDatabaseProvider);
  return CustomerVisitRepository(db);
});

// Update the provider to pass ref
final customerVisitProvider = StateNotifierProvider<CustomerVisitNotifier, CustomerVisitState>((ref) {
  final repository = ref.read(customerVisitRepositoryProvider);
  return CustomerVisitNotifier(repository, ref);
});

/// Provider for location service
final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});