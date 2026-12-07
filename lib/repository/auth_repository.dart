
import 'package:mobile_sales_app/core/services/api_service.dart';

class AuthRepository {
  final ApiService _apiService = ApiService();

  Future<Map<String, dynamic>> login({
    required String maccAddress,
    required String username,
    required String password,
    required String cluster,
    required String branch,
  }) async {
    try {
      final response = await _apiService.post(
        _apiService.login,
        data: {
          'mac': maccAddress,
          'username': username,
          'password': password,
          'cl': cluster,
          'bc': branch,
        },
      );

      // response is already decoded JSON from Dio
      if (response is Map<String, dynamic>) {
        return response;
      }

      return {'status': 0, 'message': 'Invalid response format'};
    } catch (e) {
      return {'status': 0, 'message': e.toString()};
    }
  }

  Future<void> logout() async {
    // TODO: Implement logout logic
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
