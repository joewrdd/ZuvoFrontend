import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/data/services/interfaces/i_bot_repository.dart';
import 'package:zuvo/utils/enums/enums.dart';
import 'package:zuvo/utils/logging/logger.dart';
import 'package:zuvo/utils/local_storage/storage.dart';
import '../models/conversation_message_model.dart';
import '../models/bot_model.dart';
import '../models/conversation_model.dart';

class ChatController extends GetxController {
  static ChatController get instance => Get.find();

  final IBotRepository _botRepository = Get.find<IBotRepository>();
  final _localStorage = LocalStorage.instance();

  //----- Core State Management -----
  final RxList<ConversationMessageModel> messages =
      <ConversationMessageModel>[].obs;
  final RxList<ConversationModel> conversations = <ConversationModel>[].obs;
  final Rx<BotModel?> currentBot = Rx<BotModel?>(null);
  final Rx<ConversationModel?> currentConversation = Rx<ConversationModel?>(
    null,
  );
  final TextEditingController messageController = TextEditingController();

  //----- Loading States -----
  final RxBool isLoading = false.obs;
  final RxBool isSendingMessage = false.obs;
  final RxBool isLoadingConversations = false.obs;
  final RxBool isLoadingBot = false.obs;
  final RxBool isUpdatingBot = false.obs;
  final RxBool isCreatingConversation = false.obs;

  //----- Bot Mode State -----
  final RxBool isBuddyMode = true.obs;
  final RxBool useVectorSearch = true.obs;

  //----- Error States -----
  final RxnString messageError = RxnString();
  final RxnString conversationError = RxnString();
  final RxnString botError = RxnString();
  final RxnString generalError = RxnString();

  //----- Form Keys & Validation -----
  final GlobalKey<FormState> messageFormKey = GlobalKey<FormState>();

  //----- Constants -----
  final int maxMessageLength = 4000;
  final int maxConversationHistory = 100;
  final int messageCacheLimit = 500;

  //----- Getters -----
  bool get hasActiveConversation => currentConversation.value != null;
  bool get canSendMessage =>
      !isSendingMessage.value && messageController.text.trim().isNotEmpty;
  bool get hasMessages => messages.isNotEmpty;
  bool get hasConversations => conversations.isNotEmpty;
  bool get isBotActive => currentBot.value?.isActive ?? false;

  String get currentModeName => isBuddyMode.value ? 'Buddy' : 'Explorer';
  String get currentModeDescription =>
      isBuddyMode.value ? 'Personal AI Buddy' : 'AI Explorer';
  BotMode get currentBotMode =>
      isBuddyMode.value ? BotMode.buddy : BotMode.recommendation;

  @override
  void onInit() {
    super.onInit();
    _initializeChat();
  }

  Future<void> _initializeChat() async {
    try {
      isLoading.value = true;
      _clearErrors();

      // Initialize bot and load conversations concurrently
      await Future.wait([_loadMyBot(), _loadConversations()]);

      // Load cached messages if available
      _loadCachedMessages();

      LoggerHelper.info('Chat controller initialized successfully');
    } catch (e) {
      generalError.value = 'Failed to initialize chat';
      LoggerHelper.error('Error initializing chat controller', e);
    } finally {
      isLoading.value = false;
    }
  }

