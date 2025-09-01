import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class IconContainerWidget extends StatelessWidget {
  const IconContainerWidget({
    super.key,
    required this.icon,
    required this.onTap,
    this.iconSize,
    this.isAddingRightPadding = false,
    this.padding,
  });
  final IconData icon;
  final VoidCallback onTap;
  final double? iconSize;
  final bool isAddingRightPadding;
  final EdgeInsets? padding;
  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          color:
              isDark
                  ? ConstantColors.thirdly.withValues(alpha: 0.17)
                  : ConstantColors.fourthDark.withValues(alpha: 0.37),
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding:
              padding ?? EdgeInsets.only(right: isAddingRightPadding ? 2 : 0),
          child: Icon(
            icon,
            size: iconSize ?? 20,
            color: ConstantColors.textWhite,
          ),
        ),
      ),
    );
  }
}
