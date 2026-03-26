// SOP Reference: 05-networking.md
//
// Adds Authorization header to every request.
// In a real app, reads token from secure storage.

import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // In a real app: read token from FlutterSecureStorage
    // final token = await preferences.getAccessToken();
    // if (token != null) {
    //   options.headers['Authorization'] = 'Bearer $token';
    // }

    options.headers['Accept'] = 'application/json';
    options.headers['Content-Type'] = 'application/json';

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      // In a real app: trigger token refresh or logout
      // Get.offAllNamed(AppRoutes.splash);
    }
    handler.next(err);
  }
}
