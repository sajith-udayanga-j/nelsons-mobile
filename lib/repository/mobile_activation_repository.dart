import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/core/services/api_service.dart';

class MobileActivationRepository {
  final ApiService _apiService = ApiService();
  final Logger _logger = Logger();

  Future<Map<String, dynamic>> activateDevice({
    required String phoneModel,
    required String macAddress,
    required String name,
    required String mobileNumber,
    required String clusterCode,
  }) async {
    try {
      final response = await _apiService.post(
        _apiService.activateMobile,
        data: {
          'cl': clusterCode,
          'model': phoneModel,
          'macAddress': macAddress,
          'name': name,
          'mobile': mobileNumber,
        },
      );
      _logger.i('Activation response: $response');
      return response as Map<String, dynamic>;
    } catch (e) {
      _logger.e('Activation error: $e');
      rethrow;
    }
  }

  static const MethodChannel _deviceChannel = MethodChannel(
    'com.softmaster.device/id',
  );

  Future<String> generateUniqueDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();
    String deviceInfoString;

    if (defaultTargetPlatform == TargetPlatform.android) {
      String? androidId;
      try {
        androidId = await _deviceChannel.invokeMethod<String>('getAndroidId');
      } catch (e) {
        _logger.w('Failed to read ANDROID_ID via MethodChannel: $e');
      }

      final androidInfo = await deviceInfo.androidInfo;
      if (androidId != null &&
          androidId.trim().isNotEmpty &&
          androidId != '9774d56d682e549c') {
        deviceInfoString = 'android_${androidId.trim()}_${androidInfo.model}';
      } else {
        deviceInfoString =
            '${androidInfo.manufacturer}_${androidInfo.model}_${androidInfo.id}';
      }
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      final iosInfo = await deviceInfo.iosInfo;
      deviceInfoString =
          '${iosInfo.name}_${iosInfo.model}_${iosInfo.identifierForVendor}';
    } else {
      deviceInfoString = 'UnknownDevice';
    }

    // Hash and truncate
    final bytes = utf8.encode(deviceInfoString);
    final digest = sha256.convert(bytes);
    final shortId = digest.toString().substring(0, 12); // First 12 chars

    return shortId;
  }

  //Get Mobile Phone Model
  Future<String> getPhoneModel() async {
    final deviceInfo = DeviceInfoPlugin();

    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidInfo = await deviceInfo.androidInfo;

      String model = androidInfo.model;

      return model;
    } else {
      return "Unsupported Device";
    }
  }
}
