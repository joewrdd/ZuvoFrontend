import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/sizes.dart';
import '../helpers/helper.dart';
import 'package:shimmer/shimmer.dart';

class CustomShimmerEffect extends StatelessWidget {
  const CustomShimmerEffect({
    super.key,
    required this.width,
    required this.height,
    this.radius = 15,
    this.color,
  });

  final double width, height, radius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Shimmer.fromColors(
      baseColor: dark ? Colors.grey[850]! : Colors.grey[300]!,
      highlightColor: dark ? Colors.grey[700]! : Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color:
              color ??
              (dark ? ConstantColors.darkerGrey : ConstantColors.white),
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}

class CircularShimmerEffect extends StatelessWidget {
  const CircularShimmerEffect({
    super.key,
    required this.radius,
    this.color,
  });

  final double radius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Shimmer.fromColors(
      baseColor: dark ? Colors.grey[850]! : Colors.grey[300]!,
      highlightColor: dark ? Colors.grey[700]! : Colors.grey[100]!,
      child: Container(
        width: radius * 2,
        height: radius * 2,
        decoration: BoxDecoration(
          color:
              color ??
              (dark ? ConstantColors.darkerGrey : ConstantColors.white),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class AvatarDisplayContainerShimmer extends StatelessWidget {
  const AvatarDisplayContainerShimmer({
    super.key,
    required this.title,
    this.itemCount = 3,
  });
  
  final String title;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomShimmerEffect(
              width: 80,
              height: 20,
              radius: 4,
            ),
            CustomShimmerEffect(
              width: 50,
              height: 14,
              radius: 4,
            ),
          ],
        ),
        SizedBox(height: ConstantSizes.sm),
        SizedBox(
          height: 300,
          width: double.infinity,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: itemCount,
            separatorBuilder: (context, index) => SizedBox(width: ConstantSizes.sm),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 140,
                  height: 200,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[850] : Colors.grey[200],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8),
                      if (index % 2 == 1) ...[
                        Container(
                          margin: const EdgeInsets.only(top: 8, left: 10),
                          child: CustomShimmerEffect(
                            width: 60,
                            height: 17,
                            radius: 10,
                          ),
                        ),
                      ] else ...[
                        SizedBox(height: 25),
                      ],
                      Expanded(
                        child: Center(
                          child: CustomShimmerEffect(
                            width: 120,
                            height: 120,
                            radius: 60,
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                    ],
                  ),
                ),
                SizedBox(height: ConstantSizes.sm / 2),
                CustomShimmerEffect(
                  width: 100,
                  height: 12,
                  radius: 4,
                ),
                SizedBox(height: 4),
                CustomShimmerEffect(
                  width: 80,
                  height: 10,
                  radius: 4,
                ),
                SizedBox(height: ConstantSizes.sm / 1.3),
                CustomShimmerEffect(
                  width: 50,
                  height: 24,
                  radius: 12,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
