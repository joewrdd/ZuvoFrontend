import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';

class SocialButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback? onPressed;
  final double? size;
  final Color? borderColor;
  final double? borderRadius;
  final double? width;
  final double? height;

  const SocialButton({
    super.key,
    required this.iconPath,
    this.onPressed,
    this.size,
    this.borderColor,
    this.borderRadius,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: Border.all(color: borderColor ?? ConstantColors.borderPrimary),
        borderRadius: BorderRadius.circular(borderRadius ?? 100),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Image(
          width: size ?? ConstantSizes.iconMd,
          height: size ?? ConstantSizes.iconMd,
          image: AssetImage(iconPath),
        ),
      ),
    );
  }
}
