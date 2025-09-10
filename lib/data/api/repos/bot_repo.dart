import '../exceptions.dart';
import '../../services/interfaces/i_bot_repository.dart';
import '../../services/interfaces/i_api_client.dart';

class BotRepository implements IBotRepository {
  final IApiClient _apiClient;

  BotRepository(this._apiClient);

  // =====================
  // CHAT ENDPOINTS
  // =====================

  // POST /bot/chat
  @override
  Future<Map<String, dynamic>> chatWithRecommendationBot({
    required String message,
  }) async {
    try {
      final response = await _apiClient.post(
        'bot/chat',
        data: {'message': message},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /bot/buddy/chat
  @override
  Future<Map<String, dynamic>> chatWithBuddyBot({
    required String message,
  }) async {
    try {
      final response = await _apiClient.post(
        'bot/buddy/chat',
        data: {'message': message},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /bot/unified/chat
  @override
  Future<Map<String, dynamic>> chatWithUnifiedBot({
    required String botType, // "recommendation" or "buddy"
    required String message,
  }) async {
    try {
      final response = await _apiClient.post(
        'bot/unified/chat',
        data: {'bot_type': botType, 'message': message},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /bot/chat/enhanced - NEW VECTOR SEARCH ENDPOINT
  @override
  Future<Map<String, dynamic>> chatWithEnhancedBot({
    required String message,
    bool useVectorSearch = true,
  }) async {
    try {
      final response = await _apiClient.post(
        'bot/chat/enhanced',
        data: {
          'message': message,
          'use_vector_search': useVectorSearch,
        },
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /bot/health
  @override
  Future<Map<String, dynamic>> getBotHealthCheck() async {
    try {
      final response = await _apiClient.get('bot/health');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // =====================
  // BUDDY BOT SPECIFIC
  // =====================

  // POST /bot/buddy/clear
  @override
  Future<Map<String, dynamic>> clearBuddyConversation() async {
    try {
      final response = await _apiClient.post('bot/buddy/clear');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /bot/buddy/summary
  @override
  Future<Map<String, dynamic>> getBuddyConversationSummary() async {
    try {
      final response = await _apiClient.get('bot/buddy/summary');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // =====================
  // CONVERSATION MANAGEMENT
  // =====================

  // GET /bot/conversations
  @override
  Future<Map<String, dynamic>> getUserConversations() async {
    try {
      final response = await _apiClient.get('bot/conversations');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /bot/conversations/{conversation_id}/messages
  @override
  Future<Map<String, dynamic>> getConversationMessages(
    String conversationId,
  ) async {
    try {
      final response = await _apiClient.get(
        'bot/conversations/$conversationId/messages',
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE /bot/conversations/{conversation_id}
  @override
  Future<Map<String, dynamic>> deleteConversation(String conversationId) async {
    try {
      final response = await _apiClient.delete(
        'bot/conversations/$conversationId',
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // =====================
  // BOT SETTINGS
  // =====================

  // GET /bot/me
  @override
  Future<Map<String, dynamic>> getMyBot() async {
    try {
      final response = await _apiClient.get('bot/me');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // PUT /bot/me
  @override
  Future<Map<String, dynamic>> updateMyBot({
    String? name,
    String? personality,
    String? currentMode,
    bool? isActive,
    Map<String, dynamic>? settings,
  }) async {
    try {
      final Map<String, dynamic> data = {};

      if (name != null) data['name'] = name;
      if (personality != null) data['personality'] = personality;
      if (currentMode != null) data['current_mode'] = currentMode;
      if (isActive != null) data['is_active'] = isActive;
      if (settings != null) data['settings'] = settings;

      final response = await _apiClient.put('bot/me', data: data);
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // =====================
  // EMBEDDING MANAGEMENT (ADMIN/DEBUG)
  // =====================

  // GET /bot/embeddings/stats
  @override
  Future<Map<String, dynamic>> getEmbeddingStatistics() async {
    try {
      final response = await _apiClient.get('bot/embeddings/stats');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /bot/embeddings/process
  @override
  Future<Map<String, dynamic>> triggerEmbeddingProcessing({
    int? limit,
  }) async {
    try {
      final Map<String, dynamic> queryParams = {};
      if (limit != null) queryParams['limit'] = limit.toString();

      final response = await _apiClient.post(
        'bot/embeddings/process',
        queryParameters: queryParams,
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /bot/embeddings/process/{post_id}
  @override
  Future<Map<String, dynamic>> processPostEmbedding({
    required String postId,
  }) async {
    try {
      final response = await _apiClient.post(
        'bot/embeddings/process/$postId',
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
