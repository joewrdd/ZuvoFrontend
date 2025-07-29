import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/ui/main/views/comments/controllers/comment_controller.dart';
import 'package:zuvo/ui/main/views/comments/dummy/dummy_comments.dart';
import 'package:zuvo/ui/main/views/comments/widgets/reply_comments.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/rive_like_button.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class SingleCommentWidget extends StatelessWidget {
  const SingleCommentWidget({super.key, required this.comment});

  final CommentModel comment;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = CommentController.instance;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        bottom: comment.replies.isNotEmpty ? 20 : 41,
                      ),
                      child: CustomCircularImage(
                        image: comment.userAvatar,
                        width: 30,
                        height: 30,
                        backgroundColor: Colors.transparent,
                        padding: 0,
                      ),
                    ),
                    const SizedBox(width: ConstantSizes.spaceBtwItems / 2),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  comment.username,
                                  style: TextStyle(
                                    fontSize: 9.5,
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
                                    comment.timeAgo,
                                    style: TextStyle(
                                      fontSize: 8.5,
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
                              child: Text(
                                comment.message,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w400,
                                  color:
                                      isDark
                                          ? Colors.white
                                          : ConstantColors.dark,
                                  fontFamily: 'SFProDisplay',
                                  height: 1,
                                  letterSpacing: -0.5,
                                ),
                                softWrap: true,
                                overflow: TextOverflow.visible,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Reply',
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'SFProDisplay',
                                color:
                                    isDark
                                        ? ConstantColors.darkGrey
                                        : ConstantColors.darkGrey,
                              ),
                            ),
                            if (comment.replies.isNotEmpty) ...[
                              const SizedBox(
                                height: ConstantSizes.spaceBtwItems,
                              ),
                              GestureDetector(
                                onTap:
                                    () => controller.toggleReplies(comment.id),
                                child: Row(
                                  children: [
                                    Container(
                                      color:
                                          isDark
                                              ? ConstantColors.darkerGrey
                                              : ConstantColors.lightGrey,
                                      height: 0.15,
                                      width: 20,
                                    ),
                                    const SizedBox(width: 10),
                                    Obx(
                                      () => Text(
                                        controller.areRepliesShown(comment.id)
                                            ? 'Hide replies'
                                            : 'View ${comment.replies.length} more replies',
                                        style: TextStyle(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'SFProDisplay',
                                          letterSpacing: 0.1,
                                          color:
                                              isDark
                                                  ? ConstantColors.primaryGrey
                                                  : ConstantColors.lightGrey,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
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
                    size: 18,
                    onLikeChanged: () {},
                    initialLiked: comment.isLiked,
                    unlikedColor:
                        isDark
                            ? ConstantColors.darkGrey
                            : ConstantColors.lightGrey,
                  ),
                  const SizedBox(height: ConstantSizes.spaceBtwItems / 1.5),
                  Text(
                    comment.likes.toString(),
                    style: TextStyle(
                      fontSize: 10.5,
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
        ),
        Obx(() {
          if (controller.areRepliesShown(comment.id)) {
            return Column(
              children:
                  comment.replies
                      .map((reply) => ReplyCommentWidget(reply: reply))
                      .toList(),
            );
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }
}
