import 'package:flutter/material.dart';
import '../constants/sizes.dart';
import '../shimmers/shimmer.dart';

class ListTitleShimmer extends StatelessWidget {
  const ListTitleShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            CustomShimmerEffect(width: 50, height: 50, radius: 50),
            SizedBox(width: ConstantSizes.spaceBtwItems),
            Column(
              children: [
                CustomShimmerEffect(width: 100, height: 15),
                SizedBox(height: ConstantSizes.spaceBtwItems / 2),
                CustomShimmerEffect(width: 80, height: 12),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
