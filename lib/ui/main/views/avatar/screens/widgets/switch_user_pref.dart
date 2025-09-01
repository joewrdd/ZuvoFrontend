import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_edit_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class SwitchUserPref extends StatelessWidget {
  const SwitchUserPref({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AvatarEditController>();
    final isDark = HelperFunctions.isDarkMode(context);
    return Obx(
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
                                    ? ConstantColors.textPrimary.withValues(
                                      alpha: 0.7,
                                    )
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
                                    ? (isDark ? Colors.white : Colors.black)
                                    : Colors.grey.withValues(alpha: 0.6),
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
    );
  }
}
