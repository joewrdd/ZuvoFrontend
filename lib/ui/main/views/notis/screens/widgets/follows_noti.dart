import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/ui/main/views/notis/controllers/inbox_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class FollowsNotiWidget extends StatelessWidget {
  const FollowsNotiWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = InboxController.instance;
    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                CustomCircularImage(
                  image: ConstantImages.testUser1,
                  width: 40,
                  height: 40,
                  backgroundColor: Colors.transparent,
                  padding: 0,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'kenkaneki',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'SFProDisplay',
                            color:
                                isDark
                                    ? ConstantColors.light
                                    : ConstantColors.dark,
                          ),
                        ),
                        TextSpan(
                          text: ' started following you.',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'SFProDisplay',
                            color:
                                isDark
                                    ? ConstantColors.light
                                    : ConstantColors.dark,
                          ),
                        ),
                        TextSpan(
                          text: ' 2d',
                          style: TextStyle(
                            color: ConstantColors.darkerGrey,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'SFProDisplay',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => controller.toggleFollowUser('joewrdd'),
            child: Container(
              width: 90,
              height: 30,
              decoration: BoxDecoration(
                color:
                    controller.isUserFollowed('joewrdd')
                        ? (isDark
                            ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                            : ConstantColors.grey.withValues(alpha: 0.95))
                        : ConstantColors.primary,
                borderRadius: BorderRadius.circular(
                  ConstantSizes.borderRadiusMd,
                ),
              ),
              child: Center(
                child: Text(
                  controller.isUserFollowed('joewrdd')
                      ? 'Following'
                      : 'Follow back',
                  style: TextStyle(
                    color:
                        controller.isUserFollowed('joewrdd')
                            ? (isDark
                                ? ConstantColors.light
                                : ConstantColors.dark)
                            : ConstantColors.textWhite,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'SFProDisplay',
                    letterSpacing: -0.25,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
