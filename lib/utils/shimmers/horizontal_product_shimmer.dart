import 'package:flutter/material.dart';
import '../constants/sizes.dart';
import '../shimmers/shimmer.dart';

class HorizontalContainerShimmer extends StatelessWidget {
  const HorizontalContainerShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: ConstantSizes.spaceBtwSections),
      height: 120,
      child: ListView.separated(
        itemCount: itemCount,
        scrollDirection: Axis.horizontal,
        separatorBuilder:
            (context, index) =>
                const SizedBox(width: ConstantSizes.spaceBtwItems),
        itemBuilder:
            (_, __) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Thumbnail
                const CustomShimmerEffect(width: 120, height: 120),
                const SizedBox(width: ConstantSizes.spaceBtwItems),

                // Details
                SizedBox(
                  height: 120,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      CustomShimmerEffect(width: 160, height: 15),
                      CustomShimmerEffect(width: 110, height: 15),
                      CustomShimmerEffect(width: 80, height: 15),
                    ],
                  ),
                ),
              ],
            ),
      ),
    );
  }
}
