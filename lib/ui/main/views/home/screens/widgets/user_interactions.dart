import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/comments/comments.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/rive_like_button.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/ui/main/views/post/repositories/post_interaction_repository.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class UserInteractionsWidget extends StatelessWidget {
  final PostModel post;

  const UserInteractionsWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final postRepo = PostInteractionRepository.instance;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!postRepo.isPostCached(post.id)) {
        postRepo.updatePost(post);
      }
    });

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Obx(
                  () => RiveLikeButton(
                    size: 26,
                    initialLiked: postRepo.isPostLiked(post.id),
                    onLikeChanged: () => postRepo.togglePostLike(post.id),
                  ),
                ),
                const SizedBox(width: 3),
                Obx(
                  () => Text(
                    '${postRepo.getPostLikeCount(post.id)}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color:
                          isDark
                              ? ConstantColors.fourthLight
                              : ConstantColors.fourthDark,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: ConstantSizes.spaceBtwItems / 2),
            Row(
              children: [
                GestureDetector(
                  onTap:
                      () => showModalBottomSheet(
                        backgroundColor:
                            isDark
                                ? const Color.fromARGB(255, 25, 26, 28)
                                : ConstantColors.light,
                        isScrollControlled: true,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        context: context,
                        builder: (context) => CommentsScreen(postId: post.id),
                      ),
                  child: Icon(LucideIcons.messageCircle, size: 23),
                ),
                const SizedBox(width: 3),
                Obx(
                  () => Text(
                    '${postRepo.getPostCommentCount(post.id)}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color:
                          isDark
                              ? ConstantColors.fourthLight
                              : ConstantColors.fourthDark,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: ConstantSizes.spaceBtwItems / 2),
            Row(
              children: [
                GestureDetector(
                  onTap: () => postRepo.sharePost(post.id),
                  child: Icon(LucideIcons.share2, size: 22),
                ),
                const SizedBox(width: 3),
                Text(
                  '0', // Share count - would come from API
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color:
                        isDark
                            ? ConstantColors.fourthLight
                            : ConstantColors.fourthDark,
                  ),
                ),
              ],
            ),
          ],
        ),
        GestureDetector(
          onTap: () => postRepo.togglePostBookmark(post.id),
          child: Obx(
            () => Icon(
              postRepo.isPostBookmarked(post.id)
                  ? LucideIcons.bookmark400
                  : LucideIcons.bookmark,
              size: 23,
              color:
                  postRepo.isPostBookmarked(post.id)
                      ? ConstantColors.primary
                      : (isDark
                          ? ConstantColors.fourthLight
                          : ConstantColors.fourthDark),
            ),
          ),
        ),
      ],
    );
  }
}
