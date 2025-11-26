import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:zuvo/ui/main/views/home/controllers/home_feed_controller.dart';
import 'package:zuvo/ui/main/views/home/controllers/home_post_controller.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/shimmers/shimmer.dart';

class PostImageCarousel extends StatelessWidget {
  final PostModel post;

  const PostImageCarousel({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final feedController = Get.find<HomeFeedController>();
    final isDark = HelperFunctions.isDarkMode(context);

    if (!post.hasMedia) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? ConstantColors.dark : ConstantColors.light,
      ),
      child: ClipRRect(
        child: Stack(
          children: [
            CarouselSlider.builder(
              carouselController: feedController.getCarouselController(post.id),
              itemCount: post.mediaUrls.length,
              itemBuilder: (context, index, realIndex) {
                return SizedBox(
                  width: double.infinity,
                  child: Builder(
                    builder: (context) {
                      final validUrl = HelperFunctions.getValidImageUrl(
                        post.mediaUrls[index],
                      );
                      if (validUrl == null) {
                        return Container(
                          color: ConstantColors.darkGrey,
                          child: const Icon(
                            Icons.image_not_supported_outlined,
                            color: ConstantColors.darkerGrey,
                            size: 50,
                          ),
                        );
                      }
                      return Image.network(
                        validUrl,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color:
                                isDark
                                    ? ConstantColors.darkGrey
                                    : ConstantColors.lightGrey,
                            child: const Icon(Icons.broken_image, size: 50),
                          );
                        },
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return CustomShimmerEffect(
                            width: double.infinity,
                            height: double.infinity,
                            radius: 0,
                          );
                        },
                      );
                    },
                  ),
                );
              },
              options: CarouselOptions(
                height: 400,
                viewportFraction: 1.0,
                enableInfiniteScroll: false,
                autoPlay: false,
                onPageChanged: (index, reason) {
                  feedController.updateCarouselIndex(post.id, index);
                },
              ),
            ),

            if (post.mediaUrls.length > 1)
              Positioned(
                top: 12,
                right: 12,
                child: Obx(() => _buildPageIndicator(feedController)),
              ),

            if (post.mediaUrls.length > 1) ...[
              _buildNavigationButton(
                feedController: feedController,
                isNext: false,
                onTap: () => feedController.previousImage(post.id),
              ),
              _buildNavigationButton(
                feedController: feedController,
                isNext: true,
                onTap: () => feedController.nextImage(post.id),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicator(HomeFeedController feedController) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '${feedController.getCurrentImageIndex(post.id) + 1}/${post.mediaUrls.length}',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildNavigationButton({
    required HomeFeedController feedController,
    required bool isNext,
    required VoidCallback onTap,
  }) {
    return Positioned(
      left: isNext ? null : 8,
      right: isNext ? 8 : null,
      top: 0,
      bottom: 0,
      child: Center(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isNext ? Icons.chevron_right : Icons.chevron_left,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}

class PostImageCarouselWithDots extends StatelessWidget {
  const PostImageCarouselWithDots({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomePostController());

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            CarouselSlider.builder(
              carouselController: controller.carouselController,
              itemCount: controller.postImages.length,
              itemBuilder: (context, index, realIndex) {
                return SizedBox(
                  width: double.infinity,
                  child: Image.asset(
                    controller.postImages[index],
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                      if (wasSynchronouslyLoaded) return child;
                      return frame != null 
                          ? child 
                          : CustomShimmerEffect(
                              width: double.infinity,
                              height: double.infinity,
                              radius: 0,
                            );
                    },
                  ),
                );
              },
              options: CarouselOptions(
                height: 400,
                viewportFraction: 1.0,
                enableInfiniteScroll: false,
                autoPlay: false,
                onPageChanged: (index, reason) {
                  controller.updateCarouselIndex(index);
                },
              ),
            ),

            if (controller.postImages.length > 1)
              Positioned(
                top: 12,
                left: 12,
                right: 12,
                child: Obx(() => _buildDotIndicators(controller)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDotIndicators(HomePostController controller) {
    return Row(
      children: List.generate(
        controller.postImages.length,
        (index) => Expanded(
          child: Container(
            height: 2,
            margin: EdgeInsets.only(
              right: index == controller.postImages.length - 1 ? 0 : 4,
            ),
            decoration: BoxDecoration(
              color:
                  controller.currentCarouselIndex.value == index
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ),
      ),
    );
  }
}

class MinimalPostCarousel extends StatelessWidget {
  const MinimalPostCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomePostController());

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: CarouselSlider.builder(
        carouselController: controller.carouselController,
        itemCount: controller.postImages.length,
        itemBuilder: (context, index, realIndex) {
          return SizedBox(
            width: double.infinity,
            child: Image.asset(
              controller.postImages[index],
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (wasSynchronouslyLoaded) return child;
                return frame != null 
                    ? child 
                    : CustomShimmerEffect(
                        width: double.infinity,
                        height: double.infinity,
                        radius: 0,
                      );
              },
            ),
          );
        },
        options: CarouselOptions(
          height: 400,
          viewportFraction: 1.0,
          enableInfiniteScroll: false,
          autoPlay: false,
          onPageChanged: (index, reason) {
            controller.updateCarouselIndex(index);
          },
        ),
      ),
    );
  }
}
