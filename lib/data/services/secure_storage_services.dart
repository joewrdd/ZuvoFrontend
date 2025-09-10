import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'interfaces/i_storage_service.dart';

class SecureStorageService implements IStorageService {
  final _storage = const FlutterSecureStorage();

  static const _accessTokenKey = 'accessToken';
  static const _refreshTokenKey = 'refreshToken';

  @override
  Future<void> save(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  @override
  Future<String?> get(String key) async {
    return await _storage.read(key: key);
  }

  @override
  Future<void> remove(String key) async {
    await _storage.delete(key: key);
  }

  @override
  Future<void> clear() async {
    await _storage.deleteAll();
  }

  @override
  Future<bool> containsKey(String key) async {
    return await _storage.containsKey(key: key);
  }

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await save(_accessTokenKey, accessToken);
    await save(_refreshTokenKey, refreshToken);
  }

  Future<String?> getAccessToken() async {
    return await get(_accessTokenKey);
  }

  Future<String?> getRefreshToken() async {
    return await get(_refreshTokenKey);
  }

  Future<void> deleteTokens() async {
    await remove(_accessTokenKey);
    await remove(_refreshTokenKey);
  }
}
