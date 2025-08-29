import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class ShopAvatar extends StatelessWidget {
  const ShopAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Anime',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: ConstantColors.white.withValues(alpha: 0.9),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10.5),
                child: Text(
                  'See all',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: ConstantColors.white.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: ConstantSizes.sm),
          SizedBox(
            height: 300,
            width: double.infinity,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              separatorBuilder:
                  (context, index) => SizedBox(width: ConstantSizes.sm),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder:
                  (context, index) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 140,
                        height: 200,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(ConstantImages.zuvContainer16),
                            fit: BoxFit.contain,
                          ),
                          //    color: ConstantColors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            IntrinsicWidth(
                              child: Container(
                                margin: const EdgeInsets.only(top: 8, left: 10),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 1,
                                ),
                                height: 17,
                                decoration: BoxDecoration(
                                  color:
                                      isDark
                                          ? ConstantColors.darkBlack
                                          : ConstantColors.light,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '💎 LIMITED',
                                  maxLines: 1,
                                  overflow: TextOverflow.visible,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: ConstantColors.white,
                                  ),
                                ),
                              ),
                            ),
                            Center(
                              child: Image.asset(
                                width: 140,
                                height: 140,
                                ConstantImages.zuvDesignMain16,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: ConstantSizes.sm / 2),
                      Text(
                        'Bug Devourers',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: ConstantColors.white,
                        ),
                      ),
                      Text(
                        '43 of 100 available',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: ConstantColors.white.withValues(alpha: 0.5),
                        ),
                      ),
                      SizedBox(height: ConstantSizes.sm / 1.3),
                      IntrinsicWidth(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 0,
                          ),
                          height: 24,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(
                              255,
                              235,
                              248,
                              255,
                            ).withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(
                            child: Text(
                              '\$5.99',
                              maxLines: 1,
                              overflow: TextOverflow.visible,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.bold,
                                color: ConstantColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
