import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';

class LikedByWidget extends StatelessWidget {
  final PostModel post;
  
  const LikedByWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomCircularImage(
              image: ConstantImages.testUser1,
              width: 18,
              height: 18,
              backgroundColor: Colors.transparent,
              padding: 0,
            ),
            const SizedBox(width: 5),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color:
                      isDark
                          ? ConstantColors.textWhite
                          : ConstantColors.darkBlack,
                  fontFamily: 'SFProDisplay',
                  letterSpacing: -0.1,
                  wordSpacing: 0.01,
                ),
                children: [
                  TextSpan(
                    text: 'Liked by ',
                    style: TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 9,
                      color:
                          isDark
                              ? ConstantColors.white
                              : ConstantColors.darkBlack,
                    ),
                  ),
                  if (post.likeCount != null && post.likeCount! > 0) ...[
                    TextSpan(
                      text: post.likeCount == 1 ? '1 person' : '${post.likeCount} people',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontFamily: 'SFProDisplay',
                        color:
                            isDark
                                ? ConstantColors.textWhite
                                : ConstantColors.darkBlack,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () {
                        // Navigate to likes list
                      },
                    ),
                  ] else
                    TextSpan(
                      text: 'Be the first to like this',
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 9,
                        color:
                            isDark
                                ? ConstantColors.white
                                : ConstantColors.darkBlack,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
