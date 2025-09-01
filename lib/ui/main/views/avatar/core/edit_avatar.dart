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

class EditAvatar extends StatelessWidget {
  const EditAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = Get.put(AvatarEditController());
    final isDark = HelperFunctions.isDarkMode(context);
    return Column(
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
                  Image.asset(
                    ConstantImages.zuvDesignMain16,
                    height: 250,
                    width: 250,
                  ),
                  Column(
                    children: [
                      IconContainerWidget(
                        icon: LucideIcons.clock,
                        onTap: () {},
                      ),
                      const SizedBox(height: ConstantSizes.md),
                      IconContainerWidget(icon: LucideIcons.redo, onTap: () {}),
                      const SizedBox(height: ConstantSizes.md),
                      IconContainerWidget(icon: LucideIcons.undo, onTap: () {}),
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
    );
  }
}