  //----- Message Management -----
  Future<void> sendMessage(String content) async {
    if (!_validateMessage(content)) return;

    _clearErrors();
    isSendingMessage.value = true;

    try {
      final trimmedContent = content.trim();

      // Create user message
      final userMessage = ConversationMessageModel(
        id: _generateMessageId(),
        conversationId: currentConversation.value?.id ?? 'temp_conversation',
        role: MessageRole.user,
        content: trimmedContent,
        status: MessageStatus.sent,
        edited: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Add user message immediately
      messages.add(userMessage);
      messageController.clear();

      // Save message to cache
      _cacheMessage(userMessage);

      // Send to appropriate bot endpoint
      await _sendToBot(trimmedContent);
    } catch (e) {
      messageError.value = 'Failed to send message';
      LoggerHelper.error('Error sending message', e);
    } finally {
      isSendingMessage.value = false;
    }
  }

  Future<void> _sendToBot(String message) async {
    try {
      Map<String, dynamic> response;

      // Choose the appropriate bot endpoint based on current mode
      if (isBuddyMode.value) {
        response = await _botRepository.chatWithBuddyBot(message: message);
      } else {
        response = await _botRepository.chatWithEnhancedBot(
          message: message,
          useVectorSearch: useVectorSearch.value,
        );
      }

      // Process bot response
      _processBotResponse(response);
    } catch (e) {
      messageError.value = 'Bot is currently unavailable';
      LoggerHelper.error('Error getting bot response', e);

      // Add fallback message
      _addFallbackBotMessage();
    }
  }

  void _processBotResponse(Map<String, dynamic> response) {
    try {
      final botMessage = ConversationMessageModel(
        id: _generateMessageId(),
        conversationId: currentConversation.value?.id ?? 'temp_conversation',
        role: MessageRole.assistant,
        content:
            response['message'] ??
            response['response'] ??
            'I apologize, I couldn\'t process your message.',
        status: MessageStatus.sent,
        edited: false,
        modelUsed: response['model_used'],
        tokensUsed: response['tokens_used'],
        responseTimeMs: response['response_time_ms'],
        messageMetadata: response['metadata'],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      messages.add(botMessage);
      _cacheMessage(botMessage);

      // Update conversation if needed
      if (response['conversation_id'] != null) {
        _updateCurrentConversation(response['conversation_id']);
      }

      LoggerHelper.info('Bot response processed successfully');
    } catch (e) {
      LoggerHelper.error('Error processing bot response', e);
      _addFallbackBotMessage();
    }
  }

  void _addFallbackBotMessage() {
    final fallbackMessage = ConversationMessageModel(
      id: _generateMessageId(),
      conversationId: currentConversation.value?.id ?? 'temp_conversation',
      role: MessageRole.assistant,
      content:
          'I\'m sorry, I\'m having trouble responding right now. Please try again.',
      status: MessageStatus.sent,
      edited: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    messages.add(fallbackMessage);
    _cacheMessage(fallbackMessage);
  }

  //----- Bot Management -----
  Future<void> _loadMyBot() async {
    try {
      isLoadingBot.value = true;
      botError.value = null;

      final response = await _botRepository.getMyBot();
      currentBot.value = BotModel.fromJson(response);

      // Update mode based on bot's current mode
      isBuddyMode.value = currentBot.value?.isBuddyMode ?? true;

      LoggerHelper.info('Bot loaded successfully: ${currentBot.value?.name}');
    } catch (e) {
      botError.value = 'Failed to load bot configuration';
      LoggerHelper.error('Error loading bot', e);

      // Set fallback bot
      currentBot.value = BotModel.empty();
    } finally {
      isLoadingBot.value = false;
    }
  }

  Future<void> toggleMode() async {
    try {
      isBuddyMode.value = !isBuddyMode.value;

      // Update bot mode on server
      if (currentBot.value != null) {
        await updateBotMode(currentBotMode);
      }

      // Clear current conversation when switching modes
      _clearCurrentConversation();

      LoggerHelper.info('Bot mode toggled to: ${currentModeName}');
    } catch (e) {
      // Revert mode change if update fails
      isBuddyMode.value = !isBuddyMode.value;
      botError.value = 'Failed to update bot mode';
      LoggerHelper.error('Error toggling bot mode', e);
    }
  }

  Future<void> updateBotMode(BotMode mode) async {
    try {
      isUpdatingBot.value = true;
      botError.value = null;

      await _botRepository.updateMyBot(currentMode: mode.value);

      // Update local bot state
      if (currentBot.value != null) {
        currentBot.value = currentBot.value!.copyWith(currentMode: mode);
      }

      LoggerHelper.info('Bot mode updated to: ${mode.value}');
    } catch (e) {
      botError.value = 'Failed to update bot mode';
      LoggerHelper.error('Error updating bot mode', e);
      rethrow;
    } finally {
      isUpdatingBot.value = false;
    }
  }

  Future<void> updateBotSettings({
    String? name,
    String? personality,
    bool? isActive,
    Map<String, dynamic>? settings,
  }) async {
    try {
      isUpdatingBot.value = true;
      botError.value = null;

      await _botRepository.updateMyBot(
        name: name,
        personality: personality,
        isActive: isActive,
        settings: settings,
      );

      // Reload bot to get updated data
      await _loadMyBot();

      LoggerHelper.info('Bot settings updated successfully');
    } catch (e) {
      botError.value = 'Failed to update bot settings';
      LoggerHelper.error('Error updating bot settings', e);
    } finally {
      isUpdatingBot.value = false;
    }
  }

  //----- Conversation Management -----
  Future<void> _loadConversations() async {
    try {
      isLoadingConversations.value = true;
      conversationError.value = null;

      final response = await _botRepository.getUserConversations();

      if (response['conversations'] != null) {
        final conversationList =
            (response['conversations'] as List)
                .map((json) => ConversationModel.fromJson(json))
                .toList();

        conversations.value = conversationList;

        // Set the most recent active conversation as current
        if (conversationList.isNotEmpty) {
          final activeConversations =
              conversationList.where((c) => c.isActive).toList();

          if (activeConversations.isNotEmpty) {
            currentConversation.value = activeConversations.first;
            await _loadConversationMessages(activeConversations.first.id);
          }
        }
      }

      LoggerHelper.info('Loaded ${conversations.length} conversations');
    } catch (e) {
      conversationError.value = 'Failed to load conversations';
      LoggerHelper.error('Error loading conversations', e);
    } finally {
      isLoadingConversations.value = false;
    }
  }

  Future<void> _loadConversationMessages(String conversationId) async {
    try {
      final response = await _botRepository.getConversationMessages(
        conversationId,
      );

      if (response['messages'] != null) {
        final messageList =
            (response['messages'] as List)
                .map((json) => ConversationMessageModel.fromJson(json))
                .toList();

        messages.value = messageList;
        _cacheMessages(messageList);
      }

      LoggerHelper.info(
        'Loaded ${messages.length} messages for conversation: $conversationId',
      );
    } catch (e) {
      LoggerHelper.error('Error loading conversation messages', e);
    }
  }

  Future<void> createNewConversation() async {
    try {
      isCreatingConversation.value = true;
      conversationError.value = null;

      // Clear current conversation and messages
      _clearCurrentConversation();

      LoggerHelper.info('New conversation started');
    } catch (e) {
      conversationError.value = 'Failed to create new conversation';
      LoggerHelper.error('Error creating new conversation', e);
    } finally {
      isCreatingConversation.value = false;
    }
  }

  Future<void> deleteConversation(String conversationId) async {
    try {
      await _botRepository.deleteConversation(conversationId);

      // Remove from local list
      conversations.removeWhere((c) => c.id == conversationId);

      // If this was the current conversation, clear it
      if (currentConversation.value?.id == conversationId) {
        _clearCurrentConversation();
      }

      LoggerHelper.info('Conversation deleted: $conversationId');
    } catch (e) {
      conversationError.value = 'Failed to delete conversation';
      LoggerHelper.error('Error deleting conversation', e);
    }
  }

  Future<void> clearBuddyConversation() async {
    try {
      await _botRepository.clearBuddyConversation();
      _clearCurrentConversation();

      LoggerHelper.info('Buddy conversation cleared');
    } catch (e) {
      conversationError.value = 'Failed to clear conversation';
      LoggerHelper.error('Error clearing buddy conversation', e);
    }
  }

  void _updateCurrentConversation(String conversationId) {
    final conversation = conversations.firstWhereOrNull(
      (c) => c.id == conversationId,
    );

    if (conversation != null) {
      currentConversation.value = conversation;
    }
  }

  void _clearCurrentConversation() {
    currentConversation.value = null;
    messages.clear();
    _clearCachedMessages();
  }

  //----- Caching and Persistence -----
  void _cacheMessage(ConversationMessageModel message) {
    try {
      final cacheKey =
          'chat_messages_${currentConversation.value?.id ?? 'temp'}';
      List<Map<String, dynamic>> cachedMessages =
          _localStorage
              .readData<List<dynamic>>(cacheKey)
              ?.cast<Map<String, dynamic>>() ??
          [];

      cachedMessages.add(message.toJson());

      // Limit cache size
      if (cachedMessages.length > messageCacheLimit) {
        cachedMessages =
            cachedMessages
                .skip(cachedMessages.length - messageCacheLimit)
                .toList();
      }

      _localStorage.saveData(cacheKey, cachedMessages);
    } catch (e) {
      LoggerHelper.error('Error caching message', e);
    }
  }

  void _cacheMessages(List<ConversationMessageModel> messageList) {
    try {
      final cacheKey =
          'chat_messages_${currentConversation.value?.id ?? 'temp'}';
      final messagesJson = messageList.map((m) => m.toJson()).toList();
      _localStorage.saveData(cacheKey, messagesJson);
    } catch (e) {
      LoggerHelper.error('Error caching messages', e);
    }
  }

  void _loadCachedMessages() {
    try {
      final cacheKey =
          'chat_messages_${currentConversation.value?.id ?? 'temp'}';
      final cachedData = _localStorage.readData<List<dynamic>>(cacheKey);

      if (cachedData != null && messages.isEmpty) {
        final cachedMessages =
            cachedData
                .cast<Map<String, dynamic>>()
                .map((json) => ConversationMessageModel.fromJson(json))
                .toList();

        messages.value = cachedMessages;
        LoggerHelper.info('Loaded ${cachedMessages.length} cached messages');
      }
    } catch (e) {
      LoggerHelper.error('Error loading cached messages', e);
    }
  }

  void _clearCachedMessages() {
    try {
      final cacheKey =
          'chat_messages_${currentConversation.value?.id ?? 'temp'}';
      _localStorage.removeData(cacheKey);
    } catch (e) {
      LoggerHelper.error('Error clearing cached messages', e);
    }
  }

  //----- Validation -----
  bool _validateMessage(String content) {
    final trimmedContent = content.trim();

    if (trimmedContent.isEmpty) {
      messageError.value = 'Message cannot be empty';
      return false;
    }

    if (trimmedContent.length > maxMessageLength) {
      messageError.value =
          'Message is too long (max $maxMessageLength characters)';
      return false;
    }

    return true;
  }

  String? validateMessage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Message cannot be empty';
    }

    if (value.length > maxMessageLength) {
      return 'Message is too long (max $maxMessageLength characters)';
    }

    return null;
  }

  //----- Utility Methods -----
  String _generateMessageId() {
    return '${DateTime.now().millisecondsSinceEpoch}_${DateTime.now().microsecond}';
  }

  void _clearErrors() {
    messageError.value = null;
    conversationError.value = null;
    botError.value = null;
    generalError.value = null;
  }

  void clearAllErrors() {
    _clearErrors();
  }

  void toggleVectorSearch() {
    useVectorSearch.value = !useVectorSearch.value;
    LoggerHelper.info('Vector search toggled: ${useVectorSearch.value}');
  }

  //----- Health Check -----
  Future<void> checkBotHealth() async {
    try {
      final response = await _botRepository.getBotHealthCheck();
      LoggerHelper.info('Bot health check: ${response['status']}');
    } catch (e) {
      botError.value = 'Bot health check failed';
      LoggerHelper.error('Bot health check failed', e);
    }
  }

  //----- Analytics and Debugging -----
  Future<void> getEmbeddingStatistics() async {
    try {
      final response = await _botRepository.getEmbeddingStatistics();
      LoggerHelper.info('Embedding statistics: $response');
    } catch (e) {
      LoggerHelper.error('Error getting embedding statistics', e);
    }
  }

  //----- Cleanup -----
  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }

  //----- Reset -----
  void resetChat() {
    messages.clear();
    conversations.clear();
    currentConversation.value = null;
    currentBot.value = BotModel.empty();
    messageController.clear();
    _clearErrors();
    _clearCachedMessages();

    LoggerHelper.info('Chat reset successfully');
  }
}
