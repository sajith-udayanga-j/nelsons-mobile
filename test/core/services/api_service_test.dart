import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/core/config/env_config.dart';
import 'package:mobile_sales_app/core/services/api_service.dart';
import 'package:mobile_sales_app/core/services/token_storage.dart';

class _InMemoryTokenStorage implements TokenStorage {
  String? _token;

  @override
  Future<void> clearToken() async => _token = null;

  @override
  Future<String?> readToken() async => _token;

  @override
  Future<void> saveToken(String token) async => _token = token;
}

class _FakeHttpClientAdapter implements HttpClientAdapter {
  ResponseBody Function(RequestOptions options)? handler;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return handler!(options);
  }
}

void main() {
  group('EnvConfig', () {
    test('provides default apiBaseUrl and apiProjectPath', () {
      expect(EnvConfig.apiBaseUrl, isNotEmpty);
      expect(EnvConfig.apiProjectPath, '/mobile/');
    });
  });

  group('ApiService', () {
    late _InMemoryTokenStorage tokenStorage;
    late _FakeHttpClientAdapter adapter;
    late Dio dio;
    var unauthorizedCalled = false;
    late ApiService apiService;

    setUp(() {
      tokenStorage = _InMemoryTokenStorage();
      adapter = _FakeHttpClientAdapter();
      dio = Dio(BaseOptions(baseUrl: EnvConfig.apiBaseUrl))
        ..httpClientAdapter = adapter;
      unauthorizedCalled = false;
      apiService = ApiService.withDependencies(
        dio: dio,
        tokenStorage: tokenStorage,
        onUnauthorized: () => unauthorizedCalled = true,
      );
    });

    test('attaches Bearer token from TokenStorage', () async {
      await apiService.saveAuthToken('secret-jwt');
      String? capturedAuth;

      adapter.handler = (options) {
        capturedAuth = options.headers['Authorization']?.toString();
        return ResponseBody.fromString(
          '{"status": 200}',
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      };

      final res = await apiService.get('/test');
      expect(capturedAuth, 'Bearer secret-jwt');
      expect(res, {'status': 200});
    });

    test('throws ApiException and triggers onUnauthorized on 401', () async {
      adapter.handler = (options) {
        return ResponseBody.fromString(
          '{"message": "Unauthorized"}',
          401,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      };

      await expectLater(
        () => apiService.get('/protected'),
        throwsA(
          isA<ApiException>()
              .having((e) => e.statusCode, 'statusCode', 401)
              .having((e) => e.message, 'message', 'Unauthorized'),
        ),
      );
      expect(unauthorizedCalled, isTrue);
    });

    test('extracts first validation error on 422', () async {
      adapter.handler = (options) {
        return ResponseBody.fromString(
          '{"errors": {"username": ["Username is required"]}}',
          422,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      };

      await expectLater(
        () => apiService.post('/login', data: {}),
        throwsA(
          isA<ApiException>()
              .having((e) => e.statusCode, 'statusCode', 422)
              .having((e) => e.message, 'message', 'Username is required'),
        ),
      );
    });
  });
}
