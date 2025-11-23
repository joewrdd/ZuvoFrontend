import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomRoundedImg extends StatelessWidget {
  const CustomRoundedImg({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.applyImageRadius = true,
    this.border,
    this.backgroundColor,
    this.fit = BoxFit.cover,
    this.padding,
    this.isNetworkImage = false,
    this.onTap,
    this.borderRadius = ConstantSizes.sm,
    this.child,
    this.isSvg = false,
    this.isIcon = false,
    this.icon,
    this.iconSize = 20,
    this.iconColor = Colors.white,
  });

  final double? width, height;
  final String imageUrl;
  final bool applyImageRadius;
  final BoxBorder? border;
  final Color? backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onTap;
  final double borderRadius;
  final Widget? child;
  final bool isSvg;
  final bool isIcon;
  final IconData? icon;
  final double? iconSize;
  final Color? iconColor;

  Widget _buildNetworkImage() {
    final validUrl = HelperFunctions.getValidImageUrl(imageUrl);

    if (validUrl == null) {
      // Show error placeholder for invalid URLs
      return Container(
        color: Colors.grey[850],
        child: Center(
          child: Icon(
            Icons.image_not_supported_outlined,
            color: Colors.grey[600],
            size: width != null ? width! * 0.3 : 30,
          ),
        ),
      );
    }

    return Image(
      image: NetworkImage(validUrl),
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[850],
          child: Center(
            child: Icon(
              Icons.image_not_supported_outlined,
              color: Colors.grey[600],
              size: width != null ? width! * 0.3 : 30,
            ),
          ),
        );
      },
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: Colors.grey[850]!.withValues(alpha: 0.5),
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(6.0),
              child: CircleDualDotsLoader(
                dotColor: ConstantColors.primary,
                size: 12.5,
                color: ConstantColors.primary,
                duration: 2000,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: width,
            height: height,
            padding: padding,
            decoration: BoxDecoration(
              border: border,
              color: backgroundColor ?? Colors.grey[800],
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            child: ClipRRect(
              borderRadius:
                  applyImageRadius
                      ? BorderRadius.circular(borderRadius)
                      : BorderRadius.zero,
              child:
                  isIcon
                      ? Icon(icon, size: iconSize, color: iconColor)
                      : isSvg
                      ? SvgPicture.asset(imageUrl, fit: fit ?? BoxFit.cover)
                      : isNetworkImage
                      ? _buildNetworkImage()
                      : Image(
                        image: AssetImage(imageUrl) as ImageProvider,
                        fit: fit,
                      ),
            ),
          ),
          if (child != null) child!,
        ],
      ),
    );
  }
}
