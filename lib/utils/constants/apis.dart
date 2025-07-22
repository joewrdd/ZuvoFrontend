/* -- LIST OF Constants used in APIs -- */

class APIConstants {
  String tSecretAPIKey = "";

  // Base URLs
  static const String baseUrl = "http://localhost:8000/";

  // =====================
  // AUTHENTICATION ENDPOINTS
  // =====================
  static const String authSignup = "auth/signup";
  static const String authLogin = "auth/login";
  static const String authMe = "auth/me";
  static const String authLogout = "auth/logout";
  static const String authUpdateProfile = "auth/update-profile";
  static const String authDeleteAccount = "auth/delete-account";
  static String authProfile(String username) => "auth/profile/$username";

  // =====================
  // USER DISCOVERY ENDPOINTS
  // =====================
  static String getUserById(String userId) => "users/$userId";
  static const String searchUsers = "users/search";
  static const String recommendedUsers = "users/recommended";
  static const String popularUsers = "users/popular";
  static const String usersByLocation = "users/by-location";
  static const String userStatsOverview = "users/stats/overview";

  // =====================
  // FOLLOW ENDPOINTS
  // =====================
  static String followUser(String userId) => "users/$userId/follow";
  static String unfollowUser(String userId) => "users/$userId/unfollow";
  static String getUserFollowers(String userId) => "users/$userId/followers";
  static String getUserFollowing(String userId) => "users/$userId/following";
  static const String followRequests = "users/follow-requests";
  static String acceptFollowRequest(String requestId) =>
      "users/follow-requests/$requestId/accept";
  static String declineFollowRequest(String requestId) =>
      "users/follow-requests/$requestId/decline";
  static String getFollowStatus(String userId) => "users/$userId/follow-status";

  // =====================
  // POST ENDPOINTS
  // =====================
  static const String posts = "posts";
  static String getPost(String postId) => "posts/$postId";
  static String updatePost(String postId) => "posts/$postId";
  static String deletePost(String postId) => "posts/$postId";
  static String sharePost(String postId) => "posts/$postId/share";

  // Post Comments
  static String postComments(String postId) => "posts/$postId/comments";
  static String updateComment(String commentId) => "posts/comments/$commentId";
  static String deleteComment(String commentId) => "posts/comments/$commentId";

  // =====================
  // LIKE ENDPOINTS
  // =====================
  static String likePost(String postId) => "posts/$postId/like";
  static String likeComment(String commentId) =>
      "posts/comments/$commentId/like";

  // =====================
  // NOTIFICATION ENDPOINTS
  // =====================
  static const String notifications = "notifications";
  static const String notificationsUnreadCount = "notifications/unread-count";
  static String markNotificationRead(String notificationId) =>
      "notifications/$notificationId/read";
  static const String markAllNotificationsRead = "notifications/mark-all-read";
  static String deleteNotification(String notificationId) =>
      "notifications/$notificationId";
  static const String notificationStats = "notifications/stats";

  // =====================
  // BOT ENDPOINTS
  // =====================
  static const String botChat = "bot/chat";
  static const String botBuddyChat = "bot/buddy/chat";
  static const String botUnifiedChat = "bot/unified/chat";
  static const String botHealth = "bot/health";
  static const String botBuddyClear = "bot/buddy/clear";
  static const String botBuddySummary = "bot/buddy/summary";
  static const String botConversations = "bot/conversations";
  static String botConversationMessages(String conversationId) =>
      "bot/conversations/$conversationId/messages";
  static String deleteBotConversation(String conversationId) =>
      "bot/conversations/$conversationId";
  static const String botMe = "bot/me";

  // =====================
  // WEBSOCKET ENDPOINTS
  // =====================
  static const String wsNotifications = "ws/notifications";
  static const String wsSystemStats = "ws/system/stats";

  // =====================
  // FUTURE ENDPOINTS (Not yet implemented in backend)
  // =====================
  // Workshop endpoints (when implemented)
  // Lab endpoints (when implemented)
}
