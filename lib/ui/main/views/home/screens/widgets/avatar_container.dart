import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class AvatarContainerWidget extends StatelessWidget {
  const AvatarContainerWidget({
    super.key,
    this.isNetworkImage = false,
    this.onTap,
  });

  final bool isNetworkImage;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 65,
        height: 65,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color:
              isDark
                  ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                  : ConstantColors.lightContainer.withValues(alpha: 0.3),
          shape: BoxShape.circle,
        ),
        child: Transform.translate(
          offset: const Offset(-1, 8),
          child: Transform.scale(
            scale: 1.35,
            child: Transform.flip(
              flipX: true,
              child:
                  isNetworkImage
                      ? Image.network(
                        ConstantImages.zuvDesignMain,
                        width: 65,
                        height: 65,
                      )
                      : Image.asset(
                        ConstantImages.zuvDesignMain,
                        width: 65,
                        height: 65,
                      ),
            ),
          ),
        ),
      ),
    );
  }
}
