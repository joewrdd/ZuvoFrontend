import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/search/widgets/searched_profile_buttons.dart';
import 'package:zuvo/ui/main/views/search/widgets/searched_user_social_interactions.dart';
import 'package:zuvo/ui/main/views/search/widgets/searched_user_posts.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import '../controllers/searched_profile_controller.dart';

class SearchedProfileScreen extends StatelessWidget {
  const SearchedProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = Get.put(SearchedProfileController());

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
            const SizedBox(width: 20),
            Obx(
              () => Text(
                controller.user.value?.username ?? '',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.user.value == null) {
          return Center(
            child: CircleDualDotsLoader(
              dotColor: ConstantColors.primary,
              size: 60,
              color: ConstantColors.primary,
              duration: 2000,
            ),
          );
        }
        if (controller.error.value != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color:
                      isDark
                          ? Colors.grey.withValues(alpha: 0.5)
                          : Colors.grey.withValues(alpha: 0.7),
                ),
                const SizedBox(height: 16),
                Text(
                  controller.error.value!,
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark ? ConstantColors.light : ConstantColors.dark,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => controller.loadUserProfile(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ConstantColors.primary,
                    foregroundColor: ConstantColors.textWhite,
                  ),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        return Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: ConstantSizes.sm,
                vertical: 0,
              ),
              child: Column(
                children: [
                  const SearchedUserSocialInteractions(),
                  Obx(() {
                    final user = controller.user.value;
                    if (user == null) return const SizedBox.shrink();

                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.sm,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (user.firstName.isNotEmpty ||
                              user.lastName.isNotEmpty)
                            Text(
                              '${user.firstName} ${user.lastName}'.trim(),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color:
                                    isDark
                                        ? ConstantColors.light
                                        : ConstantColors.dark,
                              ),
                            ),

                          if (user.bio?.isNotEmpty == true) ...[
                            const SizedBox(height: 4),
                            Text(
                              user.bio!,
                              style: TextStyle(
                                fontSize: 14,
                                color:
                                    isDark
                                        ? ConstantColors.light
                                        : ConstantColors.dark,
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: ConstantSizes.spaceBtwItems),
                  const SearchedProfileButtons(),
                  const SizedBox(height: ConstantSizes.spaceBtwItems),
                  Obx(() {
                    if (controller.followError.value != null) {
                      return Container(
                        margin: const EdgeInsets.only(top: ConstantSizes.sm),
                        padding: const EdgeInsets.symmetric(
                          horizontal: ConstantSizes.sm,
                          vertical: ConstantSizes.xs,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.red.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          controller.followError.value!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  }),
                ],
              ),
            ),
            Container(
              height: 1,
              color:
                  isDark
                      ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                      : ConstantColors.grey.withValues(alpha: 0.3),
            ),
            const Expanded(child: SearchedUserPosts()),
          ],
        );
      }),
    );
  }
}
