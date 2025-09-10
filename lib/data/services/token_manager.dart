import '../api/models/auth_tokens.dart';
import 'interfaces/i_storage_service.dart';

class TokenManager {
  final IStorageService _storage;

  TokenManager(this._storage);

  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';

  Future<String?> getAccessToken() async {
    return await _storage.get(_accessTokenKey);
  }

  Future<String?> getRefreshToken() async {
    return await _storage.get(_refreshTokenKey);
  }

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.save(_accessTokenKey, accessToken);
    await _storage.save(_refreshTokenKey, refreshToken);
  }

  Future<void> deleteTokens() async {
    await _storage.remove(_accessTokenKey);
    await _storage.remove(_refreshTokenKey);
  }

  Future<bool> hasTokens() async {
    final accessToken = await getAccessToken();
    final refreshToken = await getRefreshToken();
    return accessToken != null && refreshToken != null;
  }

  Future<AuthTokens?> getTokens() async {
    final accessToken = await getAccessToken();
    final refreshToken = await getRefreshToken();

    if (accessToken != null && refreshToken != null) {
      return AuthTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
        tokenType: 'Bearer',
      );
    }

    return null;
  }
}
