import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_creation_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class MultiSwitchRowWidget extends StatelessWidget {
  const MultiSwitchRowWidget({super.key, required this.controller});

  final PostCreationController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(
            'Recents',
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              fontFamily: 'SFProDisplay',
            ),
          ),
          const SizedBox(width: 4),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Icon(
              LucideIcons.chevronDown,
              color: isDark ? Colors.white : Colors.black,
              size: 18,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => controller.toggleMultiSelectMode(),
            child: Obx(
              () => Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color:
                      controller.isMultiSelectMode
                          ? ConstantColors.primary
                          : (isDark ? Colors.white12 : Colors.black12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.library_add_check,
                  color:
                      controller.isMultiSelectMode
                          ? Colors.white
                          : (isDark ? Colors.white : Colors.black),
                  size: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
