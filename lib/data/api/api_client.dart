import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:zuvo/data/api/exceptions.dart';
import '../api/models/auth_tokens.dart';
import '../services/secure_storage_services.dart';

class ApiClient {
  ApiClient._privateConstructor() {
    _dio = _createDio();
    _dioForRefresh = _createDio();
    _dio.interceptors.add(_createInterceptor());
  }

  static final ApiClient _instance = ApiClient._privateConstructor();

  factory ApiClient() => _instance;

  late final Dio _dio;
  late final Dio _dioForRefresh;
  final SecureStorageService _storageService = SecureStorageService();

  // TODO: Change To Actual URL
  static const String _baseUrl = "http://localhost:8000/";

  Dio _createDio() => Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(minutes: 10),
      receiveTimeout: const Duration(minutes: 10),
      responseType: ResponseType.json,
    ),
  );

  InterceptorsWrapper _createInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _storageService.getAccessToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (DioException err, handler) async {
        if (err.response?.statusCode == 401) {
          try {
            if (kDebugMode) {
              print("Token Expired, Attempting to Refresh...");
            }
            final refreshToken = await _storageService.getRefreshToken();
            if (refreshToken == null) {
              throw Exception(
                'No Refresh Token Available. Please Login Again.',
              );
            }

            final response = await _dioForRefresh.post(
              '/auth/refresh-token',
              data: {'refreshToken': refreshToken},
            );

            final tokens = AuthTokens.fromJson(response.data);
            await _storageService.saveTokens(
              accessToken: tokens.accessToken,
              refreshToken: tokens.accessToken,
            );

            err.requestOptions.headers['Authorization'] =
                'Bearer ${tokens.accessToken}';

            final retryResponse = await _dio.fetch(err.requestOptions);
            return handler.resolve(retryResponse);
          } catch (e) {
            await _storageService.deleteTokens();
            if (kDebugMode) {
              print("Failed to Refresh Token: $e");
            }
            return handler.next(err);
          }
        }
        return handler.next(err);
      },
    );
  }

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<dynamic> put(String path, {dynamic data, Options? options}) async {
    try {
      final response = await _dio.put(path, data: data, options: options);
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<dynamic> delete(String path, {Options? options}) async {
    try {
      final response = await _dio.delete(path, options: options);
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  dynamic _processResponse(Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return response.data;
      case 400:
        throw BadRequestException(response.data.toString());
      case 401:
      case 403:
        throw UnauthorisedException(response.data.toString());
      case 500:
      default:
        throw FetchDataException(
          'Error occurred while communicating with server with status code: ${response.statusCode}',
        );
    }
  }

  Exception _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return FetchDataException('Connection timed out.');
    } else if (e.response != null) {
      // The request was made and the server responded with a status code
      // that falls out of the range of 2xx and is also not 401.
      return _processResponse(e.response!);
    } else {
      // Something happened in setting up or sending the request that triggered an Error
      return FetchDataException('An unexpected error occurred: ${e.message}');
    }
  }
}
