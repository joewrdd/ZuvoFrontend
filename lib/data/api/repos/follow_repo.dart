import '../exceptions.dart';
import '../../services/interfaces/i_follow_repository.dart';
import '../../services/interfaces/i_api_client.dart';

class FollowRepository implements IFollowRepository {
  final IApiClient _apiClient;

  FollowRepository(this._apiClient);

  // POST /users/{user_id}/follow
  @override
  Future<Map<String, dynamic>> followUser(String userId) async {
    try {
      final response = await _apiClient.post('users/$userId/follow');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE /users/{user_id}/unfollow
  @override
  Future<Map<String, dynamic>> unfollowUser(String userId) async {
    try {
      final response = await _apiClient.delete('users/$userId/unfollow');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/{user_id}/followers
  @override
  Future<Map<String, dynamic>> getUserFollowers(
    String userId, {
    int skip = 0,
    int limit = 20,
  }) async {
    try {
      final response = await _apiClient.get(
        'users/$userId/followers',
        queryParameters: {'skip': skip, 'limit': limit},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/{user_id}/following
  @override
  Future<Map<String, dynamic>> getUserFollowing(
    String userId, {
    int skip = 0,
    int limit = 20,
  }) async {
    try {
      final response = await _apiClient.get(
        'users/$userId/following',
        queryParameters: {'skip': skip, 'limit': limit},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/follow-requests
  @override
  Future<Map<String, dynamic>> getFollowRequests({
    int skip = 0,
    int limit = 20,
  }) async {
    try {
      final response = await _apiClient.get(
        'users/follow-requests',
        queryParameters: {'skip': skip, 'limit': limit},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /users/follow-requests/{request_id}/accept
  @override
  Future<Map<String, dynamic>> acceptFollowRequest(String requestId) async {
    try {
      final response = await _apiClient.post(
        'users/follow-requests/$requestId/accept',
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /users/follow-requests/{request_id}/decline
  @override
  Future<Map<String, dynamic>> declineFollowRequest(String requestId) async {
    try {
      final response = await _apiClient.post(
        'users/follow-requests/$requestId/decline',
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /users/{user_id}/follow-status
  @override
  Future<Map<String, dynamic>> getFollowStatus(String userId) async {
    try {
      final response = await _apiClient.get('users/$userId/follow-status');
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
