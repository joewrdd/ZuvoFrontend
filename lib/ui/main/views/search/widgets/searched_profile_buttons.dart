import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import '../controllers/searched_profile_controller.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';

class SearchedProfileButtons extends StatelessWidget {
  const SearchedProfileButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = SearchedProfileController.instance;

    return Padding(
      padding: const EdgeInsets.only(
        left: ConstantSizes.sm,
        right: ConstantSizes.sm,
      ),
      child: Row(
        children: [
          // Follow/Unfollow Button
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () => controller.toggleFollow(),
              child: Obx(() {
                final followStatus = controller.followStatus.value;
                final isFollowing = controller.isFollowing.value;
                final isLoading = controller.isFollowLoading.value;

                final bool showAsActive =
                    isFollowing || followStatus == 'pending';
                final Color buttonColor =
                    showAsActive
                        ? (isDark
                            ? ConstantColors.darkerGrey.withValues(alpha: 0.8)
                            : ConstantColors.grey.withValues(alpha: 0.3))
                        : ConstantColors.primary;

                final Color textColor =
                    showAsActive
                        ? (isDark ? ConstantColors.light : ConstantColors.dark)
                        : ConstantColors.textWhite;

                final Color borderColor =
                    !showAsActive
                        ? (isDark
                            ? ConstantColors.grey.withValues(alpha: 0.5)
                            : ConstantColors.darkGrey.withValues(alpha: 0.3))
                        : ConstantColors.primary;

                return Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: buttonColor,
                    borderRadius: BorderRadius.circular(10),
                    border:
                        showAsActive
                            ? Border.all(color: borderColor, width: 1)
                            : null,
                  ),
                  child: Center(
                    child:
                        isLoading
                            ? SizedBox(
                              width: 16,
                              height: 16,
                              child: CircleDualDotsLoader(
                                dotColor: ConstantColors.primary,
                                size: 12,
                                color: ConstantColors.primary,
                                duration: 2000,
                              ),
                            )
                            : Text(
                              _getFollowButtonText(followStatus, isFollowing),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: textColor,
                              ),
                            ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(width: ConstantSizes.spaceBtwItems / 2),

          // Share Profile Button
          Expanded(
            child: GestureDetector(
              onTap: () => controller.shareProfile(),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color:
                      isDark
                          ? ConstantColors.darkerGrey.withValues(alpha: 0.8)
                          : ConstantColors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color:
                        isDark
                            ? ConstantColors.grey.withValues(alpha: 0.5)
                            : ConstantColors.darkGrey.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Share',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color:
                          isDark ? ConstantColors.light : ConstantColors.dark,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getFollowButtonText(String followStatus, bool isFollowing) {
    switch (followStatus) {
      case 'following':
        return 'Following';
      case 'pending':
        return 'Requested';
      case 'not_following':
      default:
        return 'Follow';
    }
  }
}
