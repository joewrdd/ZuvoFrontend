import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/utils/enums/enums.dart';
import '../models/conversation_message_model.dart';
import '../models/bot_model.dart';

class ChatController extends GetxController {
  static ChatController get instance => Get.find();

  final RxList<ConversationMessageModel> messages =
      <ConversationMessageModel>[].obs;
  final RxBool isLoading = false.obs;
  final Rx<BotModel?> currentBot = Rx<BotModel?>(null);
  final TextEditingController messageController = TextEditingController();
  
  final RxBool isBuddyMode = true.obs;

  @override
  void onInit() {
    super.onInit();
    currentBot.value = BotModel.empty();
  }

  void sendMessage(String content) {
    if (content.trim().isEmpty) return;

    final userMessage = ConversationMessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      conversationId: 'current_conversation',
      role: MessageRole.user,
      content: content.trim(),
      status: MessageStatus.sent,
      edited: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    messages.add(userMessage);
    messageController.clear();

    _sendBotResponse();
  }

  void toggleMode() {
    isBuddyMode.value = !isBuddyMode.value;
  }

  String get currentModeName => isBuddyMode.value ? 'Buddy' : 'Explorer';
  
  String get currentModeDescription => 
      isBuddyMode.value ? 'Personal AI Buddy' : 'AI Explorer';

  void _sendBotResponse() {
    isLoading.value = true;

    Future.delayed(const Duration(seconds: 2), () {
      final responseContent = isBuddyMode.value
          ? 'Hey there! I\'m your personal AI buddy. How can I help you today?'
          : 'I\'m in Explorer mode! Let\'s discover and explore new topics together.';
          
      final botMessage = ConversationMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        conversationId: 'current_conversation',
        role: MessageRole.assistant,
        content: responseContent,
        status: MessageStatus.sent,
        edited: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      messages.add(botMessage);
      isLoading.value = false;
    });
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
