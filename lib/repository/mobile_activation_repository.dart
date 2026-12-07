import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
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
  }) async {
    try {
      final response = await _apiService.post(
        _apiService.activateMobile,
        data: {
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

  Future<String> generateUniqueDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();
    String deviceInfoString;

    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidInfo = await deviceInfo.androidInfo;
      deviceInfoString =
          '${androidInfo.manufacturer}_${androidInfo.model}_${androidInfo.id}';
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
