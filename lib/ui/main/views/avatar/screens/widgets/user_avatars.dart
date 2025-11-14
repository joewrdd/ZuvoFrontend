import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_edit_controller.dart';
import 'package:zuvo/ui/main/views/avatar/models/avatar_model.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class UserAvatars extends StatelessWidget {
  const UserAvatars({super.key});

  String _getAssetPath(String imageUrl) {
    return 'assets/${imageUrl.replaceFirst(RegExp(r'^/+'), '')}';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = Get.find<AvatarEditController>();

    return Obx(() {
      if (controller.isLoading) {
        return _buildShimmerGrid();
      }

      final avatars =
          controller.selectedTab == AvatarTab.outfits
              ? controller.myAvatars
              : controller.favoriteAvatars;

      if (avatars.isEmpty) {
        return _buildEmptyState(isDark, controller.selectedTab);
      }

      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    controller.selectedTab == AvatarTab.outfits
                        ? 'My Outfits (${avatars.length})'
                        : 'Favorites (${avatars.length})',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color:
                          isDark ? ConstantColors.white : ConstantColors.black,
                    ),
                  ),
                  if (controller.hasChanges)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: ConstantColors.primary.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Changed',
                        style: TextStyle(
                          fontSize: 12,
                          color: ConstantColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: ConstantSizes.md),
              GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.58,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 8,
                ),
                itemCount: avatars.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder:
                    (context, index) => _buildAvatarCard(
                      context,
                      avatars[index],
                      controller,
                      isDark,
                    ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildAvatarCard(
    BuildContext context,
    UserAvatarModel userAvatar,
    AvatarEditController controller,
    bool isDark,
  ) {
    final isSelected = controller.selectedAvatar?.id == userAvatar.id;
    final isCurrentlyWearing = userAvatar.isActive;

    return GestureDetector(
      onTap: () => controller.selectAvatar(userAvatar),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 150,
            height: 200,
            decoration: BoxDecoration(
              border:
                  isSelected
                      ? Border.all(color: ConstantColors.primary, width: 2)
                      : null,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        _getAssetPath(userAvatar.avatar.containerImageUrl),
                      ),
                      fit: BoxFit.fill,
                      onError: (error, stackTrace) {},
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child:
                      userAvatar.avatar.containerImageUrl.isEmpty
                          ? Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  ConstantImages.zuvContainer12,
                                ),
                                fit: BoxFit.fill,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          )
                          : null,
                ),
                Positioned.fill(
                  child: Column(
                    children: [
                      const SizedBox(height: 35),
                      Expanded(
                        child: Center(
                          child: Image.asset(
                            _getAssetPath(userAvatar.avatar.imageUrl),
                            width: 130,
                            height: 130,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                ConstantImages.zuvDesignMain12,
                                width: 130,
                                height: 130,
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isCurrentlyWearing)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: ConstantColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        LucideIcons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                // Selection indicator
                if (isSelected && !isCurrentlyWearing)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: ConstantColors.primary.withValues(alpha: 0.2),
                        border: Border.all(
                          color: ConstantColors.primary,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        LucideIcons.circle,
                        color: ConstantColors.primary,
                        size: 16,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      userAvatar.avatar.name,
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
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),

                  if (isCurrentlyWearing)
                    Flexible(
                      child: Text(
                        'Active',
                        style: TextStyle(
                          fontSize: 8,
                          color: ConstantColors.primary,
                          fontWeight: FontWeight.bold,
                          height: 1,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark, AvatarTab tab) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              tab == AvatarTab.outfits ? LucideIcons.shirt : LucideIcons.heart,
              size: 64,
              color: Colors.grey.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              tab == AvatarTab.outfits ? 'No outfits yet' : 'No favorites yet',
              style: TextStyle(
                fontSize: 16,
                color: isDark ? ConstantColors.white : ConstantColors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              tab == AvatarTab.outfits
                  ? 'Purchase avatars from the shop to see them here'
                  : 'Add some avatars to your favorites',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerGrid() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 20,
              width: 120,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: ConstantSizes.md),
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.58,
                mainAxisSpacing: 15,
                crossAxisSpacing: 8,
              ),
              itemCount: 6,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder:
                  (context, index) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        child: Container(
                          height: 200,
                          width: 150,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Flexible(
                        child: Container(
                          height: 12,
                          width: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ],
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
