import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../api/exceptions.dart';

class HttpService {
  late final Dio _dio;

  HttpService() {
    _dio = _createDio();
  }

  static const String _baseUrl = "http://localhost:8000/";

  Dio _createDio() => Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(minutes: 10),
      receiveTimeout: const Duration(minutes: 10),
      responseType: ResponseType.json,
    ),
  );

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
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
      if (kDebugMode) {
        print('=== HTTP POST REQUEST DEBUG ===');
        print('URL: $_baseUrl$path');
        print('Headers: ${options?.headers}');
        print('Query Parameters: $queryParameters');
        print('Request Data: ${_sanitizeData(data)}');
        print('Data Type: ${data.runtimeType}');
        if (data is Map) {
          print('Data Keys: ${data.keys.toList()}');
          data.forEach((key, value) {
            final sanitizedValue = _sanitizeValue(key, value);
            debugPrint('  $key: $sanitizedValue (${value.runtimeType})');
          });
        }
        print('==============================');
      }
      
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      
      if (kDebugMode) {
        print('=== HTTP POST RESPONSE DEBUG ===');
        print('Status Code: ${response.statusCode}');
        print('Response Headers: ${response.headers}');
        print('Response Data: ${response.data}');
        print('===============================');
      }
      
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on DioException catch (e) {
      if (kDebugMode) {
        print('=== HTTP POST ERROR DEBUG ===');
        print('Error Type: ${e.type}');
        print('Error Message: ${e.message}');
        print('Response Status: ${e.response?.statusCode}');
        print('Response Data: ${e.response?.data}');
        print('============================');
      }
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
      return _processResponse(e.response!);
    } else {
      return FetchDataException('An unexpected error occurred: ${e.message}');
    }
  }

  dynamic _sanitizeData(dynamic data) {
    if (data is Map) {
      final sanitized = <String, dynamic>{};
      data.forEach((key, value) {
        sanitized[key] = _sanitizeValue(key, value);
      });
      return sanitized;
    }
    return data;
  }

  String _sanitizeValue(String key, dynamic value) {
    final sensitiveKeys = ['password', 'token', 'secret', 'key', 'authorization'];
    if (sensitiveKeys.any((sensitive) => key.toLowerCase().contains(sensitive))) {
      return '[REDACTED]';
    }
    return value.toString();
  }
}
