import 'package:flutter/material.dart';

class RectangularImage extends StatelessWidget {
  const RectangularImage({
    super.key,
    this.image,
    this.width = 62,
    this.height = 62,
    this.borderRadius = 100,
    this.color,
    this.isImage = true,
    this.iconColor,
    this.icon,
    this.size,
    this.iconSize,
  });

  final String? image;
  final double width;
  final double height;
  final double borderRadius;
  final Color? color;
  final bool isImage;
  final IconData? icon;
  final double? size;
  final Color? iconColor;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: isImage
              ? Image.asset(
                  image ?? '',
                  width: width,
                  height: height,
                  fit: BoxFit.cover,
                )
              : Icon(icon, size: iconSize, color: iconColor),
        ),
      ),
    );
  }
}
