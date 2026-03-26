// SOP Reference: 05-networking.md
//
// DioApiClient wraps Dio and provides typed HTTP methods.
// Registered globally in AppInitializer.

import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'interceptors/auth_interceptor.dart';

class DioApiClient {
  late final Dio _dio;

  DioApiClient({required String baseUrl}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    // SOP: Interceptors in order - Auth, Logger (debug only)
    _dio.interceptors.addAll([
      AuthInterceptor(),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        compact: true,
      ),
    ]);
  }

  Future<dynamic> get(String endpoint, {Map<String, dynamic>? queryParams}) async {
    final response = await _dio.get(endpoint, queryParameters: queryParams);
    return response.data;
  }

  Future<dynamic> post(String endpoint, {dynamic body}) async {
    final response = await _dio.post(endpoint, data: body);
    return response.data;
  }

  Future<dynamic> put(String endpoint, {dynamic body}) async {
    final response = await _dio.put(endpoint, data: body);
    return response.data;
  }

  Future<dynamic> delete(String endpoint) async {
    final response = await _dio.delete(endpoint);
    return response.data;
  }
}
