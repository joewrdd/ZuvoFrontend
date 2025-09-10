import 'package:dio/dio.dart';

abstract class IApiClient {
  Future<bool> refreshToken();
  
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  });

  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  });

  Future<dynamic> put(
    String path, {
    dynamic data,
    Options? options,
  });

  Future<dynamic> delete(
    String path, {
    Options? options,
  });
}