import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class StyleAvatarButton extends StatelessWidget {
  const StyleAvatarButton({super.key, required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 112,
        padding: const EdgeInsets.symmetric(
          horizontal: ConstantSizes.defaultSpace / 3.8,
          vertical: ConstantSizes.defaultSpace / 3,
        ),
        decoration: BoxDecoration(
          color:
              isDark
                  ? ConstantColors.thirdly.withValues(alpha: 0.17)
                  : ConstantColors.thirdly.withValues(alpha: 0.17),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              HugeIcons.strokeRoundedClothes,
              color:
                  isDark ? ConstantColors.textWhite : ConstantColors.darkBlack,
              size: 18,
            ),
            const SizedBox(width: ConstantSizes.spaceBtwItems / 2),
            Text(
              'Style Avatar',
              maxLines: 1,
              overflow: TextOverflow.visible,
              style: TextStyle(
                letterSpacing: -0.25,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                fontFamily: 'SFProDisplay',
                color:
                    isDark
                        ? ConstantColors.textWhite
                        : ConstantColors.darkBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
