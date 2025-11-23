import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/ui/main/views/profile/controllers/profile_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class PostsAgeCount extends StatelessWidget {
  const PostsAgeCount({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = Get.put(ProfileController());

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: ConstantSizes.defaultSpace / 1.7,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(
                ConstantImages.zuvoPost,
                height: 25,
                width: 25,
                color:
                    isDark
                        ? ConstantColors.textWhite
                        : ConstantColors.darkBlack,
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(
                    () => Text(
                      controller.formattedPostsCount,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'SFProDisplay',
                        letterSpacing: -0.25,
                        color:
                            isDark
                                ? ConstantColors.textWhite
                                : ConstantColors.darkBlack,
                      ),
                    ),
                  ),
                  Text(
                    'Posts',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'SFProDisplay',
                      letterSpacing: -0.25,
                      color:
                          isDark
                              ? ConstantColors.textWhite.withValues(alpha: 0.65)
                              : ConstantColors.darkBlack.withValues(
                                alpha: 0.65,
                              ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Image.asset(
                ConstantImages.zuvoAge,
                height: 25,
                width: 25,
                color:
                    isDark
                        ? ConstantColors.textWhite
                        : ConstantColors.darkBlack,
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '1',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'SFProDisplay',
                      letterSpacing: -0.25,
                      color:
                          isDark
                              ? ConstantColors.textWhite
                              : ConstantColors.darkBlack,
                    ),
                  ),
                  Text(
                    'Zuvo Age',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'SFProDisplay',
                      letterSpacing: -0.25,
                      color:
                          isDark
                              ? ConstantColors.textWhite.withValues(alpha: 0.65)
                              : ConstantColors.darkBlack.withValues(
                                alpha: 0.65,
                              ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
