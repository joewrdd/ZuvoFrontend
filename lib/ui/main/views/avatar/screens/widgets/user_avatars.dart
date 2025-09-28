import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_edit_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class UserAvatars extends StatelessWidget {
  const UserAvatars({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = Get.find<AvatarEditController>();
    return Obx(
      () => SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                controller.selectedTab == AvatarTab.outfits
                    ? 'My Outfits'
                    : 'Favorites',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: isDark ? ConstantColors.white : ConstantColors.black,
                ),
              ),
              const SizedBox(height: ConstantSizes.md),
              if (controller.selectedTab == AvatarTab.outfits) ...[
                GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.605,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 8,
                  ),
                  itemCount: 10,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder:
                      (context, index) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 150,
                            height: 200,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  ConstantImages.zuvContainer12,
                                ),
                                fit: BoxFit.fill,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 35),
                                Center(
                                  child: Image.asset(
                                    ConstantImages.zuvDesignMain12,
                                    width: 130,
                                    height: 130,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                          SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              'Zokyo Ghoul',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.5,
                                height: 0.9,
                                color:
                                    isDark
                                        ? ConstantColors.white
                                        : ConstantColors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                ),
              ] else ...[
                const SizedBox.shrink(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
