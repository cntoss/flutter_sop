// SOP Reference: 02-architecture.md
//
// Repository sits between controller and remote source.
// - Calls remote source inside try-catch
// - Wraps result in Either<AppError, T>
// - Handles caching, error mapping, source coordination

import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/errors/app_error.dart';
import '../../../../core/utils/app_logger.dart';
import '../model/user_model.dart';
import '../source/user_remote_source.dart';

class UserRepository {
  final UserRemoteSource _remoteSource;

  const UserRepository(this._remoteSource);

  /// Fetches all users, returns Either for clean error handling
  Future<Either<AppError, List<UserModel>>> getUsers() async {
    try {
      final users = await _remoteSource.getUsers();
      return right(users);
    } on DioException catch (e) {
      appLogger.e('getUsers DioException: ${e.message}');
      return left(_mapDioError(e));
    } on SocketException {
      return left(const ApiConnectionError());
    } catch (e) {
      appLogger.e('getUsers unexpected error: $e');
      return left(InternalAppError(e.toString()));
    }
  }

  /// Fetches a single user by ID
  Future<Either<AppError, UserModel>> getUserById(int id) async {
    try {
      final user = await _remoteSource.getUserById(id);
      return right(user);
    } on DioException catch (e) {
      appLogger.e('getUserById DioException: ${e.message}');
      return left(_mapDioError(e));
    } on SocketException {
      return left(const ApiConnectionError());
    } catch (e) {
      appLogger.e('getUserById unexpected error: $e');
      return left(InternalAppError(e.toString()));
    }
  }

  /// Maps DioException to typed AppError
  AppError _mapDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiTimeoutError();
      case DioExceptionType.connectionError:
        return const ApiConnectionError();
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final message = e.response?.data?['message']?.toString() ??
            'Server error ($statusCode)';
        return ApiErrorResponse(message: message, statusCode: statusCode);
      default:
        return InternalAppError(e.message ?? 'Unknown network error');
    }
  }
}
