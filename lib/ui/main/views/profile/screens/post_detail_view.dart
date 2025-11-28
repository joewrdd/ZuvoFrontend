import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/post_header.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/liked_by.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/post_caption.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/user_interactions.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/post_image_carsoul.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/ui/main/views/profile/screens/widgets/user_post_options_sheet.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class PostDetailView extends StatelessWidget {
  final PostModel post;
  final String heroTag;

  const PostDetailView({super.key, required this.post, this.heroTag = ''});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);

    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  color:
                      isDark
                          ? ConstantColors.thirdly.withValues(alpha: 0.17)
                          : ConstantColors.fourthDark.withValues(alpha: 0.37),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.moveLeft,
                  size: 15,
                  color: ConstantColors.textWhite,
                ),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: ConstantSizes.spaceBtwItemsSmall * 4),
            // Post Header
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: ConstantSizes.spaceBtwItemsSmall,
              ),
              child: PostHeaderWidget(
                post: post,
                onTap: () {
                  showModalBottomSheet(
                    backgroundColor:
                        isDark
                            ? const Color.fromARGB(255, 25, 26, 28)
                            : ConstantColors.light,
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    context: context,
                    builder: (context) => UserPostOptionsSheet(post: post),
                  );
                },
              ),
            ),
            const SizedBox(height: ConstantSizes.spaceBtwItemsSmall),

            // Post Image/Media
            if (post.hasMedia) ...[
              Hero(
                tag: heroTag.isNotEmpty ? heroTag : 'post_${post.id}',
                child: PostImageCarousel(post: post),
              ),
              const SizedBox(height: ConstantSizes.spaceBtwItemsSmall),
            ],

            // Post Interactions and Content
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: ConstantSizes.spaceBtwItemsSmall,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // User Interactions (Like, Comment, Share, Bookmark)
                  UserInteractionsWidget(post: post),
                  const SizedBox(height: ConstantSizes.spaceBtwItems / 2),

                  // Liked By Section
                  if (post.likeCount != null && post.likeCount! > 0)
                    LikedByWidget(post: post),

                  // Post Caption
                  if (post.content.isNotEmpty) ...[
                    const SizedBox(height: ConstantSizes.spaceBtwItems / 3),
                    PostCaptionWidget(post: post),
                  ],

                  // Post Timestamp
                  const SizedBox(height: ConstantSizes.spaceBtwItems / 2),
                  Text(
                    HelperFunctions.getTimeAgo(post.createdAt),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'SFProDisplay',
                      letterSpacing: -0.4,
                      color:
                          isDark
                              ? ConstantColors.darkerGrey
                              : ConstantColors.primaryGrey,
                    ),
                  ),

                  // Bottom spacing
                  const SizedBox(height: ConstantSizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
