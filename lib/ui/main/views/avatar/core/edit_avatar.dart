import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/common/container/icon_container.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_edit_controller.dart';
import 'package:zuvo/ui/main/views/avatar/screens/widgets/switch_user_pref.dart';
import 'package:zuvo/ui/main/views/avatar/screens/widgets/user_avatars.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';

class EditAvatar extends StatelessWidget {
  const EditAvatar({super.key});

  String _getAssetPath(String imageUrl) {
    return 'assets/${imageUrl.replaceFirst(RegExp(r'^/+'), '')}';
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AvatarEditController(), permanent: true);
    final isDark = HelperFunctions.isDarkMode(context);

    return Obx(
      () => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: ConstantSizes.xl),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        IconContainerWidget(
                          isAddingRightPadding: true,
                          icon: LucideIcons.share2,
                          onTap: () {},
                        ),
                        const SizedBox(height: ConstantSizes.md),
                        IconContainerWidget(
                          icon: LucideIcons.dices,
                          onTap: () {},
                        ),
                        const SizedBox(height: ConstantSizes.md),
                        IconContainerWidget(
                          icon: LucideIcons.heart,
                          onTap: () {},
                        ),
                      ],
                    ),
                    _buildCurrentAvatar(controller, isDark),
                    Column(
                      children: [
                        IconContainerWidget(
                          icon: LucideIcons.clock,
                          onTap: () {},
                        ),
                        const SizedBox(height: ConstantSizes.md),
                        IconContainerWidget(
                          icon: LucideIcons.redo,
                          onTap: () {},
                        ),
                        const SizedBox(height: ConstantSizes.md),
                        IconContainerWidget(
                          icon: LucideIcons.undo,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: ConstantSizes.md),
                const SwitchUserPref(),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color:
                    isDark
                        ? ConstantColors.fourthDark.withValues(alpha: 0.5)
                        : ConstantColors.fourthLight.withValues(alpha: 0.5),
              ),
              child: const UserAvatars(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentAvatar(AvatarEditController controller, bool isDark) {
    final selectedAvatar = controller.selectedAvatar;

    if (controller.isLoading) {
      return Container(
        height: 250,
        width: 250,
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: CircleDualDotsLoader(
            dotColor: ConstantColors.primary,
            size: 60,
            color: ConstantColors.primary,
            duration: 2000,
          ),
        ),
      );
    }

    if (selectedAvatar == null) {
      return Container(
        height: 250,
        width: 250,
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey.withValues(alpha: 0.3),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.user,
              size: 80,
              color: Colors.grey.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 8),
            Text(
              'No Avatar Selected',
              style: TextStyle(
                color: isDark ? ConstantColors.white : ConstantColors.black,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      height: 250,
      width: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border:
            controller.hasChanges
                ? Border.all(color: ConstantColors.primary, width: 3)
                : null,
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              _getAssetPath(selectedAvatar.avatar.imageUrl),
              height: 250,
              width: 250,
              fit: BoxFit.cover,
              errorBuilder:
                  (context, error, stackTrace) => Image.asset(
                    ConstantImages.zuvDesignMain16,
                    height: 250,
                    width: 250,
                    fit: BoxFit.cover,
                  ),
            ),
          ),
          // Status indicator
          Positioned(
            bottom: 8,
            left: 8,
            right: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color:
                    controller.hasChanges
                        ? ConstantColors.primary.withValues(alpha: 0.9)
                        : Colors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                controller.hasChanges
                    ? 'Preview: ${selectedAvatar.avatar.name}'
                    : 'Wearing: ${selectedAvatar.avatar.name}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
