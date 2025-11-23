import '../exceptions.dart';
import '../../services/interfaces/i_user_repository.dart';
import '../../services/interfaces/i_api_client.dart';

class UserRepository implements IUserRepository {
  final IApiClient _apiClient;

  UserRepository(this._apiClient);

  // GET /auth/profile/{username}
  @override
  Future<Map<String, dynamic>> getUserByUsername(String username) async {
    try {
      final response = await _apiClient.get('auth/profile/$username');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/{user_id}
  @override
  Future<Map<String, dynamic>> getUserById(String userId) async {
    try {
      final response = await _apiClient.get('users/$userId');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/search
  @override
  Future<List<dynamic>> searchUsers(
    String query, {
    int skip = 0,
    int limit = 20,
  }) async {
    try {
      final response = await _apiClient.get(
        'users/search',
        queryParameters: {'query': query, 'skip': skip, 'limit': limit},
      );
      return response as List<dynamic>;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/recommended
  @override
  Future<dynamic> getRecommendedUsers({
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
  @override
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
  @override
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
  @override
  Future<Map<String, dynamic>> getUserStatsOverview() async {
    try {
      final response = await _apiClient.get('users/stats/overview');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/{user_id}/stats
  @override
  Future<Map<String, dynamic>> getUserStats(String userId) async {
    try {
      final response = await _apiClient.get('users/$userId/stats');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/me/liked-posts
  @override
  Future<List<String>> getUserLikedPosts() async {
    try {
      final response = await _apiClient.get('users/me/liked-posts');
      return List<String>.from(response['items']);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/me/bookmarked-posts
  @override
  Future<List<String>> getUserBookmarkedPosts() async {
    try {
      final response = await _apiClient.get('users/me/bookmarked-posts');
      return List<String>.from(response['items']);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/me/following
  @override
  Future<List<String>> getUserFollowing() async {
    try {
      final response = await _apiClient.get('users/my/following-list');
      return List<String>.from(response['items']);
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
