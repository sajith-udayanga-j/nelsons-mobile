import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:mobile_sales_app/core/config/env_config.dart';
import 'package:mobile_sales_app/core/services/app_diagnostic_logger.dart';
import 'package:mobile_sales_app/core/services/token_storage.dart';

/// Typed exception thrown by [ApiService] for HTTP, network, and API errors.
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final Object? cause;

  const ApiException(this.message, {this.statusCode, this.cause});

  @override
  String toString() => message;
}

class ApiService {
  static final ApiService _instance = ApiService._internal();
  late final Dio _dio;
  final TokenStorage _tokenStorage;
  final Logger _logger = Logger();
  VoidCallback? onUnauthorized;

  static const String baseUrl = EnvConfig.apiBaseUrl;
  static const String project = EnvConfig.apiProjectPath;

  String get getCollections => '$baseUrl${project}get-sales-list';
  String get login => '$baseUrl${project}mobile-login';
  String get getBranches => '$baseUrl${project}get-branches';
  String get getClusters => '$baseUrl${project}get-clusters';
  String get getStores => '$baseUrl${project}get-stores';
  String get getRoots => '$baseUrl${project}get-routes';
  String get getClients => '$baseUrl${project}get-clients';
  String get getCustomers => '$baseUrl${project}get-customers';
  String get getItems => '$baseUrl${project}get-sale-items';
  String get getMainCategories => '$baseUrl${project}get-main-categories';
  String get activateMobile => '$baseUrl${project}activate-mobile';
  String get dayEndSales => '$baseUrl${project}dayendSales';
  String get dayEndCollections => '$baseUrl${project}dayendcollection';
  String get uploadLocation => '$baseUrl${project}SaveRoute';
  String get customerVisit => '$baseUrl${project}SaveVisit';
  String get getBanks => '$baseUrl${project}get-bank-details';
  String get saveSaleOrders => '$baseUrl${project}save-sale-orders';
  String get checkItemStock => '$baseUrl${project}check-item-stock';
  String get getCompanies => '$baseUrl${project}get-companies';
  String get saveSaleReceipts => '$baseUrl${project}save-sale-receipts';
  String get getReturnReasons => '$baseUrl${project}get-return-reasons';

  factory ApiService() => _instance;

  @visibleForTesting
  ApiService.withDependencies({
    Dio? dio,
    TokenStorage? tokenStorage,
    this.onUnauthorized,
  }) : _tokenStorage = tokenStorage ?? SecureTokenStorage() {
    _dio = dio ?? _createDefaultDio();
    _attachInterceptors();
  }

  ApiService._internal() : _tokenStorage = SecureTokenStorage() {
    _dio = _createDefaultDio();
    _attachInterceptors();
  }

  Dio _createDefaultDio() {
    return Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(minutes: 5),
        receiveTimeout: const Duration(minutes: 5),
        responseType: ResponseType.json,
      ),
    );
  }

  void _attachInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _tokenStorage.readToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          options.headers['Content-Type'] = 'application/json';
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          if (e.response?.statusCode == 401) {
            onUnauthorized?.call();
          }
          return handler.next(e);
        },
      ),
    );

    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(requestBody: true, responseBody: true, error: true),
      );
    }
  }

  Future<dynamic> fetchReturnReasons({required String clusterCode}) async {
    try {
      return await post(
        getReturnReasons,
        data: {'cl': clusterCode, 'cluster': clusterCode},
      );
    } on ApiException catch (e) {
      // Only fall back to GET if the endpoint rejects POST (405/404).
      if (e.statusCode == 405 || e.statusCode == 404) {
        return await get(
          getReturnReasons,
          queryParameters: {'cl': clusterCode, 'cluster': clusterCode},
        );
      }
      rethrow;
    }
  }

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final requestOptions =
          options ??
          Options(
            contentType: Headers.jsonContentType,
            responseType: ResponseType.json,
          );

      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: requestOptions,
        cancelToken: cancelToken,
      );

      if (response.data is String) {
        try {
          return jsonDecode(response.data as String);
        } catch (_) {
          return response.data;
        }
      }

      return response.data;
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final requestOptions = (options ?? Options()).copyWith(
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
      );

      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: requestOptions,
        cancelToken: cancelToken,
      );

      return response.data;
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  Future<dynamic> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response.data;
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  Future<dynamic> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response.data;
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  Never _handleError(DioException e) {
    _logger.e('API Error (${e.response?.statusCode}): ${e.message}');
    AppDiagnosticLogger.instance.logError(
      'API',
      '${e.requestOptions.method} ${e.requestOptions.path} -> HTTP ${e.response?.statusCode ?? 'NO_RESPONSE'}: ${e.message}',
      error: e.response?.data,
      stackTrace: e.stackTrace,
    );

    final response = e.response;
    if (response != null) {
      final statusCode = response.statusCode;
      final data = response.data;

      if (statusCode == 400 || statusCode == 422) {
        if (data is Map && data['errors'] is Map) {
          final errors = data['errors'] as Map;
          if (errors.isNotEmpty) {
            final firstError = errors.values.first;
            if (firstError is List && firstError.isNotEmpty) {
              throw ApiException(
                firstError.first.toString(),
                statusCode: statusCode,
                cause: e,
              );
            }
          }
        }
      }

      if (data is Map && data['message'] != null) {
        throw ApiException(
          data['message'].toString(),
          statusCode: statusCode,
          cause: e,
        );
      }

      throw ApiException(
        'Server error: $statusCode',
        statusCode: statusCode,
        cause: e,
      );
    }

    if (e.type == DioExceptionType.connectionTimeout) {
      throw ApiException(
        'Connection timeout. Please check your internet connection.',
        cause: e,
      );
    }
    if (e.type == DioExceptionType.receiveTimeout) {
      throw ApiException(
        'Server is taking too long to respond. Please try again.',
        cause: e,
      );
    }
    if (e.type == DioExceptionType.unknown && e.error != null) {
      throw ApiException(
        'Network error. Please check your connection.',
        cause: e,
      );
    }
    throw ApiException(
      'An unexpected error occurred. Please try again.',
      cause: e,
    );
  }

  Future<void> saveAuthToken(String token) => _tokenStorage.saveToken(token);

  Future<void> clearAuthToken() => _tokenStorage.clearToken();
}
