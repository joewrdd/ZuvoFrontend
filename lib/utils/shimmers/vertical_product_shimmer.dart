import 'package:flutter/material.dart';
import '../constants/sizes.dart';
import '../shimmers/shimmer.dart';

class VerticalProductShimmer extends StatelessWidget {
  const VerticalProductShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: itemCount,
      separatorBuilder:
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
      itemBuilder: (BuildContext context, int index) {
        return const SizedBox();
      },
    );
  }
}
