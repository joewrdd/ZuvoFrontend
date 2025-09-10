abstract class IBotRepository {
  Future<Map<String, dynamic>> chatWithRecommendationBot({
    required String message,
  });

  Future<Map<String, dynamic>> chatWithBuddyBot({
    required String message,
  });

  Future<Map<String, dynamic>> chatWithUnifiedBot({
    required String botType,
    required String message,
  });

  Future<Map<String, dynamic>> chatWithEnhancedBot({
    required String message,
    bool useVectorSearch = true,
  });

  Future<Map<String, dynamic>> getBotHealthCheck();

  Future<Map<String, dynamic>> clearBuddyConversation();

  Future<Map<String, dynamic>> getBuddyConversationSummary();

  Future<Map<String, dynamic>> getUserConversations();

  Future<Map<String, dynamic>> getConversationMessages(String conversationId);

  Future<Map<String, dynamic>> deleteConversation(String conversationId);

  Future<Map<String, dynamic>> getMyBot();

  Future<Map<String, dynamic>> updateMyBot({
    String? name,
    String? personality,
    String? currentMode,
    bool? isActive,
    Map<String, dynamic>? settings,
  });

  Future<Map<String, dynamic>> getEmbeddingStatistics();

  Future<Map<String, dynamic>> triggerEmbeddingProcessing({
    int? limit,
  });

  Future<Map<String, dynamic>> processPostEmbedding({
    required String postId,
  });
}