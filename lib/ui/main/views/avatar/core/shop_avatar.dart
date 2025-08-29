import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_shop_controller.dart';
import 'package:zuvo/ui/main/views/avatar/models/avatar_model.dart';
import 'package:zuvo/ui/main/views/avatar/screens/widgets/avatar_display_container.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/shimmers/shimmer.dart';

class ShopAvatar extends StatelessWidget {
  const ShopAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AvatarShopController());
    final isDark = HelperFunctions.isDarkMode(context);
    return Obx(() {
      if (controller.isConnecting || controller.isLoading) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AvatarDisplayContainerShimmer(
                  title: 'All',
                  itemCount: 4,
                ),
                const SizedBox(height: ConstantSizes.sm),
                AvatarDisplayContainerShimmer(
                  title: 'Limited',
                  itemCount: 3,
                ),
                const SizedBox(height: ConstantSizes.sm),
                AvatarDisplayContainerShimmer(
                  title: 'Hot',
                  itemCount: 3,
                ),
                const SizedBox(height: ConstantSizes.sm),
                AvatarDisplayContainerShimmer(
                  title: 'Almost Gone',
                  itemCount: 2,
                ),
              ],
            ),
          ),
        );
      }
      if (controller.isEmpty && controller.hasError) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.botOff, size: 64, color: ConstantColors.white),
                const SizedBox(height: 16),
                Text(
                  'Failed to load avatars',
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark ? ConstantColors.white : ConstantColors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  controller.errorMessage,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? ConstantColors.white : ConstantColors.black,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(8),
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: isDark ? ConstantColors.white : ConstantColors.black,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.refreshCcw,
                    size: 20,
                    color: ConstantColors.primary,
                  ),
                ),
              ],
            ),
          ),
        );
      }
      if (controller.isEmpty) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Text(
              'No avatars available',
              style: TextStyle(
                fontSize: 16,
                color: isDark ? ConstantColors.white : ConstantColors.black,
              ),
            ),
          ),
        );
      }

      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _avatarSection(
                controller: controller,
                title: 'All',
                avatarType: null,
                context: context,
              ),

              const SizedBox(height: ConstantSizes.sm),

              _avatarSection(
                controller: controller,
                title: 'Limited',
                avatarType: 'limited',
                context: context,
              ),

              const SizedBox(height: ConstantSizes.sm),

              _avatarSection(
                controller: controller,
                title: 'Hot',
                avatarType: 'hot',
                context: context,
              ),

              const SizedBox(height: ConstantSizes.sm),

              _avatarSection(
                controller: controller,
                title: 'Almost Gone',
                avatarType: 'almost_gone',
                context: context,
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _avatarSection({
    required AvatarShopController controller,
    required String title,
    String? avatarType,
    required BuildContext context,
  }) {
    List<AvatarModel> sectionAvatars;
    final isDark = HelperFunctions.isDarkMode(context);
    if (avatarType == null) {
      sectionAvatars = controller.filteredAvatars;
    } else {
      sectionAvatars =
          controller.filteredAvatars
              .where(
                (a) => a.avatarType.toLowerCase() == avatarType.toLowerCase(),
              )
              .toList();
    }

    if (sectionAvatars.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: ConstantColors.primary),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Column(
            children: [
              Icon(LucideIcons.bot, size: 48, color: ConstantColors.primary),
              const SizedBox(height: 8),
              Text(
                'No "${title.toUpperCase()}" avatars available',
                style: TextStyle(
                  color: isDark ? ConstantColors.white : ConstantColors.black,
                  fontSize: 12.5,
                  letterSpacing: -0.5,
                  fontWeight: FontWeight.w200,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return AvatarDisplayContainerWidget(title: title, avatars: sectionAvatars);
  }
}
