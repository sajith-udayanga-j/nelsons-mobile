import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

class BluetoothPrinterDevice {
  final String name;
  final String macAddress;

  const BluetoothPrinterDevice({
    required this.name,
    required this.macAddress,
  });
}

class BluetoothPrinterException implements Exception {
  final String message;

  const BluetoothPrinterException(this.message);

  @override
  String toString() => message;
}

class BluetoothPrinterService {
  /// Request runtime Bluetooth permissions on Android / iOS.
  /// Throws [BluetoothPrinterException] if permissions are denied or Bluetooth is off.
  Future<void> ensurePermissionsAndBluetooth() async {
    if (Platform.isAndroid) {
      final statuses = await [
        Permission.bluetoothConnect,
        Permission.bluetoothScan,
      ].request();

      final connectStatus = statuses[Permission.bluetoothConnect];
      final scanStatus = statuses[Permission.bluetoothScan];

      if (connectStatus == PermissionStatus.permanentlyDenied ||
          scanStatus == PermissionStatus.permanentlyDenied) {
        throw const BluetoothPrinterException(
          'Bluetooth permission is permanently denied. Please enable Nearby Devices permission in App Settings.',
        );
      }

      // Check plugin's native permission helper (covers Android < 12 too)
      final nativeGranted =
          await PrintBluetoothThermal.isPermissionBluetoothGranted;
      if (!nativeGranted &&
          connectStatus != PermissionStatus.granted &&
          scanStatus != PermissionStatus.granted) {
        throw const BluetoothPrinterException(
          'Bluetooth permission is required to scan and connect to thermal printers.',
        );
      }
    } else if (Platform.isIOS) {
      final status = await Permission.bluetooth.request();
      if (status.isPermanentlyDenied) {
        throw const BluetoothPrinterException(
          'Bluetooth permission is denied. Please enable Bluetooth in iOS Settings.',
        );
      }
    }

    final isEnabled = await PrintBluetoothThermal.bluetoothEnabled;
    if (!isEnabled) {
      throw const BluetoothPrinterException(
        'Bluetooth is turned off. Please turn on Bluetooth and try again.',
      );
    }
  }

  /// Open OS app settings so the user can grant permissions if permanently denied.
  Future<bool> openSystemAppSettings() => openAppSettings();

  /// Returns paired Bluetooth devices (Android) or nearby devices (iOS).
  Future<List<BluetoothPrinterDevice>> getPairedDevices() async {
    await ensurePermissionsAndBluetooth();
    final List<BluetoothInfo> devices =
        await PrintBluetoothThermal.pairedBluetooths;
    return devices
        .where((d) => d.macAdress.trim().isNotEmpty)
        .map(
          (d) => BluetoothPrinterDevice(
            name: d.name.trim().isEmpty ? 'Unknown Printer' : d.name.trim(),
            macAddress: d.macAdress.trim(),
          ),
        )
        .toList();
  }

  /// Checks whether a Bluetooth printer socket is currently connected.
  Future<bool> isConnected() async {
    try {
      return await PrintBluetoothThermal.connectionStatus;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('BluetoothPrinterService.isConnected error: $e');
      }
      return false;
    }
  }

  /// Connects to the Bluetooth printer at [macAddress].
  Future<bool> connect(String macAddress) async {
    await ensurePermissionsAndBluetooth();

    // Disconnect any previous connection cleanly before connecting
    try {
      final currentlyConnected = await PrintBluetoothThermal.connectionStatus;
      if (currentlyConnected) {
        await PrintBluetoothThermal.disconnect;
        await Future.delayed(const Duration(milliseconds: 250));
      }
    } catch (_) {
      // Ignore disconnect errors when switching printers
    }

    final connected = await PrintBluetoothThermal.connect(
      macPrinterAddress: macAddress,
    );
    if (!connected) {
      throw const BluetoothPrinterException(
        'Could not connect to the printer. Make sure the printer is powered on, in range, and not connected to another device.',
      );
    }
    return true;
  }

  /// Disconnects the active Bluetooth printer.
  Future<bool> disconnect() async {
    try {
      return await PrintBluetoothThermal.disconnect;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('BluetoothPrinterService.disconnect error: $e');
      }
      return false;
    }
  }

  /// Sends raw ESC/POS [bytes] to the connected printer.
  /// If disconnected and [fallbackMacAddress] is provided, auto-reconnects first.
  Future<bool> printBytes(
    List<int> bytes, {
    String? fallbackMacAddress,
  }) async {
    await ensurePermissionsAndBluetooth();

    bool connected = await PrintBluetoothThermal.connectionStatus;
    if (!connected) {
      if (fallbackMacAddress == null || fallbackMacAddress.trim().isEmpty) {
        throw const BluetoothPrinterException(
          'No Bluetooth printer connected. Please set up a printer in Settings.',
        );
      }
      connected = await connect(fallbackMacAddress.trim());
    }

    if (!connected) {
      throw const BluetoothPrinterException(
        'Unable to connect to the saved Bluetooth printer.',
      );
    }

    final result = await PrintBluetoothThermal.writeBytes(bytes);
    if (!result) {
      throw const BluetoothPrinterException(
        'Failed to send data to the printer. Check paper and Bluetooth connection.',
      );
    }
    return true;
  }
}
