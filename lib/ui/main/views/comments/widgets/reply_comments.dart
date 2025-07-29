import 'package:flutter/material.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/ui/main/views/comments/dummy/dummy_comments.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/rive_like_button.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class ReplyCommentWidget extends StatelessWidget {
  const ReplyCommentWidget({super.key, required this.reply});

  final ReplyModel reply;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.only(left: 40, right: 10, top: 8, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 25),
                  child: CustomCircularImage(
                    image: reply.userAvatar,
                    width: 26,
                    height: 26,
                    backgroundColor: Colors.transparent,
                    padding: 0,
                  ),
                ),
                const SizedBox(width: ConstantSizes.spaceBtwItems / 2),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              reply.username,
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'SFProDisplay',
                                color:
                                    isDark
                                        ? ConstantColors.light
                                        : ConstantColors.dark,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Text(
                                reply.timeAgo,
                                style: TextStyle(
                                  fontSize: 8,
                                  fontWeight: FontWeight.w300,
                                  fontFamily: 'SFProDisplay',
                                  height: 0.1,
                                  color:
                                      isDark
                                          ? ConstantColors.lightGrey
                                          : ConstantColors.darkGrey,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: RichText(
                            softWrap: true,
                            overflow: TextOverflow.visible,
                            text: TextSpan(
                              children: [
                                if (reply.replyingTo != null) ...[
                                  TextSpan(
                                    text: '@${reply.replyingTo} ',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: ConstantColors.primary,
                                      fontFamily: 'SFProDisplay',
                                      height: 1,
                                      letterSpacing: -0.3,
                                    ),
                                  ),
                                ],
                                TextSpan(
                                  text:
                                      reply.message.startsWith(
                                            '@${reply.replyingTo}',
                                          )
                                          ? reply.message.substring(
                                            '@${reply.replyingTo} '.length,
                                          )
                                          : reply.message,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color:
                                        isDark
                                            ? Colors.white
                                            : ConstantColors.dark,
                                    fontFamily: 'SFProDisplay',
                                    height: 1.2,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Reply',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'SFProDisplay',
                            color:
                                isDark
                                    ? ConstantColors.darkGrey
                                    : ConstantColors.darkGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              RiveLikeButton(
                size: 16,
                onLikeChanged: () {},
                initialLiked: reply.isLiked,
                unlikedColor:
                    isDark ? ConstantColors.darkGrey : ConstantColors.lightGrey,
              ),
              const SizedBox(height: ConstantSizes.spaceBtwItems / 2),
              Text(
                reply.likes.toString(),
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w500,
                  color:
                      isDark
                          ? ConstantColors.darkGrey
                          : ConstantColors.lightGrey,
                  fontFamily: 'SFProDisplay',
                  height: 0.1,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
