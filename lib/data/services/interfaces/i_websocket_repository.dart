abstract class IWebSocketRepository {
  Future<Map<String, dynamic>> getWebSocketSystemStats();

  Future<Map<String, dynamic>> broadcastSystemMessage({
    required String title,
    required String message,
    Map<String, dynamic>? extraData,
  });

  Future<Map<String, dynamic>> checkRedisHealth();

  Future<Map<String, dynamic>> getRateLimitInfo();

  Future<Map<String, dynamic>> resetUserRateLimits({
    required String targetUserId,
  });
}