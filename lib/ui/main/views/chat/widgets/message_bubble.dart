import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import '../models/conversation_message_model.dart';
import 'rich_text_formatter.dart';

class MessageBubble extends StatelessWidget {
  final ConversationMessageModel message;
  final bool isBot;
  final bool isDark;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isBot,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment:
            isBot ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (isBot) ...[
            Container(
              width: 40,
              height: 40,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                color:
                    isDark
                        ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                        : ConstantColors.darkGrey.withValues(alpha: 0.25),
                shape: BoxShape.circle,
              ),
              child: Transform.translate(
                offset: const Offset(-1, 8),
                child: Transform.scale(
                  scale: 1.05,
                  child: Transform.flip(
                    flipX: true,
                    child: HelperFunctions.buildCurrentAvatarImage(
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      errorWidget: Image.asset(
                        ConstantImages.zuvDesignMain21,
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                color:
                    isBot
                        ? (isDark
                            ? ConstantColors.darkerGrey.withValues(alpha: 0.6)
                            : ConstantColors.grey.withValues(alpha: 0.4))
                        : ConstantColors.primary,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft:
                      isBot
                          ? const Radius.circular(4)
                          : const Radius.circular(16),
                  bottomRight:
                      isBot
                          ? const Radius.circular(16)
                          : const Radius.circular(4),
                ),
                border: Border.all(
                  color:
                      isDark
                          ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                          : ConstantColors.grey.withValues(alpha: 0.3),
                  width: 0.5,
                ),
              ),
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.7,
              ),
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isBot)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        'AI Assistant',
                        style: TextStyle(
                          fontFamily: 'SFProDisplay',
                          fontWeight: FontWeight.w600,
                          color:
                              isBot
                                  ? (isDark
                                      ? ConstantColors.white
                                      : ConstantColors.black)
                                  : ConstantColors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  RichTextFormatter(
                    text: message.content,
                    baseStyle: TextStyle(
                      fontFamily: 'SFProDisplay',
                      height: 1.4,
                      color:
                          isBot
                              ? (isDark
                                  ? ConstantColors.white
                                  : ConstantColors.black)
                              : ConstantColors.white,
                      fontSize: 14,
                    ),
                    isDark: isDark,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatTime(message.createdAt),
                    style: TextStyle(
                      fontFamily: 'SFProDisplay',
                      fontSize: 10,
                      color:
                          isBot
                              ? (isDark
                                  ? ConstantColors.darkerGrey
                                  : ConstantColors.darkGrey)
                              : ConstantColors.white.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (!isBot) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundColor:
                  isDark
                      ? ConstantColors.darkerGrey.withValues(alpha: 0.8)
                      : ConstantColors.grey.withValues(alpha: 0.6),
              radius: 20,
              child: Icon(
                Icons.person,
                color: isDark ? ConstantColors.white : ConstantColors.black,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
