import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/common/styles/mock/divider.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/ui/main/views/comments/controllers/enhanced_comment_controller.dart';
import 'package:zuvo/ui/main/views/comments/widgets/single_comment.dart';
import 'package:zuvo/ui/main/views/comments/widgets/giphy_widget.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/shimmers/shimmer.dart';

class CommentsScreen extends StatelessWidget {
  final String postId;

  const CommentsScreen({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final userController = AuthController.instance;
    final controller = Get.put(EnhancedCommentController(), tag: postId);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.currentPostId != postId) {
        controller.initializeCommentsForPost(postId);
      }
    });

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: BoxDecoration(
        color:
            isDark
                ? const Color.fromARGB(255, 25, 26, 28)
                : ConstantColors.light,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(ConstantSizes.borderRadiusLg),
          topRight: Radius.circular(ConstantSizes.borderRadiusLg),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: ConstantSizes.spaceBtwItems / 4,
              ),
              child: Text(
                'Comments',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                  height: 0.1,
                  color:
                      isDark
                          ? ConstantColors.fourthLight
                          : ConstantColors.fourthDark,
                ),
              ),
            ),
            const SizedBox(height: ConstantSizes.spaceBtwItems + 3.5),
            CustomDivider(
              color:
                  isDark
                      ? ConstantColors.fourthLight.withValues(alpha: 0.02)
                      : ConstantColors.fourthDark.withValues(alpha: 0.02),
            ),
            Expanded(
              child: Obx(
                () =>
                    controller.comments.isEmpty
                        ? _buildEmptyState(isDark)
                        : ListView.builder(
                          shrinkWrap: true,
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: controller.comments.length,
                          itemBuilder: (context, index) {
                            final comment = controller.comments[index];
                            return SingleCommentWidget(
                              comment: comment,
                              controller: controller,
                            );
                          },
                        ),
              ),
            ),
            CustomDivider(
              color:
                  isDark
                      ? ConstantColors.fourthLight.withValues(alpha: 0.02)
                      : ConstantColors.fourthDark.withValues(alpha: 0.02),
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Builder(
                    builder: (context) {
                      final validUrl = HelperFunctions.getValidImageUrl(
                        userController.currentUser?.profilePictureUrl,
                      );
                      return ClipOval(
                        child: validUrl != null
                            ? FadeInImage.assetNetwork(
                                placeholder: ConstantImages.placeholderEmptyPost,
                                image: validUrl,
                                width: 36,
                                height: 36,
                                fit: BoxFit.cover,
                                placeholderErrorBuilder: (context, error, stackTrace) {
                                  return CircularShimmerEffect(radius: 18);
                                },
                                imageErrorBuilder: (context, error, stackTrace) {
                                  return CircleAvatar(
                                    radius: 18,
                                    backgroundImage: AssetImage(
                                      ConstantImages.placeholderEmptyPost,
                                    ),
                                  );
                                },
                              )
                            : CircleAvatar(
                                radius: 18,
                                backgroundImage: AssetImage(
                                  ConstantImages.placeholderEmptyPost,
                                ),
                              ),
                      );
                    },
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(
                          color:
                              isDark
                                  ? ConstantColors.darkerGrey.withValues(
                                    alpha: 0.2,
                                  )
                                  : ConstantColors.darkGrey.withValues(
                                    alpha: 0.2,
                                  ),
                          width: 0.5,
                        ),
                      ),
                      child: TextField(
                        controller: controller.commentController,
                        focusNode: controller.commentFocusNode,
                        cursorColor: ConstantColors.primary,
                        cursorHeight: 15,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => controller.addComment(),
                        decoration: InputDecoration(
                          hintText:
                              controller.isReplying
                                  ? 'Reply to ${controller.replyingToUsername}'
                                  : 'What do you think of this?',
                          hintStyle: TextStyle(
                            color:
                                isDark
                                    ? ConstantColors.darkGrey.withValues(
                                      alpha: 0.5,
                                    )
                                    : ConstantColors.primaryGrey.withValues(
                                      alpha: 0.5,
                                    ),
                            fontSize: 14,
                            fontFamily: 'SFProDisplay',
                          ),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          fillColor: Colors.transparent,
                          filled: true,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          suffixIcon: Obx(
                            () =>
                                controller.canAddComment ||
                                        controller.canAddReply
                                    ? GestureDetector(
                                      onTap:
                                          controller.isReplying
                                              ? controller.addReply
                                              : controller.addComment,
                                      child: Container(
                                        margin: const EdgeInsets.all(8),
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          color: ConstantColors.primary,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.send,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      ),
                                    )
                                    : const SizedBox.shrink(),
                          ),
                        ),
                        style: TextStyle(
                          color:
                              isDark
                                  ? ConstantColors.light
                                  : ConstantColors.dark,
                          fontSize: 14,
                          fontFamily: 'SFProDisplay',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        showDragHandle: false,
                        builder:
                            (context) => GiphyWidget(
                              onGifSelected: (gif) {
                                //TODO: Handle GIF Selection
                                // TODO: Add Selected GIF To Controller
                              },
                            ),
                      );
                    },
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        LucideIcons.smile400,
                        size: 24,
                        color:
                            isDark
                                ? ConstantColors.darkGrey
                                : ConstantColors.primaryGrey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 64,
              color:
                  isDark
                      ? ConstantColors.darkGrey.withValues(alpha: 0.6)
                      : ConstantColors.lightGrey.withValues(alpha: 0.8),
            ),
            const SizedBox(height: 16),
            Text(
              'No comments yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color:
                    isDark ? ConstantColors.darkGrey : ConstantColors.lightGrey,
                fontFamily: 'SFProDisplay',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Be the first to comment',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color:
                    isDark
                        ? ConstantColors.darkGrey.withValues(alpha: 0.8)
                        : ConstantColors.lightGrey.withValues(alpha: 0.9),
                fontFamily: 'SFProDisplay',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
