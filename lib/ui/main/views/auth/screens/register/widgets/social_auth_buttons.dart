import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class SocialAuthButtonsWidget extends StatelessWidget {
  const SocialAuthButtonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 58,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color:
                    isDark
                        ? ConstantColors.textWhite.withValues(alpha: 0.55)
                        : ConstantColors.darkBlack.withValues(alpha: 0.25),
              ),
              foregroundColor:
                  isDark
                      ? ConstantColors.textWhite.withValues(alpha: 0.55)
                      : ConstantColors.darkBlack.withValues(alpha: 0.55),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ConstantSizes.borderRadiusSm,
                ),
              ),
            ),
            child: Center(child: Icon(HugeIcons.strokeRoundedGoogle)),
          ),
        ),

        const SizedBox(width: ConstantSizes.spaceBtwItems),
        SizedBox(
          width: 58,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color:
                    isDark
                        ? ConstantColors.textWhite.withValues(alpha: 0.55)
                        : ConstantColors.darkBlack.withValues(alpha: 0.25),
              ),
              foregroundColor:
                  isDark
                      ? ConstantColors.textWhite.withValues(alpha: 0.55)
                      : ConstantColors.darkBlack.withValues(alpha: 0.55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ConstantSizes.borderRadiusSm,
                ),
              ),
            ),
            child: Center(child: Icon(HugeIcons.strokeRoundedApple)),
          ),
        ),
        const SizedBox(width: ConstantSizes.spaceBtwItems),
        SizedBox(
          width: 58,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color:
                    isDark
                        ? ConstantColors.textWhite.withValues(alpha: 0.55)
                        : ConstantColors.darkBlack.withValues(alpha: 0.25),
              ),
              foregroundColor:
                  isDark
                      ? ConstantColors.textWhite.withValues(alpha: 0.55)
                      : ConstantColors.darkBlack.withValues(alpha: 0.55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ConstantSizes.borderRadiusSm,
                ),
              ),
            ),
            child: Center(child: Icon(HugeIcons.strokeRoundedFacebook02)),
          ),
        ),
      ],
    );
  }
}
