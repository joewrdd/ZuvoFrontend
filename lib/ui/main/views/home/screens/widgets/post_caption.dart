import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class PostCaptionWidget extends StatelessWidget {
  const PostCaptionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'joewrdd',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            fontFamily: 'SFProDisplay',
            color: isDark ? ConstantColors.light : ConstantColors.dark,
          ),
        ),
        const SizedBox(width: 2.5),
        Text(
          'What a country japan is! 🇯🇵 HAD A BEAUTIFUL TIME!',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            fontFamily: 'SFProDisplay',
            color: isDark ? ConstantColors.light : ConstantColors.dark,
          ),
        ),
      ],
    );
  }
}
