import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class UserPosts extends StatelessWidget {
  const UserPosts({super.key});

  final List<String> sampleImages = const [
    ConstantImages.japan1,
    ConstantImages.japan2,
    ConstantImages.japan3,
    ConstantImages.japan4,
    ConstantImages.japan5,
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Expanded(
      child: CustomMaterialIndicator(
        onRefresh: () async {},
        backgroundColor: Colors.transparent,
        indicatorBuilder: (context, controller) {
          return Padding(
            padding: const EdgeInsets.all(6.0),
            child: CircleDualDotsLoader(
              dotColor: ConstantColors.primary,
              size: 120,
              color: ConstantColors.primary,
              duration: 2000,
            ),
          );
        },
        child: GridView.builder(
          padding: const EdgeInsets.all(0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 1,
            mainAxisSpacing: 1,
            childAspectRatio: 0.7,
          ),
          itemCount: 30,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(
                  color:
                      isDark
                          ? ConstantColors.darkerGrey.withValues(alpha: 0.25)
                          : ConstantColors.grey.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: Image.asset(
                    sampleImages[index % sampleImages.length],
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
