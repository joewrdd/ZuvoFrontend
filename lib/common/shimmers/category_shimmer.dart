import 'package:flutter/material.dart';
import 'package:zuvo/common/shimmers/shimmer.dart';
import 'package:zuvo/utils/constants/sizes.dart';

class CategoryShimmer extends StatelessWidget {
  const CategoryShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        separatorBuilder:
            (_, __) => const SizedBox(width: ConstantSizes.spaceBtwItems),
        itemCount: itemCount,
        itemBuilder: (_, __) {
          return const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomShimmerEffect(width: 55, height: 55, radius: 55),
              SizedBox(height: ConstantSizes.spaceBtwItems / 2),
              CustomShimmerEffect(width: 55, height: 8),
            ],
          );
        },
      ),
    );
  }
}
