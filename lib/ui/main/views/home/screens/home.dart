import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/micro_loaders.dart';
import 'package:zuvo/common/controllers/liquid_pull_refresh.dart';
import 'package:zuvo/ui/main/views/drawer/controllers/drawer_controller.dart';
import 'package:zuvo/ui/main/views/drawer/screens/custom_drawer.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/home_appbar.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/post_header.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/liked_by.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/post_caption.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/user_interactions.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/post_image_carsoul.dart';
import 'package:zuvo/ui/main/views/home/controllers/home_feed_controller.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final refreshController = Get.put(LiquidPullRefreshController());
    final drawerController = Get.put(CustomDrawerController());
    final feedController = Get.put(HomeFeedController());

    return AdvancedDrawer(
      backdrop: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: isDark ? ConstantColors.dark : ConstantColors.light,
        ),
      ),
      controller: drawerController.advancedDrawerController,
      animationCurve: Curves.easeInOut,
      animationDuration: const Duration(milliseconds: 300),
      animateChildDecoration: true,
      rtlOpening: true,
      disabledGestures: false,
      childDecoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      drawer: const CustomDrawer(),
      child: Scaffold(
        backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
        appBar: const HomeAppBar(),
        body: CustomMaterialIndicator(
          onRefresh: feedController.onRefresh,
          backgroundColor: Colors.transparent,
          indicatorBuilder: (context, controller) {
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
            if (feedController.isLoading && feedController.feedPosts.isEmpty) {
              return Center(
                child: CircleDualDotsLoader(
                  dotColor: ConstantColors.primary,
                  size: 60,
                  color: ConstantColors.primary,
                  duration: 2000,
                ),
              );
            }

            if (feedController.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      ConstantImages.splashScreenGif,
                      width: 100,
                      height: 100,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No posts to show',
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color:
                            isDark
                                ? ConstantColors.darkGrey
                                : ConstantColors.lightGrey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Follow some users to see their posts here',
                      style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        color:
                            isDark
                                ? ConstantColors.darkGrey
                                : ConstantColors.lightGrey,
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              controller: refreshController.scrollController,
              padding: const EdgeInsets.symmetric(
                vertical: ConstantSizes.spaceBtwItemsSmall,
              ),
              itemCount:
                  feedController.feedPosts.length +
                  (feedController.hasMorePosts ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == feedController.feedPosts.length) {
                  if (feedController.isLoadingMore) {
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Center(
                        child: CircleDualDotsLoader(
                          dotColor: ConstantColors.primary,
                          size: 40,
                          color: ConstantColors.primary,
                          duration: 2000,
                        ),
                      ),
                    );
                  } else {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      feedController.loadMorePosts();
                    });
                    return const SizedBox.shrink();
                  }
                }

                final post = feedController.feedPosts[index];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PostHeaderWidget(
                      post: post,
                      onTap: () {
                        // TODO: Implement post options menu for feed/search posts
                      },
                    ),
                    const SizedBox(height: ConstantSizes.spaceBtwItemsSmall),
                    if (post.hasMedia) ...[
                      PostImageCarousel(post: post),
                      const SizedBox(height: ConstantSizes.spaceBtwItemsSmall),
                    ],
                    Padding(
                      padding: const EdgeInsets.only(left: 4, right: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UserInteractionsWidget(post: post),
                          const SizedBox(
                            height: ConstantSizes.spaceBtwItems / 2,
                          ),
                          if (post.likeCount != null && post.likeCount! > 0)
                            LikedByWidget(post: post),
                          PostCaptionWidget(post: post),
                          Text(
                            feedController.getTimeAgo(post.createdAt),
                            style: TextStyle(
                              fontSize: 7.5,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'SFProDisplay',
                              letterSpacing: -0.4,
                              color:
                                  isDark
                                      ? ConstantColors.darkerGrey
                                      : ConstantColors.primaryGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: ConstantSizes.spaceBtwItemsSmall * 2,
                    ),
                  ],
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
