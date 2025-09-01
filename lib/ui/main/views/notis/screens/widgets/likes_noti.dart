import 'package:flutter/material.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class LikesNotiWidget extends StatelessWidget {
  const LikesNotiWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Row(
            children: [
              CustomCircularImage(
                image: ConstantImages.testUser3,
                width: 40,
                height: 40,
                backgroundColor: Colors.transparent,
                padding: 0,
              ),
              const SizedBox(width: 10),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'satorugoichi',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'SFProDisplay',
                        color:
                            isDark ? ConstantColors.light : ConstantColors.dark,
                      ),
                    ),
                    TextSpan(
                      text: ' liked your post.',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'SFProDisplay',
                        color:
                            isDark ? ConstantColors.light : ConstantColors.dark,
                      ),
                    ),
                    TextSpan(
                      text: ' 1d',
                      style: TextStyle(
                        color: ConstantColors.darkerGrey,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'SFProDisplay',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            image: DecorationImage(
              image: AssetImage(ConstantImages.japan3),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
}
