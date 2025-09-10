abstract class INotificationsRepository {
  Future<Map<String, dynamic>> getNotifications({
    int skip = 0,
    int limit = 20,
    bool unreadOnly = false,
  });

  Future<Map<String, dynamic>> getUnreadCount();

  Future<Map<String, dynamic>> markNotificationAsRead(String notificationId);

  Future<Map<String, dynamic>> markAllNotificationsAsRead();

  Future<Map<String, dynamic>> deleteNotification(String notificationId);

  Future<Map<String, dynamic>> getNotificationStats();
}