import 'package:flutter/material.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/rive_like_button.dart';
import 'package:zuvo/common/buttons/tappable_text.dart';

class CommentsNotiWidget extends StatelessWidget {
  const CommentsNotiWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomCircularImage(
                image: ConstantImages.testUser2,
                width: 40,
                height: 40,
                backgroundColor: Colors.transparent,
                padding: 0,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'kimwoosik',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'SFProDisplay',
                              color:
                                  isDark
                                      ? ConstantColors.light
                                      : ConstantColors.dark,
                            ),
                          ),
                          TextSpan(
                            text: ' commented: Hello Japan! Wow!',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'SFProDisplay',
                              color:
                                  isDark
                                      ? ConstantColors.light
                                      : ConstantColors.dark,
                            ),
                          ),
                          TextSpan(
                            text: ' 1h',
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
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        RiveLikeButton(
                          size: 13.5,
                          unlikedColor:
                              isDark
                                  ? ConstantColors.textWhite.withValues(
                                    alpha: 0.55,
                                  )
                                  : ConstantColors.darkBlack.withValues(
                                    alpha: 0.55,
                                  ),
                        ),
                        const SizedBox(width: ConstantSizes.spaceBtwItems / 2),
                        TappableTextButton(
                          text: 'Reply',
                          onTap: () {},
                          fontWeight: FontWeight.w600,
                          fontSize: 10.5,
                          fadedColor:
                              isDark
                                  ? ConstantColors.textWhite.withValues(
                                    alpha: 0.25,
                                  )
                                  : ConstantColors.darkBlack.withValues(
                                    alpha: 0.25,
                                  ),
                          textColor:
                              isDark
                                  ? ConstantColors.textWhite.withValues(
                                    alpha: 0.55,
                                  )
                                  : ConstantColors.darkBlack.withValues(
                                    alpha: 0.55,
                                  ),
                        ),
                      ],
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
              image: AssetImage(ConstantImages.japan2),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
}
