import '../exceptions.dart';
import '../../services/interfaces/i_websocket_repository.dart';
import '../../services/interfaces/i_api_client.dart';

class WebSocketRepository implements IWebSocketRepository {
  final IApiClient _apiClient;

  WebSocketRepository(this._apiClient);

  // =====================
  // WEBSOCKET SYSTEM ENDPOINTS
  // =====================

  // GET /ws/system/stats
  @override
  Future<Map<String, dynamic>> getWebSocketSystemStats() async {
    try {
      final response = await _apiClient.get('ws/system/stats');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /ws/system/broadcast
  @override
  Future<Map<String, dynamic>> broadcastSystemMessage({
    required String title,
    required String message,
    Map<String, dynamic>? extraData,
  }) async {
    try {
      final response = await _apiClient.post(
        'ws/system/broadcast',
        data: {
          'title': title,
          'message': message,
          if (extraData != null) 'extra_data': extraData,
        },
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /ws/system/redis-health
  @override
  Future<Map<String, dynamic>> checkRedisHealth() async {
    try {
      final response = await _apiClient.get('ws/system/redis-health');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /ws/system/rate-limits
  @override
  Future<Map<String, dynamic>> getRateLimitInfo() async {
    try {
      final response = await _apiClient.get('ws/system/rate-limits');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /ws/system/reset-rate-limits
  @override
  Future<Map<String, dynamic>> resetUserRateLimits({
    required String targetUserId,
  }) async {
    try {
      final response = await _apiClient.post(
        'ws/system/reset-rate-limits',
        data: {
          'target_user_id': targetUserId,
        },
      );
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