abstract class IFollowRepository {
  Future<Map<String, dynamic>> followUser(String userId);

  Future<Map<String, dynamic>> unfollowUser(String userId);

  Future<Map<String, dynamic>> getUserFollowers(
    String userId, {
    int skip = 0,
    int limit = 20,
  });

  Future<Map<String, dynamic>> getUserFollowing(
    String userId, {
    int skip = 0,
    int limit = 20,
  });

  Future<Map<String, dynamic>> getFollowRequests({
    int skip = 0,
    int limit = 20,
  });

  Future<Map<String, dynamic>> acceptFollowRequest(String requestId);

  Future<Map<String, dynamic>> declineFollowRequest(String requestId);

  Future<Map<String, dynamic>> getFollowStatus(String userId);
}