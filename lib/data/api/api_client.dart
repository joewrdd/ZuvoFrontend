import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../api/models/auth_tokens.dart';
import '../services/http_service.dart';
import '../services/token_manager.dart';
import '../services/interfaces/i_api_client.dart';

class ApiClient implements IApiClient {
  final HttpService _httpService;
  final TokenManager _tokenManager;
  late final Dio _dioForRefresh;

  ApiClient({
    required HttpService httpService,
    required TokenManager tokenManager,
  }) : _httpService = httpService,
       _tokenManager = tokenManager {
    _dioForRefresh = _createDio();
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

  @override
  Future<bool> refreshToken() async {
    try {
      if (kDebugMode) {
        print("Token Expired, Attempting to Refresh...");
      }
      final refreshToken = await _tokenManager.getRefreshToken();
      if (refreshToken == null) {
        throw Exception('No Refresh Token Available. Please Login Again.');
      }

      final response = await _dioForRefresh.post(
        '/auth/refresh-token',
        data: {'refreshToken': refreshToken},
      );

      final tokens = AuthTokens.fromJson(response.data);
      await _tokenManager.saveTokens(
        accessToken: tokens.accessToken,
        refreshToken: tokens.refreshToken ?? '',
      );

      return true;
    } catch (e) {
      await _tokenManager.deleteTokens();
      if (kDebugMode) {
        print("Failed To Refresh Token: $e");
      }
      return false;
    }
  }

  @override
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final options = await _createAuthOptions();
    return _httpService.get(
      path,
      queryParameters: queryParameters,
      options: options,
    );
  }

  @override
  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    final authOptions = await _createAuthOptions();
    final mergedOptions = _mergeOptions(options, authOptions);
    return _httpService.post(
      path,
      data: data,
      queryParameters: queryParameters,
      options: mergedOptions,
    );
  }

  @override
  Future<dynamic> put(String path, {dynamic data, Options? options}) async {
    final authOptions = await _createAuthOptions();
    final mergedOptions = _mergeOptions(options, authOptions);
    return _httpService.put(path, data: data, options: mergedOptions);
  }

  @override
  Future<dynamic> delete(String path, {Options? options}) async {
    final authOptions = await _createAuthOptions();
    final mergedOptions = _mergeOptions(options, authOptions);
    return _httpService.delete(path, options: mergedOptions);
  }

  Future<Options> _createAuthOptions() async {
    final token = await _tokenManager.getAccessToken();
    return Options(
      headers: token != null ? {'Authorization': 'Bearer $token'} : null,
    );
  }

  Options _mergeOptions(Options? existing, Options auth) {
    if (existing == null) return auth;

    final mergedHeaders = <String, dynamic>{};
    if (auth.headers != null) mergedHeaders.addAll(auth.headers!);
    if (existing.headers != null) mergedHeaders.addAll(existing.headers!);

    return existing.copyWith(headers: mergedHeaders);
  }
}
