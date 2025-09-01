import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/common/container/icon_container.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_edit_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class EditAvatar extends StatelessWidget {
  const EditAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AvatarEditController());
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
                    ConstantImages.zuvDesignMain21,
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
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:
                      controller.tabs.asMap().entries.map((entry) {
                        final index = entry.key;
                        final item = entry.value;
                        final isActive = controller.isTabActive(index);
                        final isHovered = controller.isTabHovered(index);

                        return GestureDetector(
                          onTap: () => controller.selectTab(index),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: ConstantSizes.md,
                              vertical: ConstantSizes.sm,
                            ),
                            margin: const EdgeInsets.symmetric(
                              horizontal: ConstantSizes.xs,
                            ),
                            child: IntrinsicWidth(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 200),
                                    style: TextStyle(
                                      color:
                                          isHovered && !isActive
                                              ? ConstantColors.textPrimary
                                                  .withValues(alpha: 0.7)
                                              : ConstantColors.textPrimary,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                    ),
                                    child: Text(
                                      item.label,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12.5,
                                        color:
                                            isActive
                                                ? (isDark
                                                    ? ConstantColors.textWhite
                                                    : ConstantColors.darkBlack)
                                                : const Color.fromARGB(
                                                  255,
                                                  124,
                                                  143,
                                                  162,
                                                ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    height: isActive || isHovered ? 2 : 0,
                                    decoration: BoxDecoration(
                                      color:
                                          isActive
                                              ? (isDark
                                                  ? Colors.white
                                                  : Colors.black)
                                              : Colors.grey.withValues(
                                                alpha: 0.6,
                                              ),
                                      borderRadius: BorderRadius.circular(1),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                ),
              ),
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
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Outfits',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
