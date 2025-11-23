import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class AssetsCircle extends StatelessWidget {
  const AssetsCircle({
    super.key,
    required this.image,
    this.width = 62,
    this.height = 62,
    this.borderRadius = 100,
    this.circularRadius = 31,
    this.color = Colors.transparent,
    this.isImage = true,
    this.icon,
    this.fit = BoxFit.cover,
  });

  final String image;
  final double width;
  final double height;
  final double borderRadius;
  final double circularRadius;
  final Color? color;
  final bool isImage;
  final IconData? icon;
  final BoxFit? fit;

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
          borderRadius: BorderRadius.circular(circularRadius),
          child:
              image.isNotEmpty
                  ? Builder(
                    builder: (context) {
                      final validUrl = HelperFunctions.getValidImageUrl(image);
                      if (validUrl == null) {
                        return Icon(Icons.image_not_supported_outlined, color: ConstantColors.white);
                      }
                      return Image.network(
                        validUrl,
                        width: width,
                        height: height,
                        fit: fit,
                        errorBuilder:
                            (context, error, stackTrace) =>
                                Icon(Icons.error, color: ConstantColors.white),
                      );
                    },
                  )
                  : Icon(Icons.image, color: ConstantColors.white),
        ),
      ),
    );
  }
}
