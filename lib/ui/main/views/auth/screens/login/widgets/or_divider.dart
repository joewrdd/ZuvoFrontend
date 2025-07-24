import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class OrDividerWidget extends StatelessWidget {
  const OrDividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.only(
        left: ConstantSizes.defaultSpace / 1.6,
        right: ConstantSizes.defaultSpace / 1.6,
      ),
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color:
                  isDark
                      ? ConstantColors.textWhite.withValues(alpha: 0.15)
                      : ConstantColors.darkBlack.withValues(alpha: 0.15),
            ),
          ),
          const SizedBox(width: ConstantSizes.spaceBtwItems),
          Text(
            'OR CONTINUE WITH',
            style: TextStyle(
              fontFamily: 'SFProDisplay',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color:
                  isDark
                      ? ConstantColors.textWhite.withValues(alpha: 0.15)
                      : ConstantColors.darkBlack.withValues(alpha: 0.15),
            ),
          ),
          const SizedBox(width: ConstantSizes.spaceBtwItems),
          Expanded(
            child: Divider(
              color:
                  isDark
                      ? ConstantColors.textWhite.withValues(alpha: 0.15)
                      : ConstantColors.darkBlack.withValues(alpha: 0.15),
            ),
          ),
        ],
      ),
    );
  }
}
