import 'dart:async';

import 'package:battery_plus/battery_plus.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/repository/sale_order_repository.dart';

class AutoSyncService {
  final SaleOrderRepository _repository;
  final Duration interval;
  final Logger _logger = Logger();

  Timer? _timer;
  StreamSubscription<List<ConnectivityResult>>? _connectSub;
  final Battery _battery = Battery();

  bool _isRunning = false;
  bool _syncInProgress = false;

  AutoSyncService(
    this._repository, {
    this.interval = const Duration(minutes: 2),
  });

  void start() {
    if (_isRunning) return;
    _isRunning = true;

    // start a periodic timer (also will run immediately once)
    _runOnce(); // immediate attempt
    _timer = Timer.periodic(interval, (_) => _runOnce());

    // optionally listen to connectivity changes to attempt immediate sync on reconnection
    _connectSub = Connectivity().onConnectivityChanged.listen((results) {
      if (!_isRunning) return;

      // Check if any connection type is wifi or mobile
      final hasGoodConnection = results.any(
        (result) =>
            result == ConnectivityResult.wifi ||
            result == ConnectivityResult.mobile,
      );

      if (hasGoodConnection) {
        _logger.i('Connectivity restored - attempting auto sync');
        _runOnce();
      }
    });

    _logger.i('AutoSyncService started (interval: ${interval.inMinutes} min)');
  }

  Future<void> stop() async {
    _timer?.cancel();
    await _connectSub?.cancel();
    _timer = null;
    _isRunning = false;
    _logger.i('AutoSyncService stopped');
  }

  Future<void> _runOnce() async {
    if (_syncInProgress) {
      _logger.d('AutoSyncService: sync already in progress - skipping');
      return;
    }
    _syncInProgress = true;
    try {
      final connectivityResults = await Connectivity().checkConnectivity();
      final hasNetwork = connectivityResults.any(
        (result) =>
            result == ConnectivityResult.wifi ||
            result == ConnectivityResult.mobile,
      );
      if (!hasNetwork) {
        _logger.d('AutoSyncService: no network - skipping attempt');
        return;
      }

      final batteryLevel = await _battery.batteryLevel;
      // require at least 20% battery for background sync (tunable)
      if (batteryLevel < 20) {
        _logger.d(
          'AutoSyncService: battery too low ($batteryLevel%) - skipping attempt',
        );
        return;
      }

      // Call repository upload only for pending (is_upload == false)
      _logger.i(
        'AutoSyncService: conditions OK - attempting upload of pending sales',
      );
      await _repository.uploadPendingOrders(
        onProgress: (status) {
          _logger.i('AutoSyncService: upload status - $status');
        },
      );
      _logger.i('AutoSyncService: upload attempt finished');
    } catch (e) {
      _logger.w('AutoSyncService upload attempt failed: $e');
      // swallow - next timer tick will retry
    } finally {
      _syncInProgress = false;
    }
  }
}
