import '../api_client.dart';
import '../exceptions.dart';

class NotificationsRepository {
  final ApiClient _apiClient = ApiClient();

  // GET /notifications/
  Future<Map<String, dynamic>> getNotifications({
    int skip = 0,
    int limit = 20,
    bool unreadOnly = false,
  }) async {
    try {
      final response = await _apiClient.get(
        'notifications',
        queryParameters: {
          'skip': skip,
          'limit': limit,
          'unread_only': unreadOnly,
        },
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /notifications/unread-count
  Future<Map<String, dynamic>> getUnreadCount() async {
    try {
      final response = await _apiClient.get('notifications/unread-count');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // PUT /notifications/{notification_id}/read
  Future<Map<String, dynamic>> markNotificationAsRead(
    String notificationId,
  ) async {
    try {
      final response = await _apiClient.put(
        'notifications/$notificationId/read',
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // PUT /notifications/mark-all-read
  Future<Map<String, dynamic>> markAllNotificationsAsRead() async {
    try {
      final response = await _apiClient.put('notifications/mark-all-read');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE /notifications/{notification_id}
  Future<Map<String, dynamic>> deleteNotification(String notificationId) async {
    try {
      final response = await _apiClient.delete('notifications/$notificationId');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /notifications/stats
  Future<Map<String, dynamic>> getNotificationStats() async {
    try {
      final response = await _apiClient.get('notifications/stats');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /ws/system/stats
  Future<Map<String, dynamic>> getWebSocketSystemStats() async {
    try {
      final response = await _apiClient.get('ws/system/stats');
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
