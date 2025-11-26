import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import '../../controllers/profile_controller.dart';
import '../post_detail_view.dart';

class UserPosts extends StatelessWidget {
  const UserPosts({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = ProfileController.instance;

    return Expanded(
      child: CustomMaterialIndicator(
        onRefresh: () async {
          await controller.refreshProfile();
        },
        backgroundColor: Colors.transparent,
        indicatorBuilder: (context, indicatorController) {
          return Padding(
            padding: const EdgeInsets.all(6.0),
            child: CircleDualDotsLoader(
              dotColor: ConstantColors.primary,
              size: 120,
              color: ConstantColors.primary,
              duration: 2000,
            ),
          );
        },
        child: Obx(() {
          if (controller.isLoadingPosts.value && controller.userPosts.isEmpty) {
            return Center(
              child: CircleDualDotsLoader(
                dotColor: ConstantColors.primary,
                size: 60,
                color: ConstantColors.primary,
                duration: 2000,
              ),
            );
          }

          if (controller.userPosts.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    LucideIcons.imageOff,
                    size: 64,
                    color:
                        isDark
                            ? Colors.grey.withValues(alpha: 0.5)
                            : Colors.grey.withValues(alpha: 0.7),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No posts yet',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color:
                          isDark ? ConstantColors.light : ConstantColors.dark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'When you share posts, they\'ll appear here.',
                    style: TextStyle(
                      fontSize: 14,
                      color:
                          isDark
                              ? Colors.grey.withValues(alpha: 0.7)
                              : Colors.grey.withValues(alpha: 0.8),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification scrollInfo) {
              if (!controller.isLoadingPosts.value &&
                  controller.hasMorePosts.value &&
                  scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent) {
                controller.loadMorePosts();
              }
              return true;
            },
            child: GridView.builder(
              padding: const EdgeInsets.all(0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 1,
                mainAxisSpacing: 1,
                childAspectRatio: 0.7,
              ),
              itemCount:
                  controller.userPosts.length +
                  (controller.hasMorePosts.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == controller.userPosts.length) {
                  return Container(
                    decoration: BoxDecoration(
                      color:
                          isDark
                              ? ConstantColors.darkerGrey.withValues(
                                alpha: 0.25,
                              )
                              : ConstantColors.grey.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Center(
                      child: CircleDualDotsLoader(
                        dotColor: ConstantColors.primary,
                        size: 30,
                        color: ConstantColors.primary,
                        duration: 1500,
                      ),
                    ),
                  );
                }

                final post = controller.userPosts[index];

                return GestureDetector(
                  onTap: () {
                    Get.to(
                      () => PostDetailView(
                        post: post,
                        heroTag: 'profile_post_${post.id}',
                      ),
                      transition: Transition.rightToLeft,
                      duration: const Duration(milliseconds: 300),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color:
                          isDark
                              ? ConstantColors.darkerGrey.withValues(
                                alpha: 0.25,
                              )
                              : ConstantColors.grey.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          if (post.mediaUrls.isNotEmpty)
                            Builder(
                              builder: (context) {
                                final validUrl =
                                    HelperFunctions.getValidImageUrl(
                                      post.mediaUrls.first,
                                    );
                                if (validUrl == null) {
                                  // Show placeholder for invalid URLs
                                  return Container(
                                    color: ConstantColors.darkerGrey.withValues(
                                      alpha: 0.3,
                                    ),
                                    child: Icon(
                                      Icons.image_not_supported_outlined,
                                      color: ConstantColors.darkerGrey,
                                      size: 40,
                                    ),
                                  );
                                }
                                return Image.network(
                                  validUrl,
                                  fit: BoxFit.cover,
                                  loadingBuilder: (
                                    context,
                                    child,
                                    loadingProgress,
                                  ) {
                                    if (loadingProgress == null) return child;
                                    return Container(
                                      color:
                                          isDark
                                              ? ConstantColors.darkerGrey
                                                  .withValues(alpha: 0.25)
                                              : ConstantColors.grey.withValues(
                                                alpha: 0.75,
                                              ),
                                      child: Center(
                                        child: CircleDualDotsLoader(
                                          dotColor: ConstantColors.primary,
                                          size: 20,
                                          color: ConstantColors.primary,
                                          duration: 1000,
                                        ),
                                      ),
                                    );
                                  },
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color:
                                          isDark
                                              ? ConstantColors.darkerGrey
                                                  .withValues(alpha: 0.25)
                                              : ConstantColors.grey.withValues(
                                                alpha: 0.75,
                                              ),
                                      child: Center(
                                        child: Icon(
                                          Icons.error_outline,
                                          color:
                                              isDark
                                                  ? ConstantColors.darkerGrey
                                                  : ConstantColors.darkGrey,
                                          size: 20,
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            )
                          else
                            Container(
                              padding: const EdgeInsets.all(8),
                              color:
                                  isDark
                                      ? ConstantColors.darkerGrey.withValues(
                                        alpha: 0.4,
                                      )
                                      : ConstantColors.grey.withValues(
                                        alpha: 0.6,
                                      ),
                              child: Center(
                                child: Text(
                                  post.content,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color:
                                        isDark
                                            ? ConstantColors.light
                                            : ConstantColors.dark,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),

                          if (post.mediaUrls.length > 1)
                            Positioned(
                              top: 4,
                              right: 4,
                              child: Icon(
                                Icons.collections,
                                color: Colors.white,
                                size: 16,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withValues(alpha: 0.5),
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}
