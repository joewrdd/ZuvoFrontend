import 'package:flutter/material.dart';
import 'package:zuvo/common/shimmers/shimmer.dart';
import 'package:zuvo/common/styles/gridview_layout.dart';
import 'package:zuvo/utils/constants/sizes.dart';

class VerticalTrendShimmer extends StatelessWidget {
  const VerticalTrendShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return CustomGridViewLayout(
      itemCount: itemCount,
      itemBuilder:
          (_, __) => const SizedBox(
            width: 180,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomShimmerEffect(width: 180, height: 130),
                SizedBox(height: ConstantSizes.spaceBtwItems),
                CustomShimmerEffect(width: 160, height: 15),
                SizedBox(height: ConstantSizes.spaceBtwItems / 2),
                CustomShimmerEffect(width: 110, height: 15),
              ],
            ),
          ),
    );
  }
}
