import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/enums/enums.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import '../controllers/chat_controller.dart';
import '../widgets/message_bubble.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final ChatController chatController = Get.put(ChatController());
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: Column(
        children: [
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.only(
              top: 27,
              left: 16,
              right: 16,
              bottom: 9,
            ),
            decoration: BoxDecoration(
              color: isDark ? ConstantColors.dark : ConstantColors.light,
              border: Border(
                bottom: BorderSide(
                  color:
                      isDark
                          ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                          : ConstantColors.grey.withValues(alpha: 0.3),
                  width: 0.4,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          color:
                              isDark
                                  ? ConstantColors.darkerGrey.withValues(
                                    alpha: 0.3,
                                  )
                                  : ConstantColors.darkGrey.withValues(
                                    alpha: 0.25,
                                  ),
                          shape: BoxShape.circle,
                        ),
                        child: Transform.translate(
                          offset: const Offset(-1, 9),
                          child: Transform.scale(
                            scale: 1.15,
                            child: Transform.flip(
                              flipX: true,
                              child: HelperFunctions.buildCurrentAvatarImage(
                                width: 65,
                                height: 65,
                                fit: BoxFit.cover,
                                errorWidget: Image.asset(
                                  ConstantImages.zuvDesignMain,
                                  width: 65,
                                  height: 65,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Obx(
                        () => Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 10),
                            Text(
                              'Zuv',
                              style: TextStyle(
                                fontFamily: 'SFProDisplay',
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color:
                                    isDark
                                        ? ConstantColors.white
                                        : ConstantColors.black,
                                letterSpacing: -0.5,
                              ),
                            ),
                            Text(
                              chatController.currentModeDescription,
                              style: TextStyle(
                                fontFamily: 'SFProDisplay',
                                fontSize: 12,
                                color:
                                    isDark
                                        ? ConstantColors.darkerGrey
                                        : ConstantColors.darkGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Obx(
                    () => Container(
                      decoration: BoxDecoration(
                        color:
                            isDark
                                ? ConstantColors.darkerGrey.withValues(
                                  alpha: 0.4,
                                )
                                : ConstantColors.grey.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (!chatController.isBuddyMode.value) {
                                chatController.toggleMode();
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    chatController.isBuddyMode.value
                                        ? ConstantColors.primary
                                        : Colors.transparent,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    LucideIcons.heart,
                                    size: 14,
                                    color:
                                        chatController.isBuddyMode.value
                                            ? ConstantColors.white
                                            : (isDark
                                                ? ConstantColors.darkerGrey
                                                : ConstantColors.darkGrey),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Buddy',
                                    style: TextStyle(
                                      fontFamily: 'SFProDisplay',
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color:
                                          chatController.isBuddyMode.value
                                              ? ConstantColors.white
                                              : (isDark
                                                  ? ConstantColors.darkerGrey
                                                  : ConstantColors.darkGrey),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              if (chatController.isBuddyMode.value) {
                                chatController.toggleMode();
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    !chatController.isBuddyMode.value
                                        ? ConstantColors.primary
                                        : Colors.transparent,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    LucideIcons.compass,
                                    size: 14,
                                    color:
                                        !chatController.isBuddyMode.value
                                            ? ConstantColors.white
                                            : (isDark
                                                ? ConstantColors.darkerGrey
                                                : ConstantColors.darkGrey),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Explorer',
                                    style: TextStyle(
                                      fontFamily: 'SFProDisplay',
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color:
                                          !chatController.isBuddyMode.value
                                              ? ConstantColors.white
                                              : (isDark
                                                  ? ConstantColors.darkerGrey
                                                  : ConstantColors.darkGrey),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Obx(() {
              if (chatController.messages.isEmpty) {
                return Center(
                  child: Text(
                    'Start a conversation with your AI assistant',
                    style: TextStyle(
                      fontFamily: 'SFProDisplay',
                      fontSize: 16,
                      color:
                          isDark
                              ? ConstantColors.darkerGrey
                              : ConstantColors.darkGrey,
                    ),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 16),
                itemCount:
                    chatController.messages.length +
                    (chatController.isSendingMessage.value ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == chatController.messages.length &&
                      chatController.isSendingMessage.value) {
                    return Container(
                      margin: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 16,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: ConstantColors.primary,
                            radius: 20,
                            child: const Icon(
                              Icons.smart_toy,
                              color: ConstantColors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color:
                                  isDark
                                      ? ConstantColors.darkerGrey.withValues(
                                        alpha: 0.5,
                                      )
                                      : ConstantColors.grey.withValues(
                                        alpha: 0.3,
                                      ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color:
                                    isDark
                                        ? ConstantColors.darkerGrey.withValues(
                                          alpha: 0.3,
                                        )
                                        : ConstantColors.grey.withValues(
                                          alpha: 0.5,
                                        ),
                                width: 1,
                              ),
                            ),
                            child: const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircleDualDotsLoader(
                                dotColor: ConstantColors.primary,
                                size: 12,
                                color: ConstantColors.primary,
                                duration: 2000,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  final message = chatController.messages[index];
                  final isBot = message.role == MessageRole.assistant;

                  return MessageBubble(
                    message: message,
                    isBot: isBot,
                    isDark: isDark,
                  );
                },
              );
            }),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? ConstantColors.dark : ConstantColors.light,
              border: Border(
                top: BorderSide(
                  color:
                      isDark
                          ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                          : ConstantColors.grey.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color:
                            isDark
                                ? ConstantColors.darkerGrey.withValues(
                                  alpha: 0.3,
                                )
                                : ConstantColors.grey.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color:
                              isDark
                                  ? ConstantColors.darkerGrey.withValues(
                                    alpha: 0.5,
                                  )
                                  : ConstantColors.grey.withValues(alpha: 0.4),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: chatController.messageController,
                        cursorColor:
                            isDark
                                ? ConstantColors.white
                                : ConstantColors.black,
                        cursorHeight: 16,
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          hintStyle: TextStyle(
                            fontFamily: 'SFProDisplay',
                            color:
                                isDark
                                    ? ConstantColors.darkerGrey
                                    : ConstantColors.darkGrey,
                            fontSize: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        style: TextStyle(
                          fontFamily: 'SFProDisplay',
                          color:
                              isDark
                                  ? ConstantColors.white
                                  : ConstantColors.black,
                          fontSize: 14,
                        ),
                        maxLines: null,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (value) {
                          chatController.sendMessage(value);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Obx(
                    () => Container(
                      decoration: BoxDecoration(
                        color:
                            chatController.canSendMessage
                                ? ConstantColors.primary
                                : (isDark
                                    ? ConstantColors.darkerGrey.withValues(
                                      alpha: 0.5,
                                    )
                                    : ConstantColors.grey.withValues(
                                      alpha: 0.5,
                                    )),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: IconButton(
                        onPressed:
                            chatController.canSendMessage
                                ? () {
                                  final messageText =
                                      chatController.messageController.text
                                          .trim();
                                  if (messageText.isNotEmpty) {
                                    chatController.sendMessage(messageText);
                                  }
                                }
                                : null,
                        icon: const Icon(
                          Icons.send,
                          color: ConstantColors.white,
                          size: 20,
                        ),
                        padding: const EdgeInsets.all(8),
                        constraints: const BoxConstraints(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
