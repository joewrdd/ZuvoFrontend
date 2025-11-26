import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/common/styles/mock/divider.dart';
import 'package:zuvo/routes/routes.dart';
import 'package:zuvo/ui/main/views/drawer/widgets/style_avatar_button.dart';
import 'package:zuvo/ui/main/views/drawer/widgets/posts_age_count.dart';
import 'package:zuvo/ui/main/views/profile/controllers/profile_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 20.0, left: 20.0, right: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StyleAvatarButton(
                onTap: () {
                  Get.toNamed(CustomRoutes.styleAvatar);
                },
              ),
              const SizedBox(height: ConstantSizes.spaceBtwItems / 2),
              Center(
                child: Column(
                  children: [
                    HelperFunctions.buildCurrentAvatarImage(
                      width: 150,
                      height: 150,
                    ),
                    const SizedBox(height: 2),
                    Obx(
                      () => Text(
                        controller.user.value?.username ?? '',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'SFProDisplay',
                          letterSpacing: -0.25,
                          color:
                              isDark
                                  ? ConstantColors.textWhite.withValues(
                                    alpha: 0.8,
                                  )
                                  : ConstantColors.darkBlack.withValues(
                                    alpha: 0.8,
                                  ),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 110,
                      padding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.defaultSpace / 3.5,
                        vertical: ConstantSizes.defaultSpace / 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: ConstantColors.success),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 2),
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: ConstantColors.success,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Online Status: On',
                            style: TextStyle(
                              fontSize: 11,
                              fontFamily: 'SFProDisplay',
                              letterSpacing: -0.25,
                              color: ConstantColors.success,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: ConstantSizes.spaceBtwItems),
              const PostsAgeCount(),
              const SizedBox(height: ConstantSizes.spaceBtwItemsSmall),
              CustomDivider(
                color:
                    isDark
                        ? ConstantColors.textWhite.withValues(alpha: 0.1)
                        : ConstantColors.darkBlack.withValues(alpha: 0.1),
              ),
              Expanded(
                child: Column(
                  children: [
                    ListTile(
                      minTileHeight: 45,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.defaultSpace / 3,
                      ),
                      leading: Icon(
                        HugeIcons.strokeRoundedUser03,
                        color:
                            isDark
                                ? ConstantColors.textWhite.withValues(
                                  alpha: 0.8,
                                )
                                : ConstantColors.darkBlack.withValues(
                                  alpha: 0.8,
                                ),
                        size: 18,
                      ),
                      title: Text(
                        'Profile',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'SFProDisplay',
                          letterSpacing: -0.25,
                          color:
                              isDark
                                  ? ConstantColors.textWhite
                                  : ConstantColors.darkBlack,
                        ),
                      ),
                      onTap: () {
                        Get.toNamed(CustomRoutes.profile);
                      },
                    ),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.defaultSpace / 3,
                      ),
                      minTileHeight: 45,
                      leading: Icon(
                        HugeIcons.strokeRoundedEnergyEllipse,
                        color:
                            isDark
                                ? ConstantColors.textWhite.withValues(
                                  alpha: 0.8,
                                )
                                : ConstantColors.darkBlack.withValues(
                                  alpha: 0.8,
                                ),
                        size: 18,
                      ),
                      title: Text(
                        'Curate your profile',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'SFProDisplay',
                          letterSpacing: -0.25,
                          color:
                              isDark
                                  ? ConstantColors.textWhite
                                  : ConstantColors.darkBlack,
                        ),
                      ),
                      onTap: () {},
                    ),
                    CustomDivider(
                      color:
                          isDark
                              ? ConstantColors.textWhite.withValues(alpha: 0.1)
                              : ConstantColors.darkBlack.withValues(alpha: 0.1),
                    ),
                    // -------------------------------------------------
                    ListTile(
                      minTileHeight: 45,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.defaultSpace / 3,
                      ),
                      leading: Icon(
                        HugeIcons.strokeRoundedDiamond02,
                        color:
                            isDark
                                ? ConstantColors.textWhite.withValues(
                                  alpha: 0.8,
                                )
                                : ConstantColors.darkBlack.withValues(
                                  alpha: 0.8,
                                ),
                        size: 18,
                      ),
                      title: Text(
                        'Zuvo Premium',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'SFProDisplay',
                          letterSpacing: -0.25,
                          color:
                              isDark
                                  ? ConstantColors.textWhite
                                  : ConstantColors.darkBlack,
                        ),
                      ),
                      onTap: () {},
                    ),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.defaultSpace / 3,
                      ),
                      minTileHeight: 45,
                      leading: Icon(
                        HugeIcons.strokeRoundedChatBot,
                        color:
                            isDark
                                ? ConstantColors.textWhite.withValues(
                                  alpha: 0.8,
                                )
                                : ConstantColors.darkBlack.withValues(
                                  alpha: 0.8,
                                ),
                        size: 18,
                      ),
                      title: Text(
                        'Create a chat',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'SFProDisplay',
                          letterSpacing: -0.25,
                          color:
                              isDark
                                  ? ConstantColors.textWhite
                                  : ConstantColors.darkBlack,
                        ),
                      ),
                      onTap: () {},
                    ),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.defaultSpace / 3,
                      ),
                      minTileHeight: 45,
                      leading: Icon(
                        HugeIcons.strokeRoundedBookmark02,
                        color:
                            isDark
                                ? ConstantColors.textWhite.withValues(
                                  alpha: 0.8,
                                )
                                : ConstantColors.darkBlack.withValues(
                                  alpha: 0.8,
                                ),
                        size: 18,
                      ),
                      title: Text(
                        'Saved',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'SFProDisplay',
                          letterSpacing: -0.25,
                          color:
                              isDark
                                  ? ConstantColors.textWhite
                                  : ConstantColors.darkBlack,
                        ),
                      ),
                      onTap: () {},
                    ),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.defaultSpace / 3,
                      ),
                      minTileHeight: 45,
                      leading: Icon(
                        HugeIcons.strokeRoundedWorkHistory,
                        color:
                            isDark
                                ? ConstantColors.textWhite.withValues(
                                  alpha: 0.8,
                                )
                                : ConstantColors.darkBlack.withValues(
                                  alpha: 0.8,
                                ),
                        size: 18,
                      ),
                      title: Text(
                        'History',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'SFProDisplay',
                          letterSpacing: -0.25,
                          color:
                              isDark
                                  ? ConstantColors.textWhite
                                  : ConstantColors.darkBlack,
                        ),
                      ),
                      onTap: () {},
                    ),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.defaultSpace / 3,
                      ),
                      minTileHeight: 45,
                      leading: Icon(
                        HugeIcons.strokeRoundedLicenseDraft,
                        color:
                            isDark
                                ? ConstantColors.textWhite.withValues(
                                  alpha: 0.8,
                                )
                                : ConstantColors.darkBlack.withValues(
                                  alpha: 0.8,
                                ),
                        size: 18,
                      ),
                      title: Text(
                        'License',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'SFProDisplay',
                          letterSpacing: -0.25,
                          color:
                              isDark
                                  ? ConstantColors.textWhite
                                  : ConstantColors.darkBlack,
                        ),
                      ),
                      onTap: () {},
                    ),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.defaultSpace / 3,
                      ),
                      minTileHeight: 45,
                      leading: Icon(
                        HugeIcons.strokeRoundedSettings02,
                        color:
                            isDark
                                ? ConstantColors.textWhite.withValues(
                                  alpha: 0.8,
                                )
                                : ConstantColors.darkBlack.withValues(
                                  alpha: 0.8,
                                ),
                        size: 18,
                      ),
                      title: Text(
                        'Settings',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'SFProDisplay',
                          letterSpacing: -0.25,
                          color:
                              isDark
                                  ? ConstantColors.textWhite
                                  : ConstantColors.darkBlack,
                        ),
                      ),
                      onTap: () {
                        Get.toNamed(CustomRoutes.settings);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
