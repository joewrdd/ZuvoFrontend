import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class CustomRoundedImage extends StatelessWidget {
  const CustomRoundedImage({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.applyImageRadius = true,
    this.border,
    this.backgroundColor,
    this.fit = BoxFit.contain,
    this.padding,
    this.isNetworkImage = false,
    this.onTap,
    this.borderRadius = ConstantSizes.md,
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

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: ClipRRect(
          borderRadius:
              applyImageRadius
                  ? BorderRadius.circular(borderRadius)
                  : BorderRadius.zero,
          child: isNetworkImage
              ? Builder(
                builder: (context) {
                  final validUrl = HelperFunctions.getValidImageUrl(imageUrl);
                  if (validUrl == null) {
                    return Container(
                      color: Colors.grey[600],
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.grey[400],
                        size: 30,
                      ),
                    );
                  }
                  return Image(
                    image: NetworkImage(validUrl),
                    fit: fit,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[600],
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color: Colors.grey[400],
                          size: 30,
                        ),
                      );
                    },
                  );
                },
              )
              : Image(
                image: AssetImage(imageUrl) as ImageProvider,
                fit: fit,
              ),
        ),
      ),
    );
  }
}
