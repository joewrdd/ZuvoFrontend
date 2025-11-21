import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import '../../controllers/profile_controller.dart';

class UserProfileButtons extends StatelessWidget {
  const UserProfileButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = ProfileController.instance;

    return Padding(
      padding: const EdgeInsets.only(
        left: ConstantSizes.sm,
        right: ConstantSizes.sm,
      ),
      child: Row(
        children: [
          // Edit Profile Button
          Expanded(
            child: GestureDetector(
              onTap: () => controller.editProfile(),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color:
                      isDark
                          ? ConstantColors.darkerGrey.withValues(alpha: 0.8)
                          : ConstantColors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color:
                        isDark
                            ? ConstantColors.grey.withValues(alpha: 0.5)
                            : ConstantColors.darkGrey.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Edit profile',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color:
                          isDark ? ConstantColors.light : ConstantColors.dark,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: ConstantSizes.spaceBtwItems / 2),

          // Share Profile Button
          Expanded(
            child: GestureDetector(
              onTap: () => controller.shareProfile(),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color:
                      isDark
                          ? ConstantColors.darkerGrey.withValues(alpha: 0.8)
                          : ConstantColors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color:
                        isDark
                            ? ConstantColors.grey.withValues(alpha: 0.5)
                            : ConstantColors.darkGrey.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Share profile',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color:
                          isDark ? ConstantColors.light : ConstantColors.dark,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
