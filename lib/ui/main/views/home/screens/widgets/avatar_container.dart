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
        width: 50,
        height: 50,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color:
              isDark
                  ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                  : ConstantColors.darkGrey.withValues(alpha: 0.25),
          shape: BoxShape.circle,
        ),
        child: Transform.translate(
          offset: const Offset(-1, 10),
          child: Transform.scale(
            scale: 1.55,
            child: Transform.flip(
              flipX: true,
              child:
                  isNetworkImage
                      ? Image.network(
                        ConstantImages.zuvDesignMain,
                        width: 55,
                        height: 55,
                      )
                      : HelperFunctions.buildCurrentAvatarImage(
                        width: 55,
                        height: 55,
                        errorWidget: Image.asset(
                          ConstantImages.zuvDesignMain21,
                          width: 55,
                          height: 55,
                        ),
                      ),
            ),
          ),
        ),
      ),
    );
  }
}
