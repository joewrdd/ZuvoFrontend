import '../api_client.dart';
import '../exceptions.dart';

class UserRepository {
  final ApiClient _apiClient = ApiClient();

  // GET /auth/profile/{username}
  Future<Map<String, dynamic>> getUserByUsername(String username) async {
    try {
      final response = await _apiClient.get('auth/profile/$username');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/{user_id}
  Future<Map<String, dynamic>> getUserById(String userId) async {
    try {
      final response = await _apiClient.get('users/$userId');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/search
  Future<Map<String, dynamic>> searchUsers(
    String query, {
    int skip = 0,
    int limit = 20,
  }) async {
    try {
      final response = await _apiClient.get(
        'users/search',
        queryParameters: {'query': query, 'skip': skip, 'limit': limit},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/recommended
  Future<Map<String, dynamic>> getRecommendedUsers({
    int skip = 0,
    int limit = 10,
  }) async {
    try {
      final response = await _apiClient.get(
        'users/recommended',
        queryParameters: {'skip': skip, 'limit': limit},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/popular
  Future<Map<String, dynamic>> getPopularUsers({
    int skip = 0,
    int limit = 10,
  }) async {
    try {
      final response = await _apiClient.get(
        'users/popular',
        queryParameters: {'skip': skip, 'limit': limit},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/by-location
  Future<Map<String, dynamic>> getUsersByLocation(
    String location, {
    int skip = 0,
    int limit = 20,
  }) async {
    try {
      final response = await _apiClient.get(
        'users/by-location',
        queryParameters: {'location': location, 'skip': skip, 'limit': limit},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/stats/overview
  Future<Map<String, dynamic>> getUserStatsOverview() async {
    try {
      final response = await _apiClient.get('users/stats/overview');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(dynamic error) {
    if (error is AppException) {
      return error;
    }
    return FetchDataException('An unexpected error occurred: $error');
  }
}
